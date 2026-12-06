# Databricks notebook source
# MAGIC %md
# MAGIC # Marco 3 — Primeira construção controlada da Silver
# MAGIC Fonte: quatro tabelas Bronze da planilha oficial PEDE 2022–2025.
# MAGIC **Não execute se já existir uma tabela silver_aluno_ano.**
# MAGIC O notebook não sobrescreve tabelas e imprime somente agregados.
# MAGIC Não incluir esta tabela individual diretamente no Genie.

# COMMAND ----------

from functools import reduce
from pyspark.sql import functions as F

CATALOGO = "workspace"
SCHEMA = "passos_magicos"
DESTINO = f"{CATALOGO}.{SCHEMA}.silver_aluno_ano"

# Cada campo aponta à coluna posicional da aba corrente.
# Campos não listados (nomes, escolas, avaliadores e psicologia) permanecem restritos à Bronze.
MAPA = {
    2022: dict(linhas=860, inde_validos=860, turma="c003", idade="c006", genero="c007", ingresso="c008",
               pedra="c012", inde="c013", iaa="c026", ieg="c027", ips="c028", ipp=None,
               ida="c030", matematica="c031", portugues="c032", ingles="c033", atingiu_pv="c035",
               ipv="c036", ian="c037", fase_ideal="c038", defasagem="c039"),
    2023: dict(linhas=1014, inde_validos=931, turma="c005", idade="c008", genero="c009", ingresso="c010",
               pedra="c004", inde="c003", iaa="c030", ieg="c031", ips="c032", ipp="c033",
               ida="c035", matematica="c036", portugues="c037", ingles="c038", atingiu_pv="c040",
               ipv="c041", ian="c042", fase_ideal="c043", defasagem="c044"),
    2024: dict(linhas=1156, inde_validos=1054, turma="c005", idade="c008", genero="c009", ingresso="c010",
               pedra="c004", inde="c003", iaa="c030", ieg="c031", ips="c032", ipp="c033",
               ida="c035", matematica="c036", portugues="c037", ingles="c038", atingiu_pv="c040",
               ipv="c041", ian="c042", fase_ideal="c043", defasagem="c044"),
    2025: dict(linhas=1062, inde_validos=1062, turma="c005", idade="c008", genero="c009", ingresso="c010",
               pedra="c004", inde="c003", iaa="c032", ieg="c033", ips="c034", ipp="c035",
               ida="c037", matematica="c038", portugues="c039", ingles="c040", atingiu_pv="c042",
               ipv="c043", ian="c044", fase_ideal="c045", defasagem="c046"),
}

INDICADORES = ("inde", "iaa", "ieg", "ips", "ipp", "ida", "matematica", "portugues", "ingles", "ipv", "ian")
MARCADORES = ("75", "INCLUIR", "#N/A", "#DIV/0!", "NONE", "NULL")

# COMMAND ----------

def bruto(coluna):
    return F.col(coluna).cast("string") if coluna else F.lit(None).cast("string")


def tratar_numero(df, indicador):
    original = indicador + "_original"
    texto = F.trim(F.col(original))
    n = F.expr(f"try_cast(replace(trim({original}), ',', '.') as double)")
    situacao = (
        F.when(F.col(original).isNull() | (texto == ""), "ausente")
         .when(F.upper(texto).isin(*MARCADORES), "marcador")
         .when(n.isNull(), "nao_numerico")
         .when(~n.between(0, 10), "fora_escala")
         .otherwise("valido")
    )
    return (df.withColumn(indicador + "_status", situacao)
              .withColumn(indicador, F.when(F.col(indicador + "_status") == "valido", n)))


def transformar_ano(ano, m):
    origem = spark.table(f"{CATALOGO}.{SCHEMA}.bronze_pede_{ano}")
    dominio = "2025" if ano == 2025 else "historico_2022_2024"
    necessarias = set(x for x in m.values() if isinstance(x, str) and x.startswith("c"))
    necessarias.update(["c001", "c002", "_ra_namespace", "_source_row", "_source_sheet",
                       "_row_sha256", "_source_file_sha256"])
    if not necessarias.issubset(set(origem.columns)):
        raise ValueError(f"{ano}: faltam colunas de origem")
    if origem.count() != m["linhas"]:
        raise ValueError(f"{ano}: contagem da Bronze divergente")
    if origem.filter(F.col("_ra_namespace").isNull() | (F.col("_ra_namespace") != dominio)).limit(1).count():
        raise ValueError(f"{ano}: domínio do RA incorreto")

    campos = [
        F.lit(ano).alias("ano"),
        F.lit(dominio).alias("dominio_ra"),
        F.trim(F.col("c001")).alias("ra"),
        bruto("c002").alias("fase_original"),
        bruto(m["turma"]).alias("turma_original"),
        bruto(m["idade"]).alias("idade_original"),
        bruto(m["genero"]).alias("genero_original"),
        bruto(m["ingresso"]).alias("ano_ingresso_original"),
        bruto(m["pedra"]).alias("pedra_original"),
        bruto(m["atingiu_pv"]).alias("atingiu_pv_original"),
        bruto(m["fase_ideal"]).alias("fase_ideal_original"),
        bruto(m["defasagem"]).alias("defasagem_original"),
        F.col("_source_row").cast("int").alias("linha_origem"),
        F.col("_source_sheet").alias("aba_origem"),
        F.col("_row_sha256").alias("hash_linha_origem"),
        F.col("_source_file_sha256").alias("hash_arquivo_origem"),
    ]
    campos.extend(bruto(m[c]).alias(c + "_original") for c in INDICADORES)
    df = origem.select(*campos)
    df = df.withColumn("chave_ra_escopo", F.concat_ws(":", "dominio_ra", "ra"))

    fase = F.upper(F.trim(F.col("fase_original")))
    df = df.withColumn("fase_prefixo_codigo", F.regexp_extract(fase, r"^([0-9]+)", 1))
    df = df.withColumn("fase_prefixo_codigo", F.when(F.col("fase_prefixo_codigo") == "", None)
                                                 .otherwise(F.col("fase_prefixo_codigo")))
    if ano == 2022:
        padronizada = F.when(fase == "0", "ALFA").when(fase.rlike(r"^[1-7]$"), F.concat(F.lit("FASE "), fase))
    elif ano == 2023:
        padronizada = F.when(fase == "ALFA", "ALFA").when(fase.rlike(r"^FASE [1-8]$"), fase)
    else:
        # Em 2024/2025 a coluna usa códigos de turma; não inventar equivalência pedagógica.
        padronizada = F.when(fase == "ALFA", "ALFA")
    df = df.withColumn("fase_padronizada", padronizada)
    df = df.withColumn("fase_status", F.when(F.col("fase_padronizada").isNotNull(), "normalizada")
                       .when(F.col("fase_prefixo_codigo").isNotNull(), "codigo_sem_mapeamento")
                       .otherwise("desconhecida"))

    genero = F.upper(F.trim(F.col("genero_original")))
    pedra = F.upper(F.trim(F.col("pedra_original")))
    df = df.withColumn("genero_padronizado", F.when(genero.isin("MENINA", "FEMININO"), "Feminino")
                                             .when(genero.isin("MENINO", "MASCULINO"), "Masculino"))
    df = df.withColumn("pedra_padronizada", F.when(pedra.isin("AGATA", "ÁGATA"), "Ágata")
                                            .when(pedra == "AMETISTA", "Ametista")
                                            .when(pedra == "QUARTZO", "Quartzo")
                                            .when(pedra == "TOPÁZIO", "Topázio"))
    df = df.withColumn("idade", F.expr("try_cast(trim(idade_original) as int)"))
    df = df.withColumn("ano_ingresso_reportado", F.expr("try_cast(trim(ano_ingresso_original) as int)"))
    df = df.withColumn("defasagem", F.expr("try_cast(replace(trim(defasagem_original), ',', '.') as double)"))

    for indicador in INDICADORES:
        df = tratar_numero(df, indicador)
    return df.withColumn("data_processamento", F.current_timestamp())

# COMMAND ----------

# Validar a transformação completa antes de gravar qualquer tabela.
partes = [transformar_ano(ano, config) for ano, config in MAPA.items()]
silver = reduce(lambda a, b: a.unionByName(b), partes)
if silver.count() != 4092:
    raise AssertionError("Total da Silver divergente")
if silver.filter(F.col("ra").isNull() | (F.col("ra") == "")).limit(1).count():
    raise AssertionError("RA nulo ou vazio")
if silver.groupBy("ano", "ra").count().filter(F.col("count") > 1).limit(1).count():
    raise AssertionError("Duplicidade de RA dentro do ano")
for ano, config in MAPA.items():
    validos = silver.filter((F.col("ano") == ano) & (F.col("inde_status") == "valido")).count()
    if validos != config["inde_validos"]:
        raise AssertionError(f"{ano}: quantidade de INDEs válidos divergente")
print("Pré-validações aprovadas: 4.092 linhas, RAs únicos por ano e INDEs conferidos.")

# COMMAND ----------

# Não substitui uma tabela Silver preexistente.
if spark.catalog.tableExists(DESTINO):
    raise RuntimeError("A tabela Silver já existe; nenhuma gravação realizada.")
# Serverless (Spark Connect) não suporta o modo errorifexists em DataFrameWriter.
# CREATE TABLE sem IF NOT EXISTS falha se a tabela já existir e não a sobrescreve.
silver.createOrReplaceTempView("silver_preparada")
spark.sql(f"""
    CREATE TABLE {DESTINO}
    USING DELTA
    AS SELECT * FROM silver_preparada
""")

# Mostrar apenas contagens agregadas, nunca dados individuais.
for r in (spark.table(DESTINO).groupBy("ano")
          .agg(F.count("*").alias("linhas"),
               F.sum(F.when(F.col("inde_status") == "valido", 1).otherwise(0)).alias("inde_validos"),
               F.sum(F.when(F.col("fase_status") == "codigo_sem_mapeamento", 1).otherwise(0)).alias("fases_pendentes"))
          .orderBy("ano").collect()):
    print(f"{r['ano']}: linhas={r['linhas']} | INDE válido={r['inde_validos']} | fases pendentes={r['fases_pendentes']}")
print("Silver criada. Manter acesso restrito; não expor dados individuais no Genie.")

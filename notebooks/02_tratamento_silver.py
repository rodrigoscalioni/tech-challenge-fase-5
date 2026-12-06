# Databricks notebook source
# MAGIC %md
# MAGIC # Marco 3 — Diagnóstico inicial da Silver
# MAGIC Leitura agregada das quatro tabelas Bronze. **Não grava dados.**
# MAGIC Mapeamento e premissas: `docs/marco3/CONTRATO_SILVER.md`.
# MAGIC Não usar `display` de registros individuais de estudantes.

# COMMAND ----------

from pyspark.sql import functions as F

TABELAS = {
    2022: {"linhas": 860, "colunas": 42, "inde": "c013"},
    2023: {"linhas": 1014, "colunas": 48, "inde": "c003"},
    2024: {"linhas": 1156, "colunas": 50, "inde": "c003"},
    2025: {"linhas": 1062, "colunas": 51, "inde": "c003"},
}

CATALOGO = "workspace"
SCHEMA = "passos_magicos"
MARCADORES = ["75", "INCLUIR", "#N/A", "#DIV/0!", "NONE", "NULL"]

# COMMAND ----------

resumo = []

for ano, config in TABELAS.items():
    nome = f"`{CATALOGO}`.`{SCHEMA}`.`bronze_pede_{ano}`"
    origem = spark.table(nome)

    colunas_brutas = [f"c{i:03d}" for i in range(1, config["colunas"] + 1)]
    obrigatorias = [
        *colunas_brutas, "_source_row", "_source_year", "_ra_namespace"
    ]
    ausentes = sorted(set(obrigatorias) - set(origem.columns))
    if ausentes:
        raise ValueError(f"{ano}: colunas ausentes na Bronze: {ausentes}")

    base = origem.select(
        F.trim(F.col("c001")).alias("ra"),
        F.trim(F.col("c002")).alias("fase"),
        F.trim(F.col(config["inde"])).alias("inde_bruto"),
        F.col("_ra_namespace").alias("dominio_ra")
    )

    base = base.withColumn(
        "inde_numerico",
        F.expr("try_cast(replace(inde_bruto, ',', '.') as double)")
    )

    marcador = F.upper(F.col("inde_bruto")).isin(*MARCADORES)
    vazio = F.col("inde_bruto").isNull() | (F.col("inde_bruto") == "")
    ra_vazio = F.col("ra").isNull() | (F.col("ra") == "")

    estatisticas = base.agg(
        F.count("*").alias("registros"),
        F.countDistinct("ra").alias("ras_distintos"),
        F.sum(F.when(ra_vazio, 1).otherwise(0)).alias("ra_ausente"),
        F.sum(F.when(vazio, 1).otherwise(0)).alias("inde_vazio"),
        F.sum(F.when(marcador, 1).otherwise(0)).alias("inde_marcador"),
        F.sum(
            F.when(
                ~vazio & ~marcador & F.col("inde_numerico").isNotNull(),
                1
            ).otherwise(0)
        ).alias("inde_numerico"),
        F.sum(
            F.when(
                ~vazio & ~marcador & F.col("inde_numerico").isNull(),
                1
            ).otherwise(0)
        ).alias("inde_texto_invalido")
    ).first().asDict()

    if estatisticas["registros"] != config["linhas"]:
        raise ValueError(f"Contagem inesperada de {ano}: {estatisticas['registros']}")

    dominio_esperado = "2025" if ano == 2025 else "historico_2022_2024"
    dominios = [
        r["dominio_ra"] for r in base.select("dominio_ra").distinct().collect()
    ]
    if dominios != [dominio_esperado]:
        raise ValueError(f"Domínio de RA inesperado para {ano}: {dominios}")

    estatisticas["ano"] = ano
    estatisticas["ra_duplicado_ou_vazio"] = (
        estatisticas["registros"] - estatisticas["ras_distintos"]
    )
    resumo.append(estatisticas)

print("DIAGNÓSTICO AGREGADO — sem dados individuais")
for item in resumo:
    print(
        f"{item['ano']}: total={item['registros']}, "
        f"RAs distintos={item['ras_distintos']}, "
        f"RA ausente={item['ra_ausente']}, "
        f"duplicado/ausente={item['ra_duplicado_ou_vazio']}, "
        f"INDE numérico={item['inde_numerico']}, "
        f"marcadores={item['inde_marcador']}, "
        f"vazios={item['inde_vazio']}, "
        f"outros inválidos={item['inde_texto_invalido']}"
    )

# COMMAND ----------

# Perfila a coluna Fase somente como agregados.
# Não expõe RA ou outras informações de estudantes.
for ano in TABELAS:
    origem = spark.table(
        f"`{CATALOGO}`.`{SCHEMA}`.`bronze_pede_{ano}`"
    )
    distribuicao = (
        origem.groupBy(F.col("c002").alias("fase_original"))
        .agg(F.count("*").alias("alunos"))
        .orderBy(F.desc("alunos"), F.asc("fase_original"))
        .collect()
    )

    print(f"\\nFases encontradas em {ano} ({len(distribuicao)} categorias):")
    for item in distribuicao:
        print(f"  {str(item['fase_original'])!r}: {item['alunos']}")

print("\\nDiagnóstico concluído. Nenhuma tabela Silver foi gravada.")

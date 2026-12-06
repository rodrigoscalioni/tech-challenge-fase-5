-- Auditoria de cobertura e validade dos indicadores na Silver v1.
-- Somente leitura e saída agregada: quatro linhas, uma por ano.
-- Status possíveis: valido, ausente, marcador, nao_numerico, fora_escala.
-- IPP em 2022 não existe na fonte (ausência estrutural, não falha do aluno).
-- Não expor RA, escolas, nomes, psicologia ou dados individuais.

SELECT
    ano,
    COUNT(*) AS total_alunos,
    SUM(CASE WHEN inde_status = 'valido' THEN 1 ELSE 0 END) AS inde_validos,
    SUM(CASE WHEN iaa_status  = 'valido' THEN 1 ELSE 0 END) AS iaa_validos,
    SUM(CASE WHEN ieg_status  = 'valido' THEN 1 ELSE 0 END) AS ieg_validos,
    SUM(CASE WHEN ips_status  = 'valido' THEN 1 ELSE 0 END) AS ips_validos,
    SUM(CASE WHEN ipp_status  = 'valido' THEN 1 ELSE 0 END) AS ipp_validos,
    SUM(CASE WHEN ida_status  = 'valido' THEN 1 ELSE 0 END) AS ida_validos,
    SUM(CASE WHEN ipv_status  = 'valido' THEN 1 ELSE 0 END) AS ipv_validos,
    SUM(CASE WHEN ian_status  = 'valido' THEN 1 ELSE 0 END) AS ian_validos,
    SUM(CASE WHEN matematica_status = 'valido' THEN 1 ELSE 0 END) AS matematica_validos,
    SUM(CASE WHEN portugues_status = 'valido' THEN 1 ELSE 0 END) AS portugues_validos,
    SUM(CASE WHEN ingles_status = 'valido' THEN 1 ELSE 0 END) AS ingles_validos,
    SUM(
      CASE
        WHEN iaa_status  = 'fora_escala'
          OR ieg_status = 'fora_escala'
          OR ips_status = 'fora_escala'
          OR ipp_status = 'fora_escala'
          OR ida_status = 'fora_escala'
          OR ipv_status = 'fora_escala'
          OR ian_status = 'fora_escala'
          OR matematica_status = 'fora_escala'
          OR portugues_status = 'fora_escala'
          OR ingles_status = 'fora_escala'
        THEN 1 ELSE 0 END
    ) AS alunos_com_algum_indicador_fora_escala
FROM workspace.passos_magicos.silver_aluno_ano
GROUP BY ano
ORDER BY ano;

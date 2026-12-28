-- Pergunta: de quem comprou pela primeira vez em cada mês, quantos voltaram depois?
-- (análise de coorte: cada turma de clientes é acompanhada ao longo do tempo)
-- Usa: 3 CTEs, MIN() OVER, DATE_DIFF
-- Os meses que a turma ainda não viveu ficam de fora, para não parecerem zero.

WITH base AS (
    SELECT
        cliente,
        DATE_TRUNC('month', data_compra)                                     AS mes_compra,
        MIN(DATE_TRUNC('month', data_compra)) OVER (PARTITION BY cliente)    AS turma
    FROM compras
),
tamanho AS (
    SELECT turma, COUNT(DISTINCT cliente) AS clientes
    FROM base
    GROUP BY turma
),
meses AS (
    SELECT * FROM generate_series(1, 6) AS g(mes_n)
)
SELECT
    CAST(t.turma AS DATE)                                                    AS turma,
    t.clientes,
    m.mes_n                                                                  AS meses_depois,
    COUNT(DISTINCT b.cliente)                                                AS voltaram,
    ROUND(100.0 * COUNT(DISTINCT b.cliente) / t.clientes, 2)                 AS pct_voltou
FROM tamanho AS t
CROSS JOIN meses AS m
LEFT JOIN base AS b
       ON b.turma = t.turma
      AND DATE_DIFF('month', b.turma, b.mes_compra) = m.mes_n
WHERE t.turma BETWEEN DATE '2017-01-01' AND DATE '2018-07-01'
  AND t.turma + m.mes_n * INTERVAL 1 MONTH <= DATE '2018-08-01'              -- último mês completo
GROUP BY t.turma, t.clientes, m.mes_n
ORDER BY t.turma, m.mes_n;

-- Pergunta: o atraso é constante ou piora em alguns meses?
-- Usa: DATE_TRUNC, CTE e LAG() para comparar com o mês anterior

WITH mensal AS (
    SELECT
        CAST(DATE_TRUNC('month', data_compra) AS DATE)  AS mes,
        COUNT(*)                                        AS entregas,
        100.0 * AVG(atrasou)                            AS pct_atraso,
        AVG(nota)                                       AS nota_media
    FROM entregas
    WHERE data_compra BETWEEN DATE '2017-01-01' AND DATE '2018-08-31'
    GROUP BY mes
)
SELECT
    mes,
    entregas,
    ROUND(pct_atraso, 1)                                          AS pct_atraso,
    ROUND(pct_atraso - LAG(pct_atraso) OVER (ORDER BY mes), 1)    AS variacao_em_pontos,
    ROUND(nota_media, 2)                                          AS nota_media
FROM mensal
ORDER BY mes;

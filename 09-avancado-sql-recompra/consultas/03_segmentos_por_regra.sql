-- Pergunta: dá para separar os clientes com regras simples, sem Machine Learning?
-- Usa: CTE, mediana numa subconsulta e CASE WHEN

WITH corte AS (
    SELECT MEDIAN(valor) AS valor_mediano FROM rfm
),
classificados AS (
    SELECT
        r.*,
        CASE
            WHEN r.frequencia >= 2           THEN 'Voltou a comprar'
            WHEN r.recencia > 365            THEN 'Sumiu há mais de 1 ano'
            WHEN r.valor >= c.valor_mediano  THEN 'Recente, gasto alto'
            ELSE                                  'Recente, gasto baixo'
        END AS grupo
    FROM rfm AS r
    CROSS JOIN corte AS c
)
SELECT
    grupo,
    COUNT(*)                                                 AS clientes,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1)       AS pct_clientes,
    ROUND(AVG(valor), 2)                                     AS gasto_medio,
    ROUND(100.0 * SUM(valor) / SUM(SUM(valor)) OVER (), 1)   AS pct_faturamento
FROM classificados
GROUP BY grupo
ORDER BY pct_faturamento DESC;

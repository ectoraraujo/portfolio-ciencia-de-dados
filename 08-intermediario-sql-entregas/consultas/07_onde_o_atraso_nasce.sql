-- Pergunta: o atraso nasce na loja (demora para despachar) ou no transporte?
-- Usa: duas CTEs e JOIN
-- "Despachou tarde" = entregou à transportadora depois da data limite do item.

WITH limite AS (
    -- um pedido pode ter vários itens: uso a data limite mais folgada
    SELECT order_id, MAX(shipping_limit_date) AS limite_despacho
    FROM itens
    GROUP BY order_id
),
atrasados AS (
    SELECT
        e.order_id,
        e.nota,
        CASE WHEN p.order_delivered_carrier_date > l.limite_despacho
             THEN 'loja despachou tarde'
             ELSE 'loja despachou em dia, transporte demorou' END AS origem
    FROM entregas AS e
    JOIN pedidos  AS p ON p.order_id = e.order_id
    JOIN limite   AS l ON l.order_id = e.order_id
    WHERE e.atrasou = 1
      AND p.order_delivered_carrier_date IS NOT NULL
)
SELECT
    origem,
    COUNT(*)                                            AS pedidos_atrasados,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1)  AS pct,
    ROUND(AVG(nota), 2)                                 AS nota_media
FROM atrasados
GROUP BY origem
ORDER BY pedidos_atrasados DESC;

-- Antes de analisar: posso confiar nos dados?
-- Usa: UNION ALL para montar uma lista de checagens

SELECT 'pedidos no total' AS checagem, COUNT(*) AS quantidade FROM pedidos
UNION ALL
SELECT 'pedidos com código repetido', COUNT(*) - COUNT(DISTINCT order_id) FROM pedidos
UNION ALL
SELECT 'pedidos que não foram entregues (cancelados, em trânsito...)', COUNT(*)
FROM pedidos WHERE order_status <> 'delivered'
UNION ALL
SELECT 'marcados como entregues, mas sem data de entrega', COUNT(*)
FROM pedidos WHERE order_status = 'delivered' AND order_delivered_customer_date IS NULL
UNION ALL
SELECT 'pedidos com mais de uma avaliação', COUNT(*)
FROM (SELECT order_id FROM avaliacoes GROUP BY order_id HAVING COUNT(*) > 1) AS r
UNION ALL
SELECT 'entregas usadas na análise', COUNT(*) FROM entregas
UNION ALL
SELECT 'entregas sem avaliação', COUNT(*) FROM entregas WHERE nota IS NULL;

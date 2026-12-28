-- Pergunta: quais países mais compram, e quanto cada cliente gasta neles?
-- Usa: JOIN, COUNT(DISTINCT), HAVING
-- Cuidado: o cliente aparece várias vezes depois do JOIN (uma por compra),
-- por isso conto clientes com DISTINCT.

SELECT
    c.Country                                              AS pais,
    COUNT(DISTINCT c.CustomerId)                           AS clientes,
    ROUND(SUM(i.Total), 2)                                 AS faturamento,
    ROUND(SUM(i.Total) / COUNT(DISTINCT c.CustomerId), 2)  AS gasto_por_cliente
FROM Customer AS c
JOIN Invoice  AS i ON i.CustomerId = c.CustomerId
GROUP BY c.Country
HAVING COUNT(DISTINCT c.CustomerId) >= 2     -- com 1 cliente só, a média não diz nada
ORDER BY faturamento DESC;

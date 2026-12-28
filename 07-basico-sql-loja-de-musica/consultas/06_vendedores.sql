-- Pergunta: quanto cada vendedor atendeu, e a diferença vem de ter mais
--           clientes ou de vender mais para cada um?
-- Usa: JOIN de 3 tabelas e junção de textos com ||

SELECT
    e.FirstName || ' ' || e.LastName                       AS vendedor,
    COUNT(DISTINCT c.CustomerId)                           AS clientes,
    COUNT(i.InvoiceId)                                     AS compras,
    ROUND(SUM(i.Total), 2)                                 AS faturamento,
    ROUND(SUM(i.Total) / COUNT(DISTINCT c.CustomerId), 2)  AS gasto_por_cliente
FROM Employee AS e
JOIN Customer AS c ON c.SupportRepId = e.EmployeeId
JOIN Invoice  AS i ON i.CustomerId   = c.CustomerId
GROUP BY e.EmployeeId, vendedor
ORDER BY faturamento DESC;

-- Pergunta: quais clientes gastam bem acima da média (10% ou mais)?
-- Usa: subconsulta no FROM e no HAVING

SELECT
    c.FirstName || ' ' || c.LastName  AS cliente,
    c.Country                         AS pais,
    ROUND(SUM(i.Total), 2)            AS total_gasto
FROM Customer AS c
JOIN Invoice  AS i ON i.CustomerId = c.CustomerId
GROUP BY c.CustomerId, cliente, pais
HAVING SUM(i.Total) >= 1.10 * (
    SELECT AVG(total_cliente)
    FROM (SELECT SUM(Total) AS total_cliente
          FROM Invoice
          GROUP BY CustomerId)
)
ORDER BY total_gasto DESC;

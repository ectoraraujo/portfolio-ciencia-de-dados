-- Pergunta: quais estilos de música trazem mais dinheiro?
-- Usa: JOIN de 3 tabelas e uma subconsulta para calcular o percentual

SELECT
    g.Name                                       AS genero,
    SUM(il.Quantity)                             AS faixas_vendidas,
    ROUND(SUM(il.UnitPrice * il.Quantity), 2)    AS faturamento,
    ROUND(100.0 * SUM(il.UnitPrice * il.Quantity)
          / (SELECT SUM(UnitPrice * Quantity) FROM InvoiceLine), 1) AS pct_faturamento
FROM InvoiceLine AS il
JOIN Track       AS t ON t.TrackId = il.TrackId
JOIN Genre       AS g ON g.GenreId = t.GenreId
GROUP BY g.GenreId, g.Name
ORDER BY faturamento DESC
LIMIT 10;

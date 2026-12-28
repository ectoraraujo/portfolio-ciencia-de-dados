-- Pergunta: quanto a loja vende por ano? As vendas estão crescendo?
-- Usa: COUNT, SUM, AVG, GROUP BY

SELECT
    strftime('%Y', InvoiceDate) AS ano,
    COUNT(*)                    AS compras,
    ROUND(SUM(Total), 2)        AS faturamento,
    ROUND(AVG(Total), 2)        AS valor_medio
FROM Invoice
GROUP BY ano
ORDER BY ano;

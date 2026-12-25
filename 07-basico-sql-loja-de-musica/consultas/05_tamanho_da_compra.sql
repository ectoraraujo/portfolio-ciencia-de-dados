-- Pergunta: as compras são pequenas ou grandes? Onde está o dinheiro?
-- Usa: CASE WHEN para criar faixas de valor

SELECT
    CASE
        WHEN Total < 2  THEN '1) até 2 dólares'
        WHEN Total < 6  THEN '2) de 2 a 6 dólares'
        WHEN Total < 10 THEN '3) de 6 a 10 dólares'
        ELSE                 '4) 10 dólares ou mais'
    END                                                              AS tamanho_da_compra,
    COUNT(*)                                                         AS compras,
    ROUND(100.0 * COUNT(*)   / (SELECT COUNT(*)   FROM Invoice), 1)  AS pct_compras,
    ROUND(SUM(Total), 2)                                             AS faturamento,
    ROUND(100.0 * SUM(Total) / (SELECT SUM(Total) FROM Invoice), 1)  AS pct_faturamento
FROM Invoice
GROUP BY tamanho_da_compra
ORDER BY tamanho_da_compra;

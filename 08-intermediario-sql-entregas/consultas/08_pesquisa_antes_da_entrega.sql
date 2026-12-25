-- Pergunta: a pesquisa de satisfação foi enviada antes de o produto chegar?
-- (review_creation_date é o dia em que a loja mandou a pesquisa ao cliente)
-- Serve para entender o que a nota baixa do atrasado está medindo.

SELECT
    CASE WHEN atrasou = 1 THEN 'atrasado' ELSE 'no prazo' END              AS situacao,
    COUNT(*)                                                               AS pedidos_avaliados,
    ROUND(100.0 * AVG(CASE WHEN data_avaliacao < data_entrega
                           THEN 1 ELSE 0 END), 1)                          AS pct_pesquisa_antes_da_entrega,
    ROUND(AVG(nota) FILTER (WHERE data_avaliacao <  data_entrega), 2)      AS nota_pesquisa_antes,
    ROUND(AVG(nota) FILTER (WHERE data_avaliacao >= data_entrega), 2)      AS nota_pesquisa_depois
FROM entregas
WHERE nota IS NOT NULL
GROUP BY situacao
ORDER BY situacao;

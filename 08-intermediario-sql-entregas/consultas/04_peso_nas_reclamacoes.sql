-- Pergunta: de todas as notas ruins (1 ou 2), quantas vieram de pedidos atrasados?
-- Usa: função de janela SUM(...) OVER () para calcular o percentual do total

SELECT
    CASE WHEN atrasou = 1 THEN 'atrasado' ELSE 'no prazo' END      AS situacao,
    COUNT(*)                                                       AS pedidos_avaliados,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1)             AS pct_dos_pedidos,
    COUNT(*) FILTER (WHERE nota <= 2)                              AS notas_ruins,
    ROUND(100.0 * COUNT(*) FILTER (WHERE nota <= 2)
          / SUM(COUNT(*) FILTER (WHERE nota <= 2)) OVER (), 1)     AS pct_das_notas_ruins
FROM entregas
WHERE nota IS NOT NULL
GROUP BY situacao
ORDER BY situacao;

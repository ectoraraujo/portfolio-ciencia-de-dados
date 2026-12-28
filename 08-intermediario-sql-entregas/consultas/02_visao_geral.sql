-- Pergunta: em quanto tempo o pedido chega e quantos atrasam?
-- Usa: AVG, MEDIAN

SELECT
    COUNT(*)                                AS entregas,
    ROUND(AVG(dias_ate_entrega), 1)         AS media_dias,
    MEDIAN(dias_ate_entrega)                AS mediana_dias,
    ROUND(AVG(dias_prometidos), 1)          AS media_dias_prometidos,
    SUM(atrasou)                            AS atrasadas,
    ROUND(100.0 * AVG(atrasou), 1)          AS pct_atraso,
    ROUND(AVG(nota), 2)                     AS nota_media
FROM entregas;

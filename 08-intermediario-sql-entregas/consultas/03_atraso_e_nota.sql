-- Pergunta: quanto o atraso derruba a nota do cliente?
-- Usa: CTE (WITH) e CASE WHEN

WITH faixas AS (
    SELECT
        nota,
        CASE
            WHEN dias_de_atraso <= 0 THEN '1) no prazo'
            WHEN dias_de_atraso <= 3 THEN '2) 1 a 3 dias de atraso'
            WHEN dias_de_atraso <= 7 THEN '3) 4 a 7 dias de atraso'
            ELSE                          '4) mais de 7 dias de atraso'
        END AS situacao
    FROM entregas
    WHERE nota IS NOT NULL
)
SELECT
    situacao,
    COUNT(*)                                                      AS pedidos,
    ROUND(AVG(nota), 2)                                           AS nota_media,
    ROUND(100.0 * AVG(CASE WHEN nota <= 2 THEN 1 ELSE 0 END), 1)  AS pct_nota_1_ou_2,
    ROUND(100.0 * AVG(CASE WHEN nota = 5  THEN 1 ELSE 0 END), 1)  AS pct_nota_5
FROM faixas
GROUP BY situacao
ORDER BY situacao;

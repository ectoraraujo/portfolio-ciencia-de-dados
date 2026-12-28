-- Pergunta: em quais estados a entrega é pior?
-- Usa: GROUP BY, HAVING e RANK()

SELECT
    RANK() OVER (ORDER BY AVG(atrasou) DESC)  AS posicao,
    estado,
    COUNT(*)                                  AS entregas,
    ROUND(AVG(dias_ate_entrega), 1)           AS media_dias,
    ROUND(100.0 * AVG(atrasou), 1)            AS pct_atraso,
    ROUND(AVG(nota), 2)                       AS nota_media
FROM entregas
GROUP BY estado
HAVING COUNT(*) >= 300                        -- estados com poucas entregas oscilam muito
ORDER BY posicao;

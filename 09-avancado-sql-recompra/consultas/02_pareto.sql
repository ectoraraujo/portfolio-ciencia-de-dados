-- Pergunta: o faturamento depende de poucos clientes?
-- Usa: NTILE() para dividir em 10 partes iguais e soma acumulada com janela

WITH decimos AS (
    SELECT valor, NTILE(10) OVER (ORDER BY valor DESC, cliente) AS decimo
    FROM rfm
)
SELECT
    decimo,                                    -- 1 = os 10% que mais gastam
    COUNT(*)                                                        AS clientes,
    ROUND(AVG(valor), 2)                                            AS gasto_medio,
    ROUND(100.0 * SUM(valor) / SUM(SUM(valor)) OVER (), 1)          AS pct_faturamento,
    ROUND(100.0 * SUM(SUM(valor)) OVER (ORDER BY decimo)
          / SUM(SUM(valor)) OVER (), 1)                             AS pct_acumulado
FROM decimos
GROUP BY decimo
ORDER BY decimo;

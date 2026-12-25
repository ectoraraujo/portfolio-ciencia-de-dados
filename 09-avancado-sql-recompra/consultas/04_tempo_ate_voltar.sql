-- Pergunta: quem volta, volta quanto tempo depois?
-- Usa: ROW_NUMBER() para numerar as compras e LEAD() para olhar a compra seguinte

WITH numeradas AS (
    SELECT
        cliente,
        data_compra,
        ROW_NUMBER()      OVER (PARTITION BY cliente ORDER BY data_compra, pedido) AS n_compra,
        LEAD(data_compra) OVER (PARTITION BY cliente ORDER BY data_compra, pedido) AS proxima_compra
    FROM compras
),
retorno AS (
    SELECT CAST(proxima_compra AS DATE) - CAST(data_compra AS DATE) AS dias
    FROM numeradas
    WHERE n_compra = 1
      AND proxima_compra IS NOT NULL
)
SELECT
    CASE
        WHEN dias = 0    THEN '1) no mesmo dia'
        WHEN dias <= 30  THEN '2) 1 a 30 dias'
        WHEN dias <= 90  THEN '3) 31 a 90 dias'
        WHEN dias <= 180 THEN '4) 91 a 180 dias'
        ELSE                  '5) mais de 180 dias'
    END                                                  AS quando_voltou,
    COUNT(*)                                             AS clientes,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1)   AS pct
FROM retorno
GROUP BY quando_voltou
ORDER BY quando_voltou;

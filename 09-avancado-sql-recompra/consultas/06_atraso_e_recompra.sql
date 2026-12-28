-- Pergunta: quem recebeu a primeira compra atrasada volta menos?
-- Usa: ROW_NUMBER, LEAD e um período de observação igual para todos
-- Só entram clientes com pelo menos 180 dias de histórico depois da primeira
-- compra. Sem isso, cliente novo pareceria "não voltou" só por falta de tempo.
-- Também tiro quem recomprou em até 30 dias: muitos ainda nem tinham recebido
-- o primeiro pedido, então o atraso não poderia ter influenciado.

WITH numeradas AS (
    SELECT
        cliente,
        data_compra,
        atrasou,
        ROW_NUMBER()      OVER (PARTITION BY cliente ORDER BY data_compra, pedido) AS n_compra,
        LEAD(data_compra) OVER (PARTITION BY cliente ORDER BY data_compra, pedido) AS proxima_compra
    FROM compras
),
primeira AS (
    SELECT
        atrasou,
        CASE WHEN proxima_compra <= data_compra + INTERVAL 180 DAY THEN 1 ELSE 0 END AS voltou
    FROM numeradas
    WHERE n_compra = 1
      AND atrasou IS NOT NULL
      AND data_compra <= (SELECT MAX(data_compra) FROM compras) - INTERVAL 180 DAY
      AND (proxima_compra IS NULL OR proxima_compra > data_compra + INTERVAL 30 DAY)
)
SELECT
    CASE WHEN atrasou = 1 THEN 'primeira compra atrasou'
         ELSE 'primeira compra no prazo' END   AS situacao,
    COUNT(*)                                   AS clientes,
    SUM(voltou)                                AS voltaram,
    ROUND(100.0 * AVG(voltou), 2)              AS pct_voltou
FROM primeira
GROUP BY situacao
ORDER BY situacao;

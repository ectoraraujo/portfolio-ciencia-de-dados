-- Pergunta: há quanto tempo cada cliente comprou, quantas vezes e quanto gastou? (RFM)
-- É a mesma conta que fiz com pandas no projeto 6, agora em SQL.
-- "Hoje" é um dia depois da última compra registrada.

CREATE OR REPLACE TABLE rfm AS
WITH hoje AS (
    SELECT MAX(data_compra) + INTERVAL 1 DAY AS dia FROM compras
)
SELECT
    c.cliente,
    CAST(FLOOR(EXTRACT(EPOCH FROM (h.dia - MAX(c.data_compra))) / 86400) AS INTEGER) AS recencia,
    COUNT(DISTINCT c.pedido)                                                         AS frequencia,
    SUM(c.valor)                                                                     AS valor
FROM compras AS c
CROSS JOIN hoje AS h
GROUP BY c.cliente, h.dia;

SELECT
    COUNT(*)                                                        AS clientes,
    ROUND(AVG(recencia), 1)                                         AS recencia_media,
    ROUND(AVG(frequencia), 3)                                       AS frequencia_media,
    ROUND(AVG(valor), 2)                                            AS valor_medio,
    ROUND(100.0 * AVG(CASE WHEN frequencia = 1 THEN 1 ELSE 0 END), 1) AS pct_comprou_1_vez
FROM rfm;

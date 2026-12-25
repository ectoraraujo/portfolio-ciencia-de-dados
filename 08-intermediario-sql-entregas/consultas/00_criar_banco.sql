-- Cria as tabelas do banco a partir dos arquivos CSV da Olist
-- e uma VIEW já limpa, usada em todas as outras consultas.

CREATE OR REPLACE TABLE pedidos    AS SELECT * FROM read_csv('../dados/olist_orders_dataset.csv');
CREATE OR REPLACE TABLE clientes   AS SELECT * FROM read_csv('../dados/olist_customers_dataset.csv');
CREATE OR REPLACE TABLE itens      AS SELECT * FROM read_csv('../dados/olist_order_items_dataset.csv');
CREATE OR REPLACE TABLE avaliacoes AS SELECT * FROM read_csv('../dados/olist_order_reviews_dataset.csv');

-- Uma linha por pedido entregue, com o prazo já calculado.
-- Comparo só as DATAS: o prazo está gravado como meia-noite, então quem
-- recebeu às 15h do último dia do prazo recebeu em dia.
CREATE OR REPLACE VIEW entregas AS
WITH ultima_avaliacao AS (
    -- alguns pedidos têm mais de uma avaliação: fico com a mais recente
    SELECT order_id, review_score, review_creation_date
    FROM (
        SELECT *, ROW_NUMBER() OVER (
                      PARTITION BY order_id
                      ORDER BY review_answer_timestamp DESC, review_id) AS ordem
        FROM avaliacoes
    ) AS a
    WHERE ordem = 1
)
SELECT
    p.order_id,
    c.customer_state                                                       AS estado,
    CAST(p.order_purchase_timestamp      AS DATE)                          AS data_compra,
    CAST(p.order_delivered_customer_date AS DATE)                          AS data_entrega,
    CAST(p.order_delivered_customer_date AS DATE)
      - CAST(p.order_purchase_timestamp AS DATE)                           AS dias_ate_entrega,
    CAST(p.order_estimated_delivery_date AS DATE)
      - CAST(p.order_purchase_timestamp AS DATE)                           AS dias_prometidos,
    CAST(p.order_delivered_customer_date AS DATE)
      - CAST(p.order_estimated_delivery_date AS DATE)                      AS dias_de_atraso,  -- negativo = chegou antes
    CASE WHEN CAST(p.order_delivered_customer_date AS DATE)
            > CAST(p.order_estimated_delivery_date AS DATE)
         THEN 1 ELSE 0 END                                                 AS atrasou,
    a.review_score                                                         AS nota,
    CAST(a.review_creation_date AS DATE)                                   AS data_avaliacao
FROM pedidos  AS p
JOIN clientes AS c              ON c.customer_id = p.customer_id
LEFT JOIN ultima_avaliacao AS a ON a.order_id    = p.order_id
WHERE p.order_status = 'delivered'
  AND p.order_delivered_customer_date IS NOT NULL;

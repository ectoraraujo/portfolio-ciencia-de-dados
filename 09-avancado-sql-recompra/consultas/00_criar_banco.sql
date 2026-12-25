-- Cria as tabelas e a VIEW "compras": uma linha por pedido entregue,
-- com o cliente de verdade e o valor pago.

CREATE OR REPLACE TABLE pedidos    AS SELECT * FROM read_csv('../dados/olist_orders_dataset.csv');
CREATE OR REPLACE TABLE clientes   AS SELECT * FROM read_csv('../dados/olist_customers_dataset.csv');
CREATE OR REPLACE TABLE pagamentos AS SELECT * FROM read_csv('../dados/olist_order_payments_dataset.csv');

CREATE OR REPLACE VIEW compras AS
WITH valor_pedido AS (
    -- Armadilha 1: um pedido pode ter vários pagamentos (cartão + vale).
    -- Somo ANTES do JOIN, senão o pedido apareceria repetido.
    SELECT order_id, SUM(payment_value) AS valor
    FROM pagamentos
    GROUP BY order_id
)
SELECT
    c.customer_unique_id           AS cliente,  -- Armadilha 2: customer_id muda a cada pedido
    p.order_id                     AS pedido,
    p.order_purchase_timestamp     AS data_compra,
    v.valor,
    CASE WHEN p.order_delivered_customer_date IS NULL THEN NULL   -- sem data, não dá para saber
         WHEN CAST(p.order_delivered_customer_date AS DATE)
            > CAST(p.order_estimated_delivery_date AS DATE)
         THEN 1 ELSE 0 END         AS atrasou
FROM pedidos      AS p
JOIN valor_pedido AS v ON v.order_id    = p.order_id
JOIN clientes     AS c ON c.customer_id = p.customer_id
WHERE p.order_status = 'delivered';

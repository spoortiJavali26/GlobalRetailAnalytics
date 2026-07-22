CREATE TABLE dw.FactSales (
    order_id VARCHAR(50),
    order_item_id INT,
    customer_id VARCHAR(50),
    product_id VARCHAR(50),
    seller_id VARCHAR(50),
    order_purchase_timestamp TIMESTAMP,
    payment_type VARCHAR(30),
    payment_installments INT,
    review_score INT,
    price NUMERIC(10,2),
    freight_value NUMERIC(10,2),
    freight_percentage NUMERIC(10,2),
    delivery_days INT,
    is_late_delivery BOOLEAN
);


SELECT COUNT(*) FROM public.order_items;  --112650
-- Expected rows = 112650 (From Base Table)

INSERT INTO dw.FactSales
(
    order_id,
    order_item_id,
    customer_id,
    product_id,
    seller_id,
    order_purchase_timestamp,
    payment_type,
    payment_installments,
    review_score,
    price,
    freight_value,
    freight_percentage,
    delivery_days,
    is_late_delivery
)

SELECT
    oi.order_id,
    oi.order_item_id,
    o.customer_id,
    oi.product_id,
    oi.seller_id,
    o.order_purchase_timestamp,
    p.payment_type,
    p.payment_installments,
    r.review_score,
    oi.price,
    oi.freight_value,
    oi.freight_percentage,
    o.delivery_days,
    o.is_late_delivery

FROM public.order_items oi

LEFT JOIN public.orders o
       ON oi.order_id = o.order_id

LEFT JOIN public.payments p
       ON oi.order_id = p.order_id

LEFT JOIN public.reviews r
       ON oi.order_id = r.order_id;
	   
select count(*) from dw.FactSales  -- 118310

select order_id, count(*) 
from public.payments
Group by order_id
HAVING COUNT(*) > 1
LIMIT 10;

-- Order has multiple payments so use payment_sequential and bring only one 
-- We don't need to check each payment so for this project we will keep one.

--TRUNCATE TABLE dw.FactSales;

INSERT INTO dw.FactSales
(
    order_id,
    order_item_id,
    customer_id,
    product_id,
    seller_id,
    order_purchase_timestamp,
    payment_type,
    payment_installments,
    review_score,
    price,
    freight_value,
    freight_percentage,
    delivery_days,
    is_late_delivery
)

SELECT
    oi.order_id,
    oi.order_item_id,
    o.customer_id,
    oi.product_id,
    oi.seller_id,
    o.order_purchase_timestamp,
    p.payment_type,
    p.payment_installments,
    r.review_score,
    oi.price,
    oi.freight_value,
    oi.freight_percentage,
    o.delivery_days,
    o.is_late_delivery

FROM public.order_items oi

LEFT JOIN public.orders o
       ON oi.order_id = o.order_id

LEFT JOIN (
    SELECT *
    FROM public.payments
    WHERE payment_sequential = 1
) p
       ON oi.order_id = p.order_id

LEFT JOIN public.reviews r
       ON oi.order_id = r.order_id;


select count(*) from dw.FactSales  -- new: 113314 old: 118310

SELECT
    order_id,
    COUNT(*) AS review_count
FROM public.reviews
GROUP BY order_id
HAVING COUNT(*) > 1
LIMIT 10;
-- One order has multiple reviews. 
-- Get distinct review

--TRUNCATE TABLE dw.FactSales;


INSERT INTO dw.FactSales
(
    order_id,
    order_item_id,
    customer_id,
    product_id,
    seller_id,
    order_purchase_timestamp,
    payment_type,
    payment_installments,
    review_score,
    price,
    freight_value,
    freight_percentage,
    delivery_days,
    is_late_delivery
)

SELECT
    oi.order_id,
    oi.order_item_id,
    o.customer_id,
    oi.product_id,
    oi.seller_id,
    o.order_purchase_timestamp,
    p.payment_type,
    p.payment_installments,
    r.review_score,
    oi.price,
    oi.freight_value,
    oi.freight_percentage,
    o.delivery_days,
    o.is_late_delivery

FROM public.order_items oi

LEFT JOIN public.orders o
    ON oi.order_id = o.order_id

LEFT JOIN
(
    SELECT *
    FROM public.payments
    WHERE payment_sequential = 1
) p
    ON oi.order_id = p.order_id

LEFT JOIN
(
    SELECT DISTINCT ON (order_id)
           order_id,
           review_score
    FROM public.reviews
    ORDER BY order_id, review_creation_date
) r
    ON oi.order_id = r.order_id;

select count(*) from dw.FactSales  -- Current: 112650 new: 113314 old: 118310

--Expected Rows : 112,650 (from Base Table : public.order_items)
--Actual Rows   : 112,650


-- Null IDs verification
SELECT COUNT(*) FROM dw.FactSales
WHERE customer_id IS NULL;

SELECT COUNT(*) FROM dw.FactSales
WHERE product_id IS NULL;

SELECT COUNT(*) FROM dw.FactSales
WHERE seller_id IS NULL;


SELECT * FROM dw.FactSales LIMIT 10;


select current_user; -- postgres
select session_user; -- postgres


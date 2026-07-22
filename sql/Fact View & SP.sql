CREATE VIEW reporting.vw_FactSales AS
SELECT
    fs.order_id,
    fs.order_item_id,
    fs.order_purchase_timestamp,
    fs.price,
    fs.freight_value,
    fs.freight_percentage,
    fs.delivery_days,
    fs.is_late_delivery,
    fs.review_score,
    fs.payment_type,
    fs.payment_installments,

    dc.customer_id,
    dc.customer_unique_id,
    dc.customer_city,
    dc.customer_state,

    dp.product_id,
    dp.product_category,
    dp.product_weight_g,
    dp.product_length_cm,
    dp.product_height_cm,
    dp.product_width_cm,

    ds.seller_id,
    ds.seller_city,
    ds.seller_state,

    dd.date,
    dd.year,
    dd.quarter,
    dd.month,
    dd.month_name,
    dd.day,
    dd.day_name

FROM dw.FactSales fs
LEFT JOIN dw.DimCustomer dc
ON fs.customer_id = dc.customer_id
LEFT JOIN dw.DimProduct dp
ON fs.product_id = dp.product_id
LEFT JOIN dw.DimSeller ds
ON fs.seller_id = ds.seller_id
LEFT JOIN dw.DimDate dd
ON fs.order_purchase_timestamp::DATE = dd.date;

select count(*) from reporting.vw_FactSales  -- 112650

-------------------------------------------------------------

CREATE OR REPLACE PROCEDURE dw.sp_LoadFactSales()
LANGUAGE plpgsql
AS $$
BEGIN

TRUNCATE TABLE dw.FactSales;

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

END;
$$;



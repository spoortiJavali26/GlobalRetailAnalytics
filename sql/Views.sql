-- Reporting Layer - Views 

CREATE VIEW reporting.vw_Sales AS

SELECT
    fs.order_id,
    fs.order_purchase_timestamp,
    dc.customer_city,
    dc.customer_state,
    dp.product_category,
    ds.seller_city,
    ds.seller_state,
    fs.payment_type,
    fs.payment_installments,
    fs.review_score,
    fs.price,
    fs.freight_value,
    fs.freight_percentage,
    fs.delivery_days,
    fs.is_late_delivery
FROM dw.FactSales fs

LEFT JOIN dw.DimCustomer dc
       ON fs.customer_id = dc.customer_id
LEFT JOIN dw.DimProduct dp
       ON fs.product_id = dp.product_id
LEFT JOIN dw.DimSeller ds
       ON fs.seller_id = ds.seller_id;



-- Dimension tables 

CREATE TABLE dw.DimCustomer AS

SELECT
    customer_id,
    customer_unique_id,
    customer_zip_code_prefix,
    customer_city,
    customer_state

FROM public.customers;


SELECT COUNT(*) FROM dw.DimCustomer;  -- 99441

----------------------------------------------------------------

CREATE TABLE dw.DimProduct AS

SELECT
    product_id,
    product_category,
    product_name_lenght,
    product_description_lenght,
    product_photos_qty,
    product_weight_g,
    product_length_cm,
    product_height_cm,
    product_width_cm

FROM public.products;

SELECT COUNT(*) FROM dw.DimProduct;  -- 32951

----------------------------------------------------------------

CREATE TABLE dw.DimSeller AS

SELECT
    seller_id,
    seller_zip_code_prefix,
    seller_city,
    seller_state

FROM public.sellers;

SELECT COUNT(*) FROM dw.DimSeller;  -- 3095

----------------------------------------------------------------

CREATE TABLE dw.DimPayment AS

SELECT DISTINCT
    payment_type,
    payment_installments

FROM public.payments;

SELECT COUNT(*) FROM dw.DimPayment;  -- 28

----------------------------------------------------------------

CREATE TABLE dw.DimDate AS

SELECT DISTINCT
    order_purchase_timestamp::DATE AS date,
    EXTRACT(YEAR FROM order_purchase_timestamp) AS year,
    EXTRACT(MONTH FROM order_purchase_timestamp) AS month,
    EXTRACT(DAY FROM order_purchase_timestamp) AS day,
    TO_CHAR(order_purchase_timestamp, 'Month') AS month_name,
    EXTRACT(QUARTER FROM order_purchase_timestamp) AS quarter,
    TO_CHAR(order_purchase_timestamp, 'Day') AS day_name

FROM public.orders

ORDER BY date;

SELECT COUNT(*) FROM dw.DimDate;  



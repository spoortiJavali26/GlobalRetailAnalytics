--1.p_LoadDimCustomer
CREATE OR REPLACE PROCEDURE dw.sp_LoadDimCustomer()
LANGUAGE plpgsql
AS $$
BEGIN

TRUNCATE TABLE dw.DimCustomer;

INSERT INTO dw.DimCustomer
(
    customer_id,
    customer_unique_id,
    customer_zip_code_prefix,
    customer_city,
    customer_state
)
SELECT
    customer_id,
    customer_unique_id,
    customer_zip_code_prefix,
    customer_city,
    customer_state
FROM public.customers;

END;
$$;


--2. sp_LoadDimProduct
CREATE OR REPLACE PROCEDURE dw.sp_LoadDimProduct()
LANGUAGE plpgsql
AS $$
BEGIN

TRUNCATE TABLE dw.DimProduct;

INSERT INTO dw.DimProduct
(
    product_id,
    product_category,
    product_name_lenght,
    product_description_lenght,
    product_photos_qty,
    product_weight_g,
    product_length_cm,
    product_height_cm,
    product_width_cm
)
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

END;
$$;


--3. sp_LoadDimSeller
CREATE OR REPLACE PROCEDURE dw.sp_LoadDimSeller()
LANGUAGE plpgsql
AS $$
BEGIN

TRUNCATE TABLE dw.DimSeller;

INSERT INTO dw.DimSeller
(
    seller_id,
    seller_zip_code_prefix,
    seller_city,
    seller_state
)
SELECT
    seller_id,
    seller_zip_code_prefix,
    seller_city,
    seller_state
FROM public.sellers;

END;
$$;


--4. sp_LoadDimPayment
CREATE OR REPLACE PROCEDURE dw.sp_LoadDimPayment()
LANGUAGE plpgsql
AS $$
BEGIN

TRUNCATE TABLE dw.DimPayment;

INSERT INTO dw.DimPayment
(
    payment_type,
    payment_installments
)
SELECT DISTINCT
    payment_type,
    payment_installments
FROM public.payments;

END;
$$;


--5. sp_LoadDimDate
CREATE OR REPLACE PROCEDURE dw.sp_LoadDimDate()
LANGUAGE plpgsql
AS $$
BEGIN

TRUNCATE TABLE dw.DimDate;

INSERT INTO dw.DimDate
(
    date,
    year,
    quarter,
    month,
    month_name,
    day,
    day_name
)
SELECT DISTINCT
    order_purchase_timestamp::DATE,
    EXTRACT(YEAR FROM order_purchase_timestamp),
    EXTRACT(QUARTER FROM order_purchase_timestamp),
    EXTRACT(MONTH FROM order_purchase_timestamp),
    TO_CHAR(order_purchase_timestamp, 'Month'),
    EXTRACT(DAY FROM order_purchase_timestamp),
    TO_CHAR(order_purchase_timestamp, 'Day')
FROM public.orders
ORDER BY order_purchase_timestamp::DATE;

END;
$$;


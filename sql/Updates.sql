-- Update 1 
-- If the relationship is only on payment_type, 
--then one payment_type in the fact table can match many rows in DimPayment, 
--which can produce ambiguous filtering.
-- So add Payment_Key in DimPayment & FactSales table 


--alter table dw.DimPayment
--add column Payment_Key varchar(50);

--update dw.DimPayment 
--set Payment_Key = payment_type || '_' || payment_installments;

SELECT * FROM dw.DimPayment LIMIT 20;


--ALTER TABLE dw.FactSales
--ADD COLUMN payment_key VARCHAR(50);

--UPDATE dw.FactSales
--SET payment_key = payment_type || '_' || payment_installments;

SELECT
    payment_type,
    payment_installments,
    payment_key
FROM dw.FactSales LIMIT 10;

-- Altered View as well
-- Added fs.payment_key, below fs.payment_installments,
-- Refresh Power BI
---------------------------------------------------------------------------------------------------------

-- Update 2 
-- We do not have complete State_name for customer so adding a new column. 


--ALTER TABLE dw.DimCustomer
--ADD COLUMN customer_state_name VARCHAR(50);

/*
UPDATE dw.DimCustomer
SET customer_state_name =
CASE customer_state
    WHEN 'AC' THEN 'Acre'
    WHEN 'AL' THEN 'Alagoas'
    WHEN 'AP' THEN 'Amapá'
    WHEN 'AM' THEN 'Amazonas'
    WHEN 'BA' THEN 'Bahia'
    WHEN 'CE' THEN 'Ceará'
    WHEN 'DF' THEN 'Distrito Federal'
    WHEN 'ES' THEN 'Espírito Santo'
    WHEN 'GO' THEN 'Goiás'
    WHEN 'MA' THEN 'Maranhão'
    WHEN 'MT' THEN 'Mato Grosso'
    WHEN 'MS' THEN 'Mato Grosso do Sul'
    WHEN 'MG' THEN 'Minas Gerais'
    WHEN 'PA' THEN 'Pará'
    WHEN 'PB' THEN 'Paraíba'
    WHEN 'PR' THEN 'Paraná'
    WHEN 'PE' THEN 'Pernambuco'
    WHEN 'PI' THEN 'Piauí'
    WHEN 'RJ' THEN 'Rio de Janeiro'
    WHEN 'RN' THEN 'Rio Grande do Norte'
    WHEN 'RS' THEN 'Rio Grande do Sul'
    WHEN 'RO' THEN 'Rondônia'
    WHEN 'RR' THEN 'Roraima'
    WHEN 'SC' THEN 'Santa Catarina'
    WHEN 'SP' THEN 'São Paulo'
    WHEN 'SE' THEN 'Sergipe'
    WHEN 'TO' THEN 'Tocantins'
END;
*/

SELECT DISTINCT customer_state, customer_state_name
FROM dw.DimCustomer
ORDER BY customer_state;

-- Doing same for Seller State as well.

--ALTER TABLE dw.DimSeller
--ADD COLUMN seller_state_name VARCHAR(50);

/*
UPDATE dw.DimSeller
SET seller_state_name =
CASE seller_state
    WHEN 'AC' THEN 'Acre'
    WHEN 'AL' THEN 'Alagoas'
    WHEN 'AP' THEN 'Amapá'
    WHEN 'AM' THEN 'Amazonas'
    WHEN 'BA' THEN 'Bahia'
    WHEN 'CE' THEN 'Ceará'
    WHEN 'DF' THEN 'Distrito Federal'
    WHEN 'ES' THEN 'Espírito Santo'
    WHEN 'GO' THEN 'Goiás'
    WHEN 'MA' THEN 'Maranhão'
    WHEN 'MT' THEN 'Mato Grosso'
    WHEN 'MS' THEN 'Mato Grosso do Sul'
    WHEN 'MG' THEN 'Minas Gerais'
    WHEN 'PA' THEN 'Pará'
    WHEN 'PB' THEN 'Paraíba'
    WHEN 'PR' THEN 'Paraná'
    WHEN 'PE' THEN 'Pernambuco'
    WHEN 'PI' THEN 'Piauí'
    WHEN 'RJ' THEN 'Rio de Janeiro'
    WHEN 'RN' THEN 'Rio Grande do Norte'
    WHEN 'RS' THEN 'Rio Grande do Sul'
    WHEN 'RO' THEN 'Rondônia'
    WHEN 'RR' THEN 'Roraima'
    WHEN 'SC' THEN 'Santa Catarina'
    WHEN 'SP' THEN 'São Paulo'
    WHEN 'SE' THEN 'Sergipe'
    WHEN 'TO' THEN 'Tocantins'
END;
*/

SELECT DISTINCT seller_state, seller_state_name
FROM dw.DimSeller
ORDER BY seller_state;

-- Refresh Power BI
-- Since columns added to Dimension tables so just refresh. 

---------------------------------------------------------------------------------------------------------

-- Update 3 
-- We did not have Order Status in fact table, bringing Order Status.

-- Open View and fact table in Create To mode

-- Drop view first
-- because Postgre will not let you delete fact table because view depends on it.

-- Drop Fact table

-- add "order_status VARCHAR(30),"  below seller_id in factSales table.
-- add "fs.order_status," below order_item_id in fact view. 

-- Update Fact Load SP 
--dw.sp_loadfactsales()

INSERT INTO dw.FactSales
(
    order_id,
    order_item_id,
    customer_id,
    product_id,
    seller_id,
    order_status,                -- <-- ADD HERE
    order_purchase_timestamp,
    ..........
)

SELECT
    oi.order_id,
    oi.order_item_id,
    o.customer_id,
    oi.product_id,
    oi.seller_id,
    o.order_status,              -- <-- ADD HERE
    o.order_purchase_timestamp,
    ..........
    
--Run SP : CALL dw.sp_loadfactsales()

---------------------------------------------------------------------------------------------------------


	

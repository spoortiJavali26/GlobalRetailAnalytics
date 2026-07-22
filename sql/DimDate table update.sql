-- Table: dw.dimdate

-- DROP TABLE IF EXISTS dw.dimdate;

CREATE TABLE IF NOT EXISTS dw.dimdate
(
    date date,
    year numeric,
    month numeric,
    day numeric,
    month_name text COLLATE pg_catalog."default",
    quarter numeric,
    day_name text COLLATE pg_catalog."default"
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS dw.dimdate
    OWNER to postgres;

------------------------------------------------

-- Updated DimDate table 
-- Instead of generating DimDate from the orders table, 
-- build a proper calendar table that contains every single date in the range.

-- Make DimDate tables as Date table. 
-- "The date column can't have gaps in dates."
-- Power BI requires a continuous calendar when you mark a table as a Date Table.

--TRUNCATE TABLE dw.DimDate;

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
SELECT
    d::DATE,
    EXTRACT(YEAR FROM d),
    EXTRACT(QUARTER FROM d),
    EXTRACT(MONTH FROM d),
    TO_CHAR(d, 'Month'),
    EXTRACT(DAY FROM d),
    TO_CHAR(d, 'Day')
FROM generate_series(
    (SELECT MIN(order_purchase_timestamp)::DATE FROM public.orders),
    (SELECT MAX(order_purchase_timestamp)::DATE FROM public.orders),
    INTERVAL '1 day'
) AS d;


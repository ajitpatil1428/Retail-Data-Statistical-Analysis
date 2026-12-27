
SELECT COUNT(*) FROM public.retail_sales;

COPY public.retail_sales
FROM 'C:/AJIT PATIL/Week 2 Data Science Project/retail_sales_raw_dataset.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE,
    DELIMITER ',',
    ENCODING 'UTF8'
);

SELECT COUNT(*) FROM public.retail_sales;

--Display All Sales Records
SELECT * FROM public.retail_sales;

--Display Product Names and Categories
SELECT product_name, product_category
FROM public.retail_sales;

--all unique product categories.
SELECT DISTINCT product_category
FROM public.retail_sales;

--all unique city.
SELECT DISTINCT city
FROM public.retail_sales;

--transactions from a selected city
SELECT *
FROM public.retail_sales
WHERE city = 'Mumbai';

--transactions above a suitable sales
SELECT *
FROM public.retail_sales
WHERE sales_amount > 1000;

--Arrange sales from highest to lowest
SELECT order_id, sales_amount
FROM public.retail_sales
ORDER BY sales_amount DESC;

SELECT COUNT(*) 
FROM public.retail_sales;

TRUNCATE TABLE public.retail_sales;

COPY public.retail_sales
FROM 'C:/AJIT PATIL/Week 2 Data Science Project/retail_sales_raw_dataset.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE,
    DELIMITER ',',
    ENCODING 'UTF8'
);

SELECT COUNT(*) AS total_records
FROM public.retail_sales;

--total number of transactions
SELECT COUNT(*) AS total_transactions
FROM public.retail_sales;

--total sales.
SELECT SUM(sales_amount) AS total_sales
FROM public.retail_sales;

--Average Transaction Sales
SELECT AVG(sales_amount) AS average_transaction_sales
FROM public.retail_sales;

--Highest Sales Value
SELECT MAX(sales_amount) AS highest_sales
FROM public.retail_sales;

--Lowest Sales Value
SELECT MIN(sales_amount) AS lowest_sales
FROM public.retail_sales;

--Category-wise Total Sales
SELECT
    INITCAP(LOWER(product_category)) AS product_category,
    SUM(sales_amount) AS total_sales
FROM public.retail_sales
GROUP BY LOWER(product_category)
ORDER BY total_sales DESC;

--city-wise Total Sales
SELECT
    city,
    SUM(sales_amount) AS total_sales
FROM public.retail_sales
GROUP BY city
ORDER BY total_sales DESC;

--Product-wise Quantity Sold
SELECT
    product_name,
    SUM(quantity) AS total_quantity_sold
FROM public.retail_sales
GROUP BY product_name
ORDER BY total_quantity_sold DESC;

--city-wise Transaction Count
SELECT
    city,
    COUNT(*) AS transaction_count
FROM public.retail_sales
GROUP BY city
ORDER BY transaction_count DESC;

--Highest-selling Product by Total Sales
SELECT
    product_name,
    SUM(sales_amount) AS total_sales
FROM public.retail_sales
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 1;
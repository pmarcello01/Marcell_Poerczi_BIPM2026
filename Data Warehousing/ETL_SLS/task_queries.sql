-- 1. Number of lenses sold per sales channel
SELECT fact_sale.sales_channel, COUNT(sale_id)
FROM fact_sale
GROUP BY fact_sale.sales_channel;

--2. Total sales per lens category for the year 2013 ordered by the total sales in descending order
SELECT SUM(sales) AS total_sales, lens_category
FROM fact_sale 
    LEFT JOIN dim_date USING(date_tk)
    LEFT JOIN dim_lens USING(lens_tk)
WHERE dim_date.the_year = 2013
GROUP BY lens_category
ORDER BY total_sales DESC;

--3. Total sales per sales channel and lens category
SELECT  fact_sale.sales_channel, lens_category, SUM(sales) AS total_sales
FROM fact_sale 
    LEFT JOIN dim_lens USING(lens_tk)
GROUP BY fact_sale.sales_channel, lens_category
ORDER BY total_sales DESC;

--4. All cities with its total sales that have more than 200 Euro sales ordered by sales in descending order
SELECT dim_customer.city, sum(sales) AS total_sales
FROM fact_sale
    LEFT JOIN dim_customer USING(customer_tk)
GROUP BY dim_customer.city
HAVING sum(sales) > 200
ORDER BY total_sales DESC;

--5. Total sales for lenses with a minimal focal length larger than 50
SELECT sum(sales)
FROM fact_sale
    LEFT JOIN dim_lens USING(lens_tk)
WHERE dim_lens.focal_length_min >50;

--6. Average sales price per week day ordered by week day
SELECT day_of_week, AVG(sales)
FROM fact_sale
    LEFT JOIN dim_date USING(date_tk)
GROUP BY day_of_week
ORDER BY day_of_week ASC;
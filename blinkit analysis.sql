-- BLINKIT SALES ANALYSIS
-- PostgreSQL Business Analysis

select count(*) from blinkit_sales;
select * from blinkit_sales limit 10;

Section 1: Sales Performance
-- Q1. Outlet Performance Classification
-- Business Question:
-- Classify each outlet into three performance categories based on total sales:
-- High Performance: Sales above 200,000
-- Medium Performance: Sales between 100,000 and 200,000
-- Low Performance: Sales below 100,000

select outlet_identifier,sum(Sales) as total_sales,
case when sum(sales)>200000 then 'High Performance'
when sum(sales)>=100000 then 'Medium Performance'
else 'Low Performance' end as Performance_Category 
from blinkit_sales
group by outlet_identifier 
ORDER BY total_sales DESC;

--Q2. Outlet Sales Contribution
--Calculate the percentage contribution of each outlet type to 
--total Blinkit sales and rank outlet types from highest to lowest contribution.

select outlet_type, ROUND(SUM(sales)::numeric, 2) as total_sales,
Round((sum(sales)*100/(select sum(sales) from blinkit_sales))::numeric,2) as percent,
RANK() OVER (ORDER BY SUM(sales) DESC )AS sales_rank
from blinkit_sales
group by outlet_type order by sales_rank;

--Section 2: Product Analysis
--Q3. Top 5 Product Categories
--Identify the top 5 item categories based on total sales and 
--calculate their percentage contribution to overall sales.

select item_type,sum(sales) as total_sales,
sum(sales)*100/(select sum(sales) from blinkit_sales) as Percent
from blinkit_sales
group by item_type order by total_sales desc limit 5;

--Q4. Product Rating Classification

--Classify product categories based on average customer ratings:
--- Excellent: Rating greater than or equal to 4
--- Good: Rating between 3 and 4
--- Needs Improvement: Rating below 3
--Display the average rating and total sales for each category.

SELECT item_type,
    ROUND(AVG(rating)::numeric, 2) AS avg_rating,
    CASE
        WHEN AVG(rating) >= 4 THEN 'Excellent'
        WHEN AVG(rating) >= 3 THEN 'Good'
        ELSE 'Needs Improvement'
    END AS rating_category
FROM blinkit_sales
GROUP BY item_type
ORDER BY avg_rating DESC;

--Section 3: Outlet Performance

--Q5. Outlet Size Performance Ranking
--Rank outlet sizes based on total sales and identify which outlet size
--performs best.
SELECT
    outlet_size,
    Round(SUM(sales)::Numeric,2) AS total_sales,
    RANK() OVER (
        ORDER BY SUM(sales) DESC
    ) AS sales_rank
FROM blinkit_sales
GROUP BY outlet_size
ORDER BY sales_rank;

--Q6. Location-wise Top Performing Outlet Type
--Identify the highest-selling outlet type within each outlet location tier.
WITH outlet_performance AS (
    SELECT
        outlet_location_type,
        outlet_type,
        Round(SUM(sales)::Numeric,2) AS total_sales
    FROM blinkit_sales
    GROUP BY
        outlet_location_type,
        outlet_type),

ranked_outlets AS (
    SELECT outlet_location_type,
    outlet_type,total_sales,
        ROW_NUMBER() OVER 
            (PARTITION BY outlet_location_type
            ORDER BY total_sales DESC)
         AS sales_rank
    FROM outlet_performance)

SELECT
    outlet_location_type,
    outlet_type,
    total_sales,
    sales_rank
FROM ranked_outlets
WHERE sales_rank = 1
ORDER BY outlet_location_type;

--Section 4: Advanced SQL Analysis

--Q7. Above-Average Sales Categories
--Identify product categories whose total sales are higher than the
--average sales across all product categories.
WITH category_sales AS (
    SELECT item_type,
    SUM(sales) AS total_sales
    FROM blinkit_sales
    GROUP BY item_type)

SELECT item_type,total_sales
FROM category_sales
WHERE total_sales > (
    SELECT AVG(total_sales)
    FROM category_sales)
ORDER BY total_sales DESC;

--Q8. Fat Content Sales Comparison
--Compare Low Fat and Regular products based on total sales, average sales
--and percentage contribution. Rank them according to total sales.
SELECT
    item_fat_content,
    SUM(sales) AS total_sales,
    ROUND(AVG(sales)::numeric, 2) AS avg_sales,
    ROUND((SUM(sales) * 100.0 /
            (SELECT SUM(sales) FROM blinkit_sales)
        )::numeric,2) AS sales_percentage,
RANK() OVER (ORDER BY SUM(sales) DESC)
     AS sales_rank
FROM blinkit_sales
GROUP BY item_fat_content
ORDER BY sales_rank;

--Section 5: Business Insights

--Q9. High Sales but Low Customer Rating
--Identify product categories that generate above-average sales but have
--below-average customer ratings. Classify them as business improvement 
--opportunities.
WITH category_analysis AS (
    SELECT
        item_type,
        Round(SUM(sales)::Numeric,2) AS total_sales,
        AVG(rating) AS avg_rating
    FROM blinkit_sales
    GROUP BY item_type
)

SELECT
    item_type,
    total_sales,
    ROUND(avg_rating::numeric, 2) AS avg_rating
FROM category_analysis
WHERE
    total_sales > (
        SELECT AVG(total_sales)
        FROM category_analysis
    )
    AND avg_rating < (
        SELECT AVG(rating)
        FROM blinkit_sales
    )
ORDER BY total_sales DESC;


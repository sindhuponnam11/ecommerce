use flipkart_db;

#1. find total products and avg rating
select
count(*) as total_products,
avg(rating) as average_rating
from products;

#Find the minimum, maximum, and average retail price.
select
min(retail_price) as minimum,
max(retail_price)as maximum,
avg(retail_price) as average_retail
from products;

#Find the minimum, maximum, and average calculated discount percentage.
select
min(discount_percentage) as minimum_discount,
max(discount_percentage)as maximum_discount,
avg(discount_percentage) as average_discount
from products;

#4.Find products with a calculated discount percentage greater than 30%
SELECT product_name, discount_percentage
FROM products
WHERE discount_percentage > 30;

#5.Find products with a customer rating of 4.0 or higher.
SELECT product_name, brand, rating
FROM products
WHERE rating >= 4.0;

#6.Find the number of product listings in each category and subcategory.
SELECT
    category,
    sub_category,
    COUNT(*) AS total_products
FROM products
GROUP BY category, sub_category;

#7.Find the average calculated discount percentage for each category.
select
category,
avg(discount_percentage) as avg_discount
from products
group by category;

#8.Find categories having more than 100 product listings.
select
category,
COUNT(*) AS total_products
FROM products
GROUP BY category
HAVING COUNT(*) > 100;

#9.Find brands having more than 10 product listings.alter
select
brand,
count(*)as total_products
from products
group by brand
having count(*)>10;

#10.Find the top 10 products with the highest calculated discount percentage.
select 
product_name,
discount_percentage
from products
order by (discount_percentage)desc
limit 10;

#11.Compare sellers by average product rating and total customer review count.
SELECT
    seller_name,
    AVG(rating) AS avg_rating,
    SUM(num_reviews) AS total_reviews
FROM products
GROUP BY seller_name
ORDER BY avg_rating DESC;

#12.selrs having more than 10,000 total customer reviews
SELECT
    seller_name,
    SUM(num_reviews) AS total_reviews
FROM products
GROUP BY seller_name
HAVING SUM(num_reviews) > 10000
ORDER BY total_reviews DESC;

#13.Find products whose discount price is higher than the average discount price using a subquery
SELECT
    product_name,
    discount_price
FROM products
WHERE discount_price > (
    SELECT AVG(discount_price)
    FROM products
);

#14.Combine records from multiple product tables using UNION ALL, selecting corresponding columns in the same order and using NULL for unavailable fields.

SELECT
    product_id,
    product_name,
    category,
    sub_category,
    brand,
    retail_price,
    discount_price,
    discount_percentage,
    discount_amount,
    rating,
    num_reviews
FROM products

UNION ALL

SELECT
    product_id,
    product_name,
    category,
    NULL AS sub_category,
    brand,
    retail_price,
    discount_price,
    discount_percentage,
    discount_amount,
    rating,
    num_reviews
FROM category_catalog;
USE BikeStores;
GO

----------------------------------------------------
-- 1. List all customers' first and last names along with their email addresses
----------------------------------------------------
SELECT first_name, last_name, email
FROM sales.customers;

----------------------------------------------------
-- 2. Retrieve all orders processed by a specific staff member (e.g., staff_id = 3)
----------------------------------------------------
SELECT *
FROM sales.orders
WHERE staff_id = 3;

----------------------------------------------------
-- 3. Get all products that belong to a category named "Mountain Bikes"
----------------------------------------------------
SELECT p.*
FROM production.products p
JOIN production.categories c ON p.category_id = c.category_id
WHERE c.category_name = 'Mountain Bikes';

----------------------------------------------------
-- 4. Count the total number of orders per store
----------------------------------------------------
SELECT store_id, COUNT(order_id) AS total_orders
FROM sales.orders
GROUP BY store_id;

----------------------------------------------------
-- 5. List all orders that have not been shipped yet (shipped_date is null)
----------------------------------------------------
SELECT *
FROM sales.orders
WHERE shipped_date IS NULL;

----------------------------------------------------
-- 6. Display each customerís full name and the number of orders they have placed
----------------------------------------------------
SELECT 
    c.first_name + ' ' + c.last_name AS full_name,
    COUNT(o.order_id) AS total_orders
FROM sales.customers c
LEFT JOIN sales.orders o ON c.customer_id = o.customer_id
GROUP BY c.first_name, c.last_name;

----------------------------------------------------
-- 7. List all products that have never been ordered (not found in order_items)
----------------------------------------------------
SELECT p.*
FROM production.products p
LEFT JOIN sales.order_items oi ON p.product_id = oi.product_id
WHERE oi.product_id IS NULL;

----------------------------------------------------
-- 8. Display products that have a quantity of less than 5 in any store stock
----------------------------------------------------
SELECT DISTINCT p.*
FROM production.products p
JOIN production.stocks s ON p.product_id = s.product_id
WHERE s.quantity < 5;

----------------------------------------------------
-- 9. Retrieve the first product from the products table
----------------------------------------------------
SELECT TOP 1 *
FROM production.products;

----------------------------------------------------
-- 10. Retrieve all products from the products table with a certain model year
----------------------------------------------------
DECLARE @model_year INT = 2020;
SELECT *
FROM production.products
WHERE model_year = @model_year;

----------------------------------------------------
-- 11. Display each product with the number of times it was ordered
----------------------------------------------------
SELECT 
    p.product_name,
    COUNT(oi.order_id) AS order_count
FROM production.products p
LEFT JOIN sales.order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_name;

----------------------------------------------------
-- 12. Count the number of products in a specific category
----------------------------------------------------
DECLARE @category_id INT = 2;
SELECT COUNT(*) AS product_count
FROM production.products
WHERE category_id = @category_id;

----------------------------------------------------
-- 13. Calculate the average list price of products
----------------------------------------------------
SELECT AVG(list_price) AS average_list_price
FROM production.products;

----------------------------------------------------
-- 14. Retrieve a specific product from the products table by ID
----------------------------------------------------
DECLARE @product_id INT = 10;
SELECT *
FROM production.products
WHERE product_id = @product_id;

----------------------------------------------------
-- 15. List all products that were ordered with a quantity greater than 3 in any order
----------------------------------------------------
SELECT DISTINCT p.*
FROM production.products p
JOIN sales.order_items oi ON p.product_id = oi.product_id
WHERE oi.quantity > 3;

----------------------------------------------------
-- 16. Display each staff memberís name and how many orders they processed
----------------------------------------------------
SELECT 
    s.first_name + ' ' + s.last_name AS staff_name,
    COUNT(o.order_id) AS orders_processed
FROM sales.staffs s
LEFT JOIN sales.orders o ON s.staff_id = o.staff_id
GROUP BY s.first_name, s.last_name;

----------------------------------------------------
-- 17. List active staff members only (active = true) along with their phone numbers
----------------------------------------------------
SELECT first_name, last_name, phone
FROM sales.staffs
WHERE active = 1;

----------------------------------------------------
-- 18. List all products with their brand name and category name
----------------------------------------------------
SELECT 
    p.product_name,
    b.brand_name,
    c.category_name
FROM production.products p
JOIN production.brands b ON p.brand_id = b.brand_id
JOIN production.categories c ON p.category_id = c.category_id;

----------------------------------------------------
-- 19. Retrieve orders that are completed
-- (·Ê order_status —ﬁ„Ì° €Ì¯— "Completed" »«·ﬁÌ„… «·—ﬁ„Ì… «·„‰«”»…)
----------------------------------------------------
SELECT *
FROM sales.orders
WHERE order_status = 'Completed' OR order_status = 4;

----------------------------------------------------
-- 20. List each product with the total quantity sold (sum of quantity from order_items)
----------------------------------------------------
SELECT 
    p.product_name,
    SUM(oi.quantity) AS total_quantity_sold
FROM production.products p
JOIN sales.order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_name;

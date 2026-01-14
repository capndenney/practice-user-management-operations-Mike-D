-- Task 1 JOIN statement
SELECT 
    CONCAT(customers.first_name, ' ', customers.last_name) AS Customer, 
    COUNT(orders.order_date) AS Number_of_Visits 
FROM customers
LEFT JOIN orders ON customers.id = orders.customer_id
GROUP BY customers.id
ORDER BY customers.last_name;

-- Task 2 GROUP BY with Aggregate functions like SUM or COUNT
-- Two birds with one stone on that one.
SELECT 
    CONCAT(customers.first_name, ' ', customers.last_name) AS Customer, 
    COUNT(orders.order_date) AS Number_of_Visits 
FROM customers
LEFT JOIN orders ON customers.id = orders.customer_id
GROUP BY customers.id
ORDER BY customers.last_name;

-- Apply WHERE and HAVING clause to filter data
SELECT 

-- Practice using Subqueries to create dynamic filters
-- Query to find top customers in terms of spend
SELECT 
    CONCAT(customers.first_name, ' ', customers.last_name) AS Customer, 
    SUM(orders.total_amount) AS Total_Spend
FROM customers
LEFT JOIN orders ON customers.id = orders.customer_id
GROUP BY customers.id
HAVING Total_Spend > (SELECT AVG(avg_spend) FROM (
		SELECT SUM(total_amount) AS avg_spend
        FROM orders
        GROUP BY customer_id
	) AS cust_avgs
);


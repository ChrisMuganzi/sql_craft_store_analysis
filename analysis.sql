---query to return first names and last names and the city
SELECT first_name, last_name, city FROM customers;
---query to return products with a price greater than ugx 30,000 
SELECT * FROM products WHERE  price > 30000;
---query to return total number of orders
SELECT COUNT(*) AS total_number_of_orders FROM orders;
---query for list of all orders
SELECT orders.order_id, customers.first_name, customers.last_name, products.product_name
FROM orders
JOIN customers ON orders.customer_id = customers.customer_id
JOIN products ON orders.product_id = products.product_id;
--query for the orders for every customer
SELECT customers.first_name, COUNT(orders.order_id) AS total_orders
FROM orders
JOIN customers ON orders.customer_id = customers.customer_id
GROUP BY customers.first_name;
--query for revenue for every product
SELECT products.product_name, SUM(orders.quantity *products.price) AS total_revenue
FROM orders
JOIN products ON orders.product_id = products.product_id
GROUP BY products.product_name;

---query for most valuable customer
SELECT customers.first_name, customers.last_name, SUM(orders.quantity * products.price) AS total_spent
FROM orders
JOIN customers ON orders.customer_id = customers.customer_id
JOIN products ON orders.product_id = products.product_id
GROUP BY customers.first_name, customers.last_name
ORDER BY total_spent DESC;

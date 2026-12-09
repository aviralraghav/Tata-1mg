--total orders,delivered orders,revenue and average order value of OCT 2026


--total orders 
SELECT COUNT(*) AS total_orders FROM orders
WHERE EXTRACT(YEAR FROM order_datetime) = 2026
  AND EXTRACT(MONTH FROM order_datetime) = 10;


--delivered orders
SELECT COUNT(order_status) AS delivered_orders FROM orders
WHERE order_status = 'Delivered' AND EXTRACT(YEAR FROM order_datetime) = 2026
  AND EXTRACT(MONTH FROM order_datetime) = 10;


--revenue
SELECT SUM(order_value) AS revenue FROM orders
WHERE order_status = 'Delivered' AND EXTRACT(YEAR FROM order_datetime) = 2026
  AND EXTRACT(MONTH FROM order_datetime) = 10;

--AOV
SELECT ROUND(AVG(order_value), 2) AS average
FROM orders
WHERE EXTRACT(YEAR FROM order_datetime) = 2026
  AND EXTRACT(MONTH FROM order_datetime) = 10;
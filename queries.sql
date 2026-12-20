-- Practice project: PostgreSQL queries (learning only)
-- Sample schema: users(id, name, city), products(id, name, price),
-- orders(id, user_id, product_id, quantity, created_at)

-- 1. Basic filtering
SELECT id, name, city FROM users WHERE city = 'Mumbai' ORDER BY name;

-- 2. Join: orders with customer and product names
SELECT u.name, p.name AS product, o.quantity, o.created_at
FROM orders o
JOIN users u ON u.id = o.user_id
JOIN products p ON p.id = o.product_id
ORDER BY o.created_at DESC
LIMIT 20;

-- 3. Aggregation: revenue per product
SELECT p.name, SUM(o.quantity * p.price) AS revenue
FROM orders o JOIN products p ON p.id = o.product_id
GROUP BY p.name HAVING SUM(o.quantity * p.price) > 10000
ORDER BY revenue DESC;

-- 4. CTE: top customers
WITH totals AS (
  SELECT user_id, COUNT(*) AS order_count FROM orders GROUP BY user_id
)
SELECT u.name, t.order_count FROM totals t
JOIN users u ON u.id = t.user_id ORDER BY t.order_count DESC LIMIT 5;

-- 5. Window function: rank products by price
SELECT name, price, RANK() OVER (ORDER BY price DESC) AS price_rank FROM products;

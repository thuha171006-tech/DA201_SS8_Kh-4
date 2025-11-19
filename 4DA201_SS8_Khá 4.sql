CREATE TABLE Products_b (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(255),
    category VARCHAR(100),
    price DECIMAL(12,2)
);
CREATE TABLE Orders_b(
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(12,2)
);

-- GROUP BY — Đếm số lượng sản phẩm trong mỗi danh mục--
SELECT 
	category,
    COUNT(*) AS number_of_products
FROM Products_b
GROUP BY category;

-- GROUP BY + SUM — Tổng doanh thu theo khách hàng--
SELECT 
    customer_id,
    SUM(total_amount) AS total_spent
FROM Orders
GROUP BY customer_id;

-- GROUP BY + nhiều hàm tổng hợp — Thống kê theo danh mục sản phẩm--
SELECT
    category,
    COUNT(*) AS product_count,
    AVG(price) AS avg_price,
    MAX(price) AS max_price,
    MIN(price) AS min_price
FROM Products_b
GROUP BY category;

-- HAVING — Khách hàng có tổng chi tiêu > 1000--
SELECT
    customer_id,
    SUM(total_amount) AS total_spent
FROM Orders
GROUP BY customer_id
HAVING SUM(total_amount) > 1000;

-- HAVING + COUNT — Danh mục có hơn 5 sản phẩm--
SELECT
    category,
    COUNT(*) AS product_count
FROM Products_b
GROUP BY category
HAVING COUNT(*) > 5;

-- GROUP BY + ORDER BY + LIMIT — Top 3 khách hàng chi tiêu nhiều nhất--
SELECT
    customer_id,
    SUM(total_amount) AS total_spent
FROM Orders
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 3;

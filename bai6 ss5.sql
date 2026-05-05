CREATE DATABASE order_db;
use order_db;

CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NULL,
    total_amount DECIMAL(15, 2),
    status VARCHAR(50),
    note TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO Orders (user_id, total_amount, status, note) VALUES 
(101, 4500000, 'DELIVERED', 'Giao hàng gấp trong sáng nay'),
(NULL, 3000000, 'PENDING', 'Khách vãng lai đặt'),
(102, 2500000, 'PROCESSING', 'Làm gấp cho khách'),
(NULL, 5000000, 'SHIPPING', 'Đơn hàng ưu tiên');

SELECT *, 
    CASE 
        WHEN total_amount > 4000000 THEN 'Nguy hiểm'
        ELSE 'Bình thường'
    END AS Alert_Level
FROM Orders
WHERE 
    status != 'CANCELLED'
	AND total_amount BETWEEN 2000000 AND 5000000
	AND (note LIKE '%gấp%' OR user_id IS NULL)
ORDER BY total_amount DESC
LIMIT 20 OFFSET 40;
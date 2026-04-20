CREATE DATABASE IF NOT EXISTS OrderSystem;
USE OrderSystem;

CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NULL,
    total_amount DECIMAL(15,2) NOT NULL,
    status VARCHAR(50) NOT NULL,
    note VARCHAR(255),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

INSERT INTO Orders (user_id, total_amount, status, note) VALUES
(1, 2500000, 'HOÀN THÀNH', 'giao gấp'),
(2, 4500000, 'HOÀN THÀNH', 'đơn bình thường'),
(NULL, 3000000, 'ĐANG XỬ LÝ', NULL),
(3, 6000000, 'HOÀN THÀNH', 'gấp'),
(4, 3500000, 'ĐÃ HỦY', 'gấp'),
(NULL, 4800000, 'HOÀN THÀNH', 'hệ thống'),
(5, 2100000, 'HOÀN THÀNH', 'giao gấp nhanh'),
(6, 1500000, 'HOÀN THÀNH', 'gấp'),
(NULL, 10000000, 'HOÀN THÀNH', NULL);

SELECT
    o.order_id,
    o.user_id,
    o.total_amount,
    o.status,
    o.note,
    o.created_at,
    CASE
        WHEN o.total_amount > 4000000 THEN 'Nguy hiểm'
        ELSE 'Bình thường'
    END AS Alert_Level
FROM Orders o
WHERE
    o.total_amount BETWEEN 2000000 AND 5000000
    AND o.status <> 'ĐÃ HỦY'
    AND (
        o.note LIKE '%gấp%'
        OR o.user_id IS NULL
    )
ORDER BY
    o.total_amount DESC
LIMIT 20 OFFSET 40;
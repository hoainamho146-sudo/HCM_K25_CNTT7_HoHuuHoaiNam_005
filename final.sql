CREATE DATABASE final_db;

USE final_db;

CREATE TABLE products (
	product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(50) NOT NULL,
    sku_code VARCHAR(50) NOT NULL UNIQUE,
    category VARCHAR(50) NOT NULL,
    manufacture_date DATETIME
);

CREATE TABLE employees (
	employee_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(255) NOT NULL,
    role VARCHAR(50) NOT NULL,
    phone_number VARCHAR(25) NOT NULL UNIQUE,
    performance_score DECIMAL(2,1) DEFAULT('5.0')
);


CREATE TABLE stock_orders (
	order_id INT PRIMARY KEY,
    product_id INT NOT NULL UNIQUE,
    FOREIGN KEY(product_id) REFERENCES products(product_id),
    
    employee_id INT NOT NULL UNIQUE,
    FOREIGN KEY(employee_id) REFERENCES employees(employee_id),
    
    order_time DATETIME NOT NULL,
    quantity INT, check (quantity > 0),
    status VARCHAR(50)
);

CREATE TABLE order_details (
	detail_id INT PRIMARY KEY,
    order_id INT NOT NULL UNIQUE,
	FOREIGN KEY (order_id) REFERENCES stock_orders(order_id),
    
    storage_zone VARCHAR(100) NOT NULL,
    condition_check VARCHAR(100) NOT NULL,
    handling_method TEXT,
    detail_date DATETIME DEFAULT(current_timestamp)
);

CREATE TABLE transaction_logs (
	log_id INT PRIMARY KEY AUTO_INCREMENT,
    detail_id INT NOT NULL UNIQUE,
    FOREIGN KEY (detail_id) REFERENCES order_details(detail_id),
    
    employee_id INT NOT NULL UNIQUE,
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    
    log_time DATETIME NOT NULL,
    note TEXT
);

-- Câu 1: INSERT DỮ LIỆU VÀO BẢNG

INSERT INTO products (product_name, sku_code, category, manufacture_date)
VALUES
('Laptop Dell XPS'    , 'DELL01', 'Điện tử' , '2023-12-03'),
('Bàn phím cơ'        , 'KEY02' , 'Phụ kiện', '1996-11-25'),
('Chuột Logitech'     , 'LOG03' , 'Phụ kiện', '2001-07-08'),
('Màn hình LG 27 inch', 'LG04'  , 'Điện tử' , '1998-01-19'),
('Tai nghe Sony'      , 'SONY05', 'Âm thanh', '2000-09-30');

INSERT INTO employees (full_name, role, phone_number, performance_score)
VALUES
('Nguyễn Văn Hải', 'Chủ kho', '0931112223', 4.8),
('Trần Thu Hà'   , 'Thủ kho', '0932223334', 5.0),
('Lê Quốc Tuấn'  , 'Tài xế' , '0933334445', 4.6),
('Phạm Minh Châu', 'Kiểm kê', '0934445556', 4.9),
('Hoàng Gia Bảo' , 'Thủ kho', '0935556667', 4.7);

INSERT INTO stock_orders (order_id, product_id, employee_id, order_time, quantity, status)
VALUES
(7001, 1, 1, '2024-05-20 08:00', 200, 'Pending'),
(7002, 2, 2, '2024-05-20 09:30', 250, 'Completed'),
(7003, 3, 3, '2024-05-20 10:15', 300, 'Pending'),
(7004, 4, 5, '2024-05-21 07:00', 350, 'Completed'),
(7005, 5, 4, '2024-05-21 08:45', 220, 'Cancelled');

INSERT INTO order_details (detail_id, order_id, storage_zone, condition_check, handling_method, detail_date)
VALUES
(8001, 7002, 'Khu A1', 'Bao bì nguyên vẹn', 'Nhập kho'          , '2024-05-20 10:00'),
(8002, 7004, 'Khu B2', 'Thùng móp nhẹ'    , 'Kiểm tra kỹ + Nhập', '2024-05-21 08:00'),
(8003, 7001, 'Khu C1', 'Đang tháo dỡ'     , 'Phân loại'         , '2024-05-20 09:00'),
(8004, 7003, 'Khu A2', 'Chờ xe nâng'      , 'Sắp xếp pallet'    , '2024-05-20'),
(8005, 7005, 'Khu D1', 'Sai mã hàng'      , 'Trả về NCC'        , '2024-05-21 09:00');

INSERT INTO transaction_logs (log_id, detail_id, employee_id, log_time, note)
VALUES
(1, 8003, 1, '2024-05-20 09:05', 'Bắt đầu dỡ hàng'),
(2, 8001, 2, '2024-05-20 10:05', 'Hoàn tất nhập kho'),
(3, 8004, 3, '2024-05-20 11:10', 'Đang vận chuyển nội bộ'),
(4, 8002, 5, '2024-05-21 08:10', 'Chờ phê duyệt ngoại lệ'),
(5, 8005, 4, '2024-05-21 09:05', 'Hủy do sai mã');

-- CÂU 2: UPDATE VÀ DELETE
SET SQL_SAFE_UPDATES = 0;
UPDATE stock_orders
SET quantity = quantity * 1.1
WHERE status = 'Completed';


DELETE FROM transaction_logs
WHERE log_time < '2024-05-20 00:00';


-- PHẦN 3: TRUY VẤN CƠ BẢN
-- CÂU 1:
SELECT full_name, role, performance_score FROM employees
WHERE performance_score > 4.7 
OR role = 'Thủ kho';

-- Câu 2:
SELECT product_name, sku_code FROM products
WHERE manufacture_date BETWEEN '1998-01-01' AND '2001-12-31'
AND sku_code LIKE '%L%';

-- Câu 3:
SELECT order_id, order_time, quantity FROM stock_orders
ORDER BY quantity DESC
LIMIT 2
OFFSET 2;

-- Phần 4:
-- Câu 1: 
SELECT p.product_name, e.full_name, e.role, s.quantity, s.order_time
FROM stock_orders s
JOIN products p
ON p.product_id = s.product_id
JOIN employees e
ON e.employee_id = s.employee_id;

-- Câu 2: 

-- Câu 3:
SELECT employee_id, full_name, performance_score FROM employees
WHERE performance_score = (SELECT MAX(performance_score) FROM employees);

-- PHẦN 5:
-- CÂU 1:




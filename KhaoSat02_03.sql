-- PHẦN 1:  Tạo CSDL và các bảng
CREATE DATABASE KhaoSat02_03;
USE KhaoSat02_03;

-- TẠO BẢNG 
CREATE TABLE FuelTypes (
fuel_type_id VARCHAR(5) PRIMARY KEY NOT NULL, -- MÃ LOẠI NHIÊN LIỆU 
fuel_name VARCHAR(100) NOT NULL,
supplier VARCHAR(100) NOT NULL,
current_stock DECIMAL(10,2) NOT NULL CHECK(current_stock > 0),
price_per_liter  DECIMAL(10,2) NOT NULL CHECK(price_per_liter > 0),
status VARCHAR(20) NOT NULL
);

CREATE TABLE Pumps(
pump_id VARCHAR(5) PRIMARY KEY NOT NULL,
pump_location VARCHAR(100) NOT NULL,
fuel_type_id VARCHAR(5) NOT NULL,
FOREIGN KEY (fuel_type_id) REFERENCES FuelTypes(fuel_type_id),
last_maintenance DATE,
pump_type VARCHAR(50) NOT NULL
);

CREATE TABLE Transactions(
transaction_id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
pump_id VARCHAR(5) NOT NULL,
FOREIGN KEY (pump_id) REFERENCES Pumps(pump_id),
customer_name VARCHAR(100) ,
transaction_date DATETIME NOT NULL,
liters_sold DECIMAL(10,2) NOT NULL CHECK(liters_sold > 0),
total_amount  DECIMAL(10,2) NOT NULL CHECK( total_amount > 0)
);

CREATE TABLE Staff(
staff_id VARCHAR(5)  PRIMARY KEY NOT NULL,
full_name VARCHAR(100) NOT NULL,
shift_typ VARCHAR(50) NOT NULL,
phone VARCHAR(15) NOT NULL,
base_salary DECIMAL(10,2) NOT NULL CHECK( base_salary  > 0)
);
ALTER TABLE FuelTypes
ALTER status SET DEFAULT 'Available';
ALTER TABLE Staff
ADD rating INT BETWEEN '1' AND '5';

-- PHẦN 2: Chèn dữ liệu và Thao tác 
INSERT INTO  FuelTypes VALUES 
('F01', 'Xăng A95', 'Petrolimex', 5000.00, 24000.00, 'Available'), 
('F02', 'Xăng E5', 'PV Oil', 3000.00, 22500.00, 'Available'), 
('F03', 'Dầu Diesel', 'Petrolimex', 2000.00, 21000.00, 'Available'), 
('F04', 'Xăng A97', 'SGS', 500.00, 28000.00, 'Out of stock'), 
('F05', 'Dầu Hỏa', 'PV Oil', 1000.00, 19000.00, 'Maintenance');

INSERT INTO Pumps VALUES
('P01', 'Khu A1', 'F01', '2025-01-10', 'Digital'), 
('P02', 'Khu A2', 'F02', '2025-01-12', 'Digital'), 
('P03', 'Khu B1', 'F03', '2025-02-15', 'High-Speed'), 
('P04', 'Khu B2', 'F01', '2025-03-01', 'Analog'), 
('P05', 'Khu C1', 'F02', '2025-03-10', 'Digital');

INSERT INTO Transactions VALUES
(1, 'P01', 'Nguyễn Văn An', '2025-11-10 08:30:00', 10.50, 252000.00),
(2, 'P03', 'Trần Thị Bình', '2025-11-12 14:00:00', 50.00, 1050000.00), 
(3, 'P05', 'Lê Minh Tâm', '2025-11-15 19:30:00', 5.00, 112500.00), 
(4, 'P01', 'Nguyễn Thu Hà', '2025-12-01 07:45:00', 20.00, 480000.00),
(5, 'P02', 'Phạm Bảo Nam', '2025-12-05 10:20:00', 15.00, 337500.00), 
(6, 'P03', 'Nguyễn Văn An', '2025-12-10 16:15:00', 40.00, 840000.00) ;

INSERT INTO Staff VALUES 
('S01', 'Nguyễn Hùng Dũng', 'Morning', '0912345678', 8000000.00), 
('S02', 'Trần Hoài Nam', 'Afternoon', '0987654321', 8500000.00), 
('S03', 'Lê Thu Thủy', 'Night', '0978123456', 9500000.00), 
('S04', 'Phạm Minh Tú', 'Morning', '0909876543', 8000000.00), 
('S05', 'Hoàng Bảo Long', 'Afternoon', '0911222333', 8500000.00);

-- cập nhật/xóa
UPDATE Staff
SET shift_typ = 'Night'
WHERE staff_id = 'S02';

SET SQL_SAFE_UPDATES = 0;

UPDATE FuelTypes
SET price_per_liter = price_per_liter * 0.98
WHERE supplier =  'Petrolimex';

DELETE FROM Transactions
WHERE liters_sold < 10;

UPDATE FuelTypes
SET status = 'Out of stock'
WHERE current_stock < 1000;

UPDATE Transactions
SET customer_name =  'Khách vãng lai'
WHERE MONTH(transaction_date) = 11 AND YEAR(transaction_date) = 2025 AND customer_name = NULL;

-- PHẦN 3: Truy vấn dữ liệu
-- 1
SELECT fuel_name
FROM FuelTypes
WHERE price_per_liter BETWEEN 20000 AND  25000;
-- 2
SELECT full_name, phone
FROM Staff
WHERE full_name LIKE '%Nguyễn%'; -- SAI
-- 3
SELECT fuel_name, supplier
FROM FuelTypes
ORDER BY current_stock DESC;
-- 4
SELECT full_name
FROM Staff
ORDER BY base_salary DESC
LIMIT 3; -- SAI
-- 5
SELECT *
FROM Transactions
WHERE MONTH(transaction_date) = 11 AND YEAR(transaction_date) = 2025;
-- 6
SELECT fuel_name
FROM FuelTypes 
WHERE fuel_name LIKE 'Xăng%' OR fuel_name LIKE  '%Diesel';
-- 7
SELECT *
FROM Transactions
WHERE liters_sold BETWEEN 15 AND 45;
-- 8
SELECT *
FROM Staff
ORDER BY full_name ASC;



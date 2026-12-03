CREATE DATABASE IF NOT EXISTS data_digger;
use data_digger;

CREATE TABLE IF NOT EXISTS customer(
   Customer_id INT AUTO_INCREMENT PRIMARY KEY,
   Name VARCHAR(30) NOT NULL,
   Email VARCHAR(50) NOT NULL,
   Address VARCHAR(30) NOT NULL
);

INSERT INTO customer (Name, Email, Address)
VALUES
('Jay patel', 'jay@gmail.com', 'Jamnagar'),
('Dhruv Shah', 'dhruv@gmail.com', 'Ahmedabad'),
('Anil Shah', 'anil@gmail.com', 'Vadodara'),
('Dev Thakkar', 'dev@gmail.com', 'Rajkot'),
('Shreya Soni ', 'shreya@gmail.com', 'Jamnagar'),
('Vikas Parekh', 'vikas@gmail.com', 'Mumbai'),
('khushi ', 'khushi@gmail.com', 'Jaipur'),
('krishna Sharma', 'krishna@gmail.com', 'Delhi'),
('Raj Dasai', 'raj@gmail.com', 'Jaipur'),
('Alice', 'alice@gmail.com', 'Anand');

UPDATE customer SET Address = 'vapi' WHERE Customer_id = 2;
SELECT * FROM customer;
SELECT * FROM customer WHERE Name = 'Alice';
DELETE FROM customer WHERE Customer_id=10;

CREATE TABLE IF NOT EXISTS orders(
   Order_id INT AUTO_INCREMENT PRIMARY KEY,
   Order_date DATE,  
   Customer_id INT,
   Total_amount DECIMAL(10,2),
   FOREIGN KEY (Customer_id) REFERENCES customer(Customer_id)
);

INSERT INTO orders(Order_id ,Order_date, Customer_id, Total_amount)
VALUES
(101,'2026-11-05', 1, 2500.00),
(102,'2026-11-08', 2, 1500.50),
(103,'2026-11-10', 3, 3200.00),
(104,'2026-11-12', 4, 4500.75),
(105,'2026-11-15', 5, 1200.00),
(106,'2026-11-18', 6, 5600.00),
(107,'2026-10-20', 7, 2750.25),
(108,'2026-11-22', 8, 1800.00),
(109,'2026-10-25', 9, 3900.50);

SELECT * FROM orders;
UPDATE orders SET Total_amount=4010.00 WHERE Order_id=103;
DELETE FROM orders WHERE Order_id=109;
SELECT * FROM orders WHERE Order_date BETWEEN '2026-11-01' AND '2026-11-30';
SELECT MAX(Total_amount) AS MaximumAmount FROM orders;
SELECT MIN(Total_amount) AS MinimumPrice  FROM orders;
SELECT AVG(Total_amount) AS AverageAmount FROM orders;

CREATE TABLE IF NOT EXISTS products (
   Product_id INT AUTO_INCREMENT PRIMARY KEY,
   Product_name VARCHAR(25) NOT NULL,
   Price DECIMAL(10,2) NOT NULL,
   Stock INT NOT NULL
);

INSERT INTO products(Product_name, Price, Stock) VALUES
('Laptop', 55000.00, 10),
('Iphone', 150000.00, 20),
('Keyboard', 1200.00, 35),
('Mouse', 600.00, 50),
('Monitor', 12000.00, 15),
('Headphones', 1800.00, 30),
('Printer', 8500.00, 8),
('Tablet', 18000.00, 0);

SELECT * FROM products ORDER BY Price DESC;
UPDATE products SET Price=800.00 WHERE Product_name = 'Mouse';
DELETE FROM products WHERE Stock=0;
SELECT * FROM products WHERE  Price BETWEEN 500 AND 2000;
SELECT Product_name, MAX(Price) AS MaximumPrice FROM productS GROUP BY Product_name ;
SELECT Product_name, min(Price) AS MinimumPrice  FROM productS GROUP BY Product_name ;

CREATE TABLE IF NOT EXISTS Fields(
   OrderDetailID INT AUTO_INCREMENT PRIMARY KEY,
   Order_id Int,
   Product_id INT,
   Quantity INT,
   SubTotal DECIMAL (10,2),
   FOREIGN key (Order_id) REFERENCES orders(Order_id) ON DELETE CASCADE,
   FOREIGN key(Product_id) REFERENCES productS(Product_id) ON DELETE CASCADE );   

INSERT INTO Fields(Order_id, Product_id, Quantity, SubTotal)
VALUES
(101, 1, 2, 500.00),
(102, 2, 1, 250.00),
(103, 3, 3, 900.00),
(104, 4, 2, 750.00),
(105, 5, 5, 1250.00),
(106, 6, 1, 600.00),
(107, 7, 4, 1600.00);

SELECT * FROM Fields;
SELECT SUM(SubTotal) AS Total_Revenue FROM Fields;
SELECT Product_id, MAX(Quantity) AS most_Order  FROM Fields  GROUP BY Product_id LIMIT 3;
SELECT Product_id, COUNT(Quantity) AS most_Order  FROM Fields  GROUP BY Product_id LIMIT 3;


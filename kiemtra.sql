CREATE DATABASE IF NOT EXISTS ShopManager;
USE ShopManager;

CREATE TABLE IF NOT EXISTS Categories(
	category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(255) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock INT NOT NULL,
    category_id INT,
    CONSTRAINT FOREIGN KEY(category_id) REFERENCES Categories(category_id)
);

INSERT INTO Categories(category_name) VALUES
	('Điện tử'),
    ('Thời trang');
    
INSERT INTO Products(product_name, price, stock, category_id) VALUES
	('iPhone 15', '25000000', '10', '1'),
    ('Samsung S23', '20000000', '5 ', '1'),
    ('Áo sơ mi nam', '500000', '50', '2'),
    ('Giày thể thao', '1200000', '20', '2');
    
UPDATE Products
SET price = 26000000
WHERE product_id = 1;

SET SQL_SAFE_UPDATES = 0;
UPDATE Products
SET stock = stock + 10
WHERE category_id = 1;

DELETE FROM Products
WHERE product_id = 4;

DELETE FROM Products
WHERE price < 1000000;

SELECT * FROM Products;

SELECT * FROM Products
WHERE stock > 15;
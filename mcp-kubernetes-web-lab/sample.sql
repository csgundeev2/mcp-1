CREATE TABLE IF NOT EXISTS product_stock (
    product_code VARCHAR(20) PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    stock INT NOT NULL DEFAULT 0 CHECK (stock >= 0),
    price DECIMAL(12,2) NOT NULL CHECK (price >= 0)
);

INSERT INTO product_stock 
    (product_code, product_name, stock, price)
VALUES 
    ('A100', 'printer', 10, 10000),
    ('B200', 'computer', 15, 20000) AS new
ON DUPLICATE KEY UPDATE
    product_name = new.product_name,
    stock = new.stock,
    price = new.price;

SELECT * FROM product_stock;
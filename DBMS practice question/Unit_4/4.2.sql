-- Name: Lal krishna Sahu
-- Roll Number: RU-25-10743
-- Unit Number: 4
-- Question Number: 4.2
-- Practical Title: Normalization Case Study: 1NF to BCNF

-- Original relation:
-- Order_Record(Order_ID, Order_Date, Customer_ID, Customer_Name, Customer_City,
--              Product_ID, Product_Name, Unit_Price, Quantity)
-- Assumed functional dependencies:
-- Order_ID -> Order_Date, Customer_ID
-- Customer_ID -> Customer_Name, Customer_City
-- Product_ID -> Product_Name, Unit_Price
-- (Order_ID, Product_ID) -> Quantity
-- Candidate key: (Order_ID, Product_ID)
--
-- Anomalies:
-- Insertion: a product cannot be stored until it appears in an order.
-- Deletion: deleting the last order of a product can remove product information.
-- Update: changing customer city in many rows can create inconsistent values.
--
-- 1NF: every field contains one atomic value.
-- 2NF: remove partial dependencies on Order_ID and Product_ID.
-- 3NF: remove transitive dependency Customer_ID -> Customer_Name, Customer_City.
-- BCNF: in each resulting relation, every determinant is a candidate key.

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    customer_city VARCHAR(80) NOT NULL
);
CREATE TABLE Product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0)
);
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    order_date DATE NOT NULL,
    customer_id INT NOT NULL REFERENCES Customer(customer_id)
);
CREATE TABLE Order_Item (
    order_id INT REFERENCES Orders(order_id),
    product_id INT REFERENCES Product(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    PRIMARY KEY (order_id, product_id)
);

INSERT INTO Customer VALUES (1,'Aman','Bhilai'),(2,'Neha','Durg');
INSERT INTO Product VALUES (10,'Keyboard',900),(11,'Mouse',500);
INSERT INTO Orders VALUES (100,'2026-12-01',1),(101,'2026-12-02',2);
INSERT INTO Order_Item VALUES (100,10,1),(100,11,2),(101,10,1);

SELECT o.order_id, o.order_date, c.customer_name, c.customer_city,
       p.product_name, p.unit_price, oi.quantity
FROM Orders o
JOIN Customer c USING (customer_id)
JOIN Order_Item oi USING (order_id)
JOIN Product p USING (product_id);

-- Decomposition is lossless because Order_Item references Orders and Product
-- through foreign keys; joining them reconstructs the order-line facts.
-- Dependencies are preserved in the separate Customer, Product, Orders and
-- Order_Item relations. Each determinant is a key in its relation, satisfying BCNF.
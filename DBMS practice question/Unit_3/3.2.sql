-- Name: Lal krishna Sahu
-- Roll Number: RU-25-10743
-- Unit Number: 3
-- Question Number: 3.2
-- Practical Title: Retail Analytics Using Joins, Subqueries & Aggregates

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(60)
);
CREATE TABLE Product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(60),
    price NUMERIC(10,2) CHECK (price >= 0)
);
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES Customer(customer_id),
    order_date DATE NOT NULL
);
CREATE TABLE Order_Item (
    order_id INT REFERENCES Orders(order_id),
    product_id INT REFERENCES Product(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    PRIMARY KEY (order_id, product_id)
);

INSERT INTO Customer VALUES
(1,'Aman','Bhilai'),(2,'Neha','Durg'),(3,'Ravi','Raipur'),(4,'Tara','Bhilai');
INSERT INTO Product VALUES
(10,'Keyboard','Accessories',900),(11,'Mouse','Accessories',500),
(12,'Monitor','Electronics',7000),(13,'Webcam','Electronics',1800);
INSERT INTO Orders VALUES
(100,1,'2026-11-02'),(101,1,'2026-12-05'),
(102,2,'2026-12-10'),(103,3,'2026-11-18');
INSERT INTO Order_Item VALUES
(100,10,1,900),(100,11,2,500),(101,12,1,7000),
(102,10,2,900),(103,13,1,1800);

-- Customer-wise order totals.
SELECT c.customer_name, COALESCE(SUM(oi.quantity*oi.unit_price),0) AS total_spent
FROM Customer c LEFT JOIN Orders o USING (customer_id)
LEFT JOIN Order_Item oi USING (order_id)
GROUP BY c.customer_id, c.customer_name ORDER BY total_spent DESC;

-- Products never ordered.
SELECT p.* FROM Product p
LEFT JOIN Order_Item oi USING (product_id)
WHERE oi.product_id IS NULL;

-- Highest-value order.
SELECT o.order_id, SUM(oi.quantity*oi.unit_price) AS order_total
FROM Orders o JOIN Order_Item oi USING (order_id)
GROUP BY o.order_id
ORDER BY order_total DESC LIMIT 1;

-- Monthly revenue.
SELECT DATE_TRUNC('month', o.order_date)::date AS month,
       SUM(oi.quantity*oi.unit_price) AS revenue
FROM Orders o JOIN Order_Item oi USING (order_id)
GROUP BY DATE_TRUNC('month', o.order_date)
ORDER BY month;

-- Category-wise sales.
SELECT p.category, SUM(oi.quantity*oi.unit_price) AS sales
FROM Product p JOIN Order_Item oi USING (product_id)
GROUP BY p.category ORDER BY sales DESC;

-- Customers spending above the average customer spend (correlated subquery).
WITH totals AS (
    SELECT c.customer_id, c.customer_name,
           COALESCE(SUM(oi.quantity*oi.unit_price),0) AS spent
    FROM Customer c LEFT JOIN Orders o USING (customer_id)
    LEFT JOIN Order_Item oi USING (order_id)
    GROUP BY c.customer_id, c.customer_name
)
SELECT * FROM totals t
WHERE spent > (SELECT AVG(spent) FROM totals);

-- Non-correlated subquery: products priced above the average product price.
SELECT * FROM Product
WHERE price > (SELECT AVG(price) FROM Product);
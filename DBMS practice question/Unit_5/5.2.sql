-- Name: Lal krishna Sahu
-- Roll Number: RU-25-10743
-- Unit Number: 5
-- Question Number: 5.2
-- Practical Title: Automated Audit Trail Using Triggers

CREATE TABLE Product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    stock INT NOT NULL CHECK (stock >= 0),
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0)
);

CREATE TABLE Product_Audit (
    audit_id BIGSERIAL PRIMARY KEY,
    product_id INT,
    operation_type VARCHAR(10) NOT NULL,
    old_stock INT,
    new_stock INT,
    old_price NUMERIC(10,2),
    new_price NUMERIC(10,2),
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    changed_by TEXT NOT NULL DEFAULT CURRENT_USER
);

INSERT INTO Product VALUES
(1,'Keyboard',20,900),(2,'Mouse',30,500);

CREATE OR REPLACE FUNCTION log_product_change()
RETURNS TRIGGER
LANGUAGE plpgsql AS $$
BEGIN
    IF TG_OP = 'UPDATE' THEN
        INSERT INTO Product_Audit
        (product_id, operation_type, old_stock, new_stock,
         old_price, new_price, changed_by)
        VALUES
        (OLD.product_id, 'UPDATE', OLD.stock, NEW.stock,
         OLD.price, NEW.price, CURRENT_USER);
        RETURN NEW;
    ELSIF TG_OP = 'DELETE' THEN
        INSERT INTO Product_Audit
        (product_id, operation_type, old_stock, new_stock,
         old_price, new_price, changed_by)
        VALUES
        (OLD.product_id, 'DELETE', OLD.stock, NULL,
         OLD.price, NULL, CURRENT_USER);
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;

CREATE TRIGGER product_audit_trigger
AFTER UPDATE OR DELETE ON Product
FOR EACH ROW EXECUTE FUNCTION log_product_change();

UPDATE Product SET stock = 25, price = 950 WHERE product_id = 1;
DELETE FROM Product WHERE product_id = 2;

SELECT * FROM Product_Audit ORDER BY audit_id;

-- Example role setup (run by a database administrator):
-- CREATE ROLE inventory_manager;
-- CREATE ROLE read_only_auditor;
-- GRANT SELECT, INSERT, UPDATE ON Product TO inventory_manager;
-- GRANT SELECT ON Product, Product_Audit TO read_only_auditor;
-- REVOKE INSERT, UPDATE, DELETE ON Product FROM read_only_auditor;
-- Least privilege: inventory manager maintains products; auditor can only read.
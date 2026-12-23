-- Name: Lal krishna Sahu
-- Roll Number: RU-25-10743
-- Unit Number: 5
-- Question Number: 5.1
-- Practical Title: PL/pgSQL Stored Procedure & Function Toolkit

CREATE TABLE Employee (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    department VARCHAR(80) NOT NULL,
    basic_pay NUMERIC(12,2) NOT NULL CHECK (basic_pay >= 0),
    allowances NUMERIC(12,2) NOT NULL DEFAULT 0 CHECK (allowances >= 0),
    deductions NUMERIC(12,2) NOT NULL DEFAULT 0 CHECK (deductions >= 0)
);

CREATE TABLE Salary_Transaction (
    transaction_id BIGSERIAL PRIMARY KEY,
    employee_id INT NOT NULL REFERENCES Employee(employee_id),
    salary_month DATE NOT NULL,
    net_salary NUMERIC(12,2) NOT NULL,
    processed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (employee_id, salary_month)
);

INSERT INTO Employee VALUES
(1,'Aman','CSE',30000,5000,2000),
(2,'Neha','CSE',35000,4000,2500),
(3,'Ravi','ECE',28000,3000,1500);

CREATE OR REPLACE FUNCTION calculate_net_salary(
    p_basic NUMERIC, p_allowances NUMERIC, p_deductions NUMERIC
) RETURNS NUMERIC
LANGUAGE plpgsql AS $$
BEGIN
    IF p_basic < 0 OR p_allowances < 0 OR p_deductions < 0 THEN
        RAISE EXCEPTION 'Salary components cannot be negative';
    END IF;
    RETURN p_basic + p_allowances - p_deductions;
END;
$$;

CREATE OR REPLACE PROCEDURE process_department_payroll(
    p_department VARCHAR, p_salary_month DATE
)
LANGUAGE plpgsql AS $$
DECLARE
    emp RECORD;
    v_net NUMERIC(12,2);
BEGIN
    IF p_salary_month IS NULL THEN
        RAISE EXCEPTION 'Salary month is required';
    END IF;

    FOR emp IN
        SELECT * FROM Employee WHERE department = p_department
    LOOP
        v_net := calculate_net_salary(emp.basic_pay, emp.allowances, emp.deductions);
        INSERT INTO Salary_Transaction(employee_id, salary_month, net_salary)
        VALUES (emp.employee_id, date_trunc('month', p_salary_month)::date, v_net)
        ON CONFLICT (employee_id, salary_month)
        DO UPDATE SET net_salary = EXCLUDED.net_salary,
                      processed_at = CURRENT_TIMESTAMP;
    END LOOP;
EXCEPTION
    WHEN OTHERS THEN
        RAISE NOTICE 'Payroll processing failed: %', SQLERRM;
        RAISE;
END;
$$;

SELECT calculate_net_salary(30000, 5000, 2000) AS net_salary;
CALL process_department_payroll('CSE', '2026-12-01');
SELECT * FROM Salary_Transaction ORDER BY employee_id;

-- Invalid-input test (run separately; expected to raise an exception):
-- SELECT calculate_net_salary(-100, 500, 0);
-- Parameter passing: function accepts basic pay, allowances and deductions;
-- procedure accepts department and salary month.
-- Loop iterates over employees; IF validates the month; exception block reports errors.
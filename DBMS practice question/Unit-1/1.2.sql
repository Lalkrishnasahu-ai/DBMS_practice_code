-- Name: Lal krishna Sahu
-- Roll Number: RU-25-10743
-- Unit Number: 1
-- Question Number: 1.2
-- Practical Title: Relational Database Design for a Clinic
-- Clinic schema, data dictionary and sample database instance.

CREATE TABLE Patient (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    phone VARCHAR(15) UNIQUE
);

CREATE TABLE Doctor (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(80) NOT NULL
);

CREATE TABLE Appointment (
    appointment_id INT PRIMARY KEY,
    patient_id INT NOT NULL REFERENCES Patient(patient_id),
    doctor_id INT NOT NULL REFERENCES Doctor(doctor_id),
    appointment_date TIMESTAMP NOT NULL,
    status VARCHAR(20) DEFAULT 'Scheduled'
        CHECK (status IN ('Scheduled', 'Completed', 'Cancelled'))
);

CREATE TABLE Prescription (
    prescription_id INT PRIMARY KEY,
    appointment_id INT NOT NULL REFERENCES Appointment(appointment_id),
    medicine_name VARCHAR(100) NOT NULL,
    dosage VARCHAR(50) NOT NULL
);

CREATE TABLE Billing (
    bill_id INT PRIMARY KEY,
    appointment_id INT NOT NULL UNIQUE REFERENCES Appointment(appointment_id),
    amount NUMERIC(10,2) NOT NULL CHECK (amount >= 0),
    payment_status VARCHAR(20) DEFAULT 'Pending'
        CHECK (payment_status IN ('Pending', 'Paid'))
);

INSERT INTO Patient VALUES
(1, 'Riya Sharma', '2004-05-12', '9000000001'),
(2, 'Kabir Verma', '2003-08-21', '9000000002');

INSERT INTO Doctor VALUES
(10, 'Dr. Mehta', 'General Medicine'),
(11, 'Dr. Rao', 'Dermatology');

INSERT INTO Appointment VALUES
(100, 1, 10, '2026-12-22 10:00:00', 'Scheduled'),
(101, 2, 11, '2026-12-22 11:00:00', 'Completed');

INSERT INTO Prescription VALUES
(500, 101, 'Example medicine', 'As prescribed by doctor');

INSERT INTO Billing VALUES
(700, 100, 500.00, 'Pending'),
(701, 101, 750.00, 'Paid');

SELECT a.appointment_id, p.patient_name, d.doctor_name,
       a.appointment_date, a.status
FROM Appointment a
JOIN Patient p ON p.patient_id = a.patient_id
JOIN Doctor d ON d.doctor_id = a.doctor_id;

SELECT * FROM Prescription;
SELECT * FROM Billing;

-- Data dictionary:
-- Patient: patient_id (INT, PK), patient_name (VARCHAR), date_of_birth (DATE),
--          phone (VARCHAR, UNIQUE).
-- Doctor: doctor_id (INT, PK), doctor_name (VARCHAR), specialization (VARCHAR).
-- Appointment: appointment_id (INT, PK), patient_id (INT, FK), doctor_id (INT, FK),
--              appointment_date (TIMESTAMP), status (VARCHAR).
-- Prescription: prescription_id (INT, PK), appointment_id (INT, FK),
--               medicine_name (VARCHAR), dosage (VARCHAR).
-- Billing: bill_id (INT, PK), appointment_id (INT, FK/UNIQUE), amount (NUMERIC),
--          payment_status (VARCHAR).

-- Schema means the database structure (tables, columns, constraints).
-- Instance means the actual records stored at a particular time (INSERT rows above).
-- A DBMS reduces redundancy through shared tables, improves consistency using
-- constraints, supports concurrent access with transaction control, and provides recovery.
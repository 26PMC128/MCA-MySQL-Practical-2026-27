--Database reation
CREATE DATABASE citycare_db;
USE citycare_db;

CREATE TABLE department (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    floor_number INT NOT NULL
);

CREATE TABLE doctor (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    medical_reg_no VARCHAR(50) NOT NULL UNIQUE,
    full_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    department_id INT NOT NULL,

    FOREIGN KEY (department_id)
    REFERENCES department(department_id)
);

CREATE TABLE patient (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    blood_group VARCHAR(3) NOT NULL,

    CHECK (blood_group IN
    ('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'))
);

CREATE TABLE appointment (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    doctor_id INT NOT NULL,
    patient_id INT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Scheduled',

    FOREIGN KEY (doctor_id)
    REFERENCES doctor(doctor_id),

    FOREIGN KEY (patient_id)
    REFERENCES patient(patient_id),

    CHECK (status IN ('Scheduled', 'Completed', 'Cancelled'))
);

-- Display all tables
SHOW TABLES;

-- Display department structure
DESCRIBE department;

-- Display doctor structure
DESCRIBE doctor;

-- Display patient structure
DESCRIBE patient;

-- Display appointment structure
DESCRIBE appointment;

INSERT INTO department (department_name, floor_number)
VALUES
('Cardiology', 2),
('Pediatrics', 3);

INSERT INTO doctor
(medical_reg_no, full_name, specialization, email, department_id)
VALUES
('MED101', 'Dr. John Mathew', 'Cardiologist',
 'john@citycare.com', 1),

('MED102', 'Dr. Anjali Thomas', 'Pediatrician',
 'anjali@citycare.com', 2);

 INSERT INTO patient
(full_name, date_of_birth, phone_number, blood_group)
VALUES
('Arun Joseph', '2002-05-15', '9876543210', 'A+'),

('Meera George', '2001-08-20', '9876543211', 'O+');

INSERT INTO appointment
(appointment_date, appointment_time, doctor_id, patient_id, status)
VALUES
('2026-12-10', '10:00:00', 1, 1, 'Scheduled'),

('2026-12-11', '11:30:00', 2, 2, 'Completed');

SELECT * FROM department;

SELECT * FROM doctor;

SELECT * FROM patient;

SELECT * FROM appointment;SELECT
    a.appointment_id,
    p.full_name AS patient_name,
    d.full_name AS doctor_name,
    a.appointment_date,
    a.appointment_time,
    a.status
FROM appointment a
JOIN patient p ON a.patient_id = p.patient_id
JOIN doctor d ON a.doctor_id = d.doctor_id;


-- Create Database
CREATE DATABASE hospital_db;

USE hospital_db;

-- Create province_names table
CREATE TABLE province_names (
    province_id CHAR(2) PRIMARY KEY,
    province_name VARCHAR(30) NOT NULL
);

-- Create patients table
CREATE TABLE patients (
    patient_id INTEGER PRIMARY KEY,
    first_name VARCHAR(30) NOT NULL,
    last_name VARCHAR(30) NOT NULL,
    gender CHAR(1),
    birth_date DATE,
    city VARCHAR(30),
    province_id CHAR(2),
    allergies VARCHAR(80),
    height DECIMAL(3,0),
    weight DECIMAL(4,0),
    
    CONSTRAINT fk_patients_province
        FOREIGN KEY (province_id)
        REFERENCES province_names(province_id)
);

-- Create doctors table
CREATE TABLE doctors (
    doctor_id INTEGER PRIMARY KEY,
    first_name VARCHAR(30) NOT NULL,
    last_name VARCHAR(30) NOT NULL,
    specialty VARCHAR(25)
);

-- Create admissions table
CREATE TABLE admissions (
    patient_id INT,
    admission_date DATE,
    discharge_date DATE,
    diagnosis VARCHAR(50),
    attending_doctor_id INT,
    
    CONSTRAINT fk_admissions_patient
        FOREIGN KEY (patient_id)
        REFERENCES patients(patient_id),
        
    CONSTRAINT fk_admissions_doctor
        FOREIGN KEY (attending_doctor_id)
        REFERENCES doctors(doctor_id)
);

-- Add NOT NULL constraints

ALTER TABLE admissions
MODIFY admission_date DATE NOT NULL;

-- Add CHECK constraint

ALTER TABLE patients
ADD CONSTRAINT chk_gender
CHECK (gender IN ('M','F'));


-- Insert data into province_names
INSERT INTO province_names (province_id, province_name) VALUES
('MH', 'Maharashtra'),
('DL', 'Delhi'),
('GJ', 'Gujarat'),
('RJ', 'Rajasthan'),
('UP', 'Uttar Pradesh');

-- Insert data into patients
INSERT INTO patients 
(patient_id, first_name, last_name, gender, birth_date, city, province_id, allergies, height, weight)
VALUES
(1, 'Amit', 'Sharma', 'M', '1990-05-12', 'Mumbai', 'MH', 'Penicillin', 170, 70),
(2, 'Neha', 'Verma', 'F', '1995-08-20', 'Pune', 'MH', 'None', 160, 55),
(3, 'Rahul', 'Mehta', 'M', '1988-03-15', 'Ahmedabad', 'GJ', 'Dust', 175, 78),
(4, 'Priya', 'Singh', 'F', '1992-11-10', 'Delhi', 'DL', 'Peanuts', 158, 52),
(5, 'Rohan', 'Gupta', 'M', '1985-07-25', 'Jaipur', 'RJ', 'None', 180, 85),
(6, 'Anjali', 'Kumar', 'F', '1998-01-30', 'Lucknow', 'UP', 'Milk', 162, 58),
(7, 'Suresh', 'Patel', 'M', '1979-09-18', 'Surat', 'GJ', 'None', 172, 75),
(8, 'Kavita', 'Joshi', 'F', '1993-12-05', 'Nagpur', 'MH', 'Pollen', 165, 60);

-- Insert data into doctors
INSERT INTO doctors 
(doctor_id, first_name, last_name, specialty)
VALUES
(101, 'Arun', 'Malhotra', 'Cardiology'),
(102, 'Sneha', 'Kapoor', 'Neurology'),
(103, 'Vikas', 'Reddy', 'Orthopedics'),
(104, 'Meena', 'Iyer', 'Dermatology'),
(105, 'Rajesh', 'Nair', 'General Medicine');

-- Insert data into admissions
INSERT INTO admissions
(patient_id, admission_date, discharge_date, diagnosis, attending_doctor_id)
VALUES
(1, '2024-01-10', '2024-01-15', 'Heart Pain', 101),
(1, '2024-06-05', '2024-06-08', 'High BP', 101),
(2, '2024-02-12', '2024-02-14', 'Fever', 105),
(3, '2024-03-01', '2024-03-10', 'Fracture', 103),
(3, '2024-07-15', '2024-07-20', 'Back Pain', 103),
(4, '2024-04-18', '2024-04-22', 'Migraine', 102),
(5, '2024-05-10', '2024-05-18', 'Skin Allergy', 104),
(6, '2024-06-01', '2024-06-05', 'Viral Infection', 105),
(7, '2024-07-02', '2024-07-06', 'Chest Infection', 101),
(8, '2024-08-10', '2024-08-12', 'Food Poisoning', 105);

-- Patients with their province
SELECT p.first_name, p.city, pr.province_name
FROM patients p
JOIN province_names pr ON p.province_id = pr.province_id;

-- Admission details with doctor & patient
SELECT p.first_name AS patient, d.first_name AS doctor, a.diagnosis
FROM admissions a
JOIN patients p ON a.patient_id = p.patient_id
JOIN doctors d ON a.attending_doctor_id = d.doctor_id;
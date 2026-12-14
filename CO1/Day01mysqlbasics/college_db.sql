-- Course: MySQL Practical
-- Session: Day 01 - MySQL Basics
-- Topic: College Database Setup
-- Purpose: Create college_db and its three tables
-- Author: Edwin Biju
-- Date: 03-12-2026

CREATE DATABASE IF NOT EXISTS college_db;
USE college_db;

-- 1. Create the department table.
CREATE TABLE IF NOT EXISTS department (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(50) NOT NULL UNIQUE,
    building VARCHAR(50) DEFAULT 'Main Block'
);

-- 2. Create the student table and link it to department.
CREATE TABLE IF NOT EXISTS student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(60) NOT NULL,
    email VARCHAR(70) NOT NULL UNIQUE,
    age INT CHECK (age >= 18),
    admission_date DATE NOT NULL,
    status VARCHAR(10) DEFAULT 'Active',
    department_id INT NOT NULL,
    FOREIGN KEY (department_id) REFERENCES department(department_id)
);

-- 3. Create the course table.
CREATE TABLE IF NOT EXISTS course (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(60) NOT NULL,
    course_code VARCHAR(20) NOT NULL UNIQUE,
    duration_months INT NOT NULL CHECK (duration_months > 0),
    course_fee DECIMAL(10, 2) NOT NULL CHECK (course_fee >= 0),
    status VARCHAR(20) DEFAULT 'Active'
);

-- Verify that all three tables are present.
SHOW TABLES;
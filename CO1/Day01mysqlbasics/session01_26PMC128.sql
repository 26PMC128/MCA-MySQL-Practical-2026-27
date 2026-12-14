-- Course: MySQL Practical
-- Session: Day 01 - MySQL Basics
-- Topic: Library Database Assignment
-- Purpose: Create the book and member tables
-- Author: Edwin Biju
-- Date: 03-12-2026

CREATE DATABASE IF NOT EXISTS library_db;
USE library_db;

-- Create the book table.
CREATE TABLE book (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(70) NOT NULL,
    isbn VARCHAR(20) UNIQUE,
    price DECIMAL(8, 2) NOT NULL CHECK (price > 0),
    publication_year INT NOT NULL CHECK (publication_year >= 1900)
);

-- Create the member table. The default membership type is Regular.
CREATE TABLE member (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    member_name VARCHAR(60) NOT NULL,
    email VARCHAR(70) UNIQUE,
    membership_type VARCHAR(20) DEFAULT 'Regular',
    age INT NOT NULL CHECK (age >= 18)
);

-- List the tables and check their columns.
SHOW TABLES;
DESCRIBE book;
DESCRIBE member;
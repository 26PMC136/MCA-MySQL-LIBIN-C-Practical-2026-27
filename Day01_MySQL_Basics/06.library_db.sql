/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : Course table Creation
Purpose      : Create library_db
Author       : LIBIN C
Date         : 02-12-2026
--------------------------------------------------
*/
-- Select database
USE library_db;

DROP TABLE IF EXISTS book;

CREATE TABLE book (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    isbn VARCHAR(20) UNIQUE,
    price DECIMAL(10,2) CHECK (price > 0),
    publication_year INT CHECK (publication_year >= 1900)
);

USE library_db;

DROP TABLE IF EXISTS member;

CREATE TABLE member (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    member_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    membership_type VARCHAR(30) DEFAULT 'Regular',
    age INT CHECK (age >= 18)
);

DESCRIBE book;

SHOW TABLES;
DESCRIBE member;

SELECT * FROM book;

SELECT * FROM member;
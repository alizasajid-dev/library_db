CREATE DATABASE library_db

CREATE TABLE books(
book_id SERIAL PRIMARY KEY,
title VARCHAR,
author VARCHAR,
year_published INT,
isAvailable boolean, 
price NUMERIC(8,2),
publication VARCHAR(255)
)

INSERT INTO books (title, author, year_published, isAvailable, price, publication) VALUES
('The Great Book', 'John Smith', 1998, TRUE, 450.00, 'XYZ'),
('1984', 'George Orwell', 1949, FALSE, 350.00, 'Secker'),
('Modern Coding', 'Alice Doe', 2012, TRUE, 999.00, 'XYZ'),
('Postgres for Beginners', 'Michael Ross', 2021, TRUE, 599.00, 'TechPub'),
('AI Revolution', 'S. Johnson', 2023, TRUE, 1200.00, 'FutureBooks'),
('Data Structures', 'J. Khan', 2005, FALSE, 300.00, 'LearnIt'),
('UX Design', 'R. Miller', 2019, TRUE, 780.00, 'XYZ'),
('The Lost World', 'A. Doyle', 2000, TRUE, 250.00, 'ClassicPub'),
('Deep Learning', 'I. Goodfellow', 2016, TRUE, 1500.00, 'MLPress'),
('Clean Code', 'Robert Martin', 2008, FALSE, 580.00, 'Prentice Hall'),
('Python Crash Course', 'Eric Matthes', 2020, TRUE, 550.00, 'NoStarch'),
('Secrets of Java', 'N. Rauf', 2003, TRUE, 430.00, 'CodeHouse'),
('Web Dev Basics', 'K. Ali', 2022, FALSE, 520.00, 'XYZ'),
('Cybersecurity 101', 'B. Alan', 2017, TRUE, 800.00, 'SecurePub'),
('Big Data Guide', 'N. Watson', 2015, FALSE, 1100.00, 'XYZ');

SELECT * FROM BOOKS
WHERE year_published > 2000

SELECT * FROM books
WHERE price < 599.00
ORDER BY price DESC;

SELECT * FROM books
ORDER BY price DESC
LIMIT 3;

SELECT * FROM books
ORDER BY year_published DESC
OFFSET 2 LIMIT 2;

SELECT * FROM books
WHERE publication = 'XYZ'
ORDER BY title ASC;


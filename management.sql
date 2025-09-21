CREATE DATABASE Librarydb;
USE LibraryDB;

CREATE TABLE Members (
members_id INT PRIMARY KEY AUTO_INCREMENT ,
first_name VARCHAR(100) NOT NULL ,
last_name VARCHAR(100) NOT NULL ,
email VARCHAR(100)  NOT NULL, 
phone VARCHAR(25) UNIQUE 
); 

-- make our second table 
CREATE TABLE Books (
book_id INT PRIMARY KEY AUTO_INCREMENT ,
title VARCHAR(100) NOT NULL ,
published_year VARCHAR(100)  ,
category VARCHAR(100) ,
isbn VARCHAR(20) UNIQUE NOT NULL 
); 

-- make our third table 
CREATE TABLE Authors(
author_id INT PRIMARY KEY AUTO_INCREMENT ,
first_name VARCHAR(100) NOT NULL ,
last_name VARCHAR(100) NOT NULL ,
natonality VARCHAR(100) 
);  

-- make our fourth table 
CREATE TABLE BorrowRecords(
borrow_id INT PRIMARY KEY AUTO_INCREMENT,
members_id INT,
book_id INT, 
borrow_date DATE NOT NULL,
return_date DATE,
FOREIGN KEY(book_id) REFERENCES Books(book_id),
FOREIGN KEY(members_id) REFERENCES Members(members_id)
); 

-- make our fifth  table 
CREATE TABLE BookDetails (
    book_id INT PRIMARY KEY,
    page_count INT,
    language VARCHAR(50),
    publisher VARCHAR(100),
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);

-- insert values or adding values to our members table 
INSERT INTO Members (first_name, last_name, email, phone)
VALUES 
('Alice', 'Johnson', 'alice.johnson@example.com', '0712345678'),
('Bob', 'Smith', 'bob.smith@example.com', '0723456789'),
('Carol', 'Williams', 'carol.williams@example.com', '0734567890'),
('David', 'Brown', 'david.brown@example.com', '0745678901'),
('Eva', 'Davis', 'eva.davis@example.com', '0756789012');

-- insert values or adding values to our Books table 
INSERT INTO Books (title, published_year, category, isbn)
VALUES
('Introduction to Databases', 2018, 'Education', '9780133970777'),
('Advanced SQL Techniques', 2020, 'Education', '9780135163702'),
('The Great Gatsby', 1925, 'Fiction', '9780743273565'),
('To Kill a Mockingbird', 1960, 'Fiction', '9780061120084'),
('Python Programming Basics', 2021, 'Technology', '9781492051367');

-- insert values to our  authors table 
INSERT INTO Authors (first_name, last_name, natonality)
VALUES
('John', 'Doe', 'American'),
('Jane', 'Smith', 'British'),
('F. Scott', 'Fitzgerald', 'American'),
('Harper', 'Lee', 'American'),
('Mark', 'Anderson', 'Canadian'); 

-- insert values to BorrowRecords 
-- Insert sample borrow records
INSERT INTO BorrowRecords (members_id, book_id, borrow_date, return_date)
VALUES
(1, 1, '2025-09-01', '2025-09-15'),   -- Alice borrowed Introduction to Databases
(2, 3, '2025-09-02', NULL),           -- Bob borrowed The Great Gatsby (not yet returned)
(3, 2, '2025-09-03', '2025-09-10'),   -- Carol borrowed Advanced SQL Techniques
(4, 4, '2025-09-04', NULL),           -- David borrowed To Kill a Mockingbird (not yet returned)
(5, 5, '2025-09-05', '2025-09-20');   -- Eva borrowed Python Programming Basics 

-- Insert values into BookDetails table
INSERT INTO BookDetails (book_id, page_count, language, publisher)
VALUES
  (1, 350, 'English', 'Pearson'),
  (2, 420, 'English', 'O\'Reilly Media'),
  (3, 180, 'English', 'Scribner'),
  (4, 281, 'English', 'J.B. Lippincott & Co.'),
  (5, 500, 'English', 'O\'Reilly Media'); 
  
/* The Library Management System database is designed to manage members, books, authors, and borrowing activities efficiently. It uses well-structured tables with primary keys, foreign keys, and constraints like NOT NULL and UNIQUE to ensure data integrity. Relationships are modeled as one-to-one (Books ↔ BookDetails), one-to-many (Members ↔ BorrowRecords, Books ↔ BorrowRecords), and potentially many-to-many (Books ↔ Authors). This structure avoids redundancy, maintains consistency, and reflects real-world library operations.*/

-- commands to see if the code is working correctly 
-- 1. Show all members
SELECT members_id, first_name, last_name, email, phone FROM Members;

-- 2. Show all authors
SELECT author_id, first_name, last_name, natonality FROM Authors;

-- 3. Show all books
SELECT book_id, title, published_year, category, isbn FROM Books;

-- 4. Show all borrow records
SELECT borrow_id, members_id, book_id, borrow_date, return_date FROM BorrowRecords;

-- 5. Show all book details
SELECT book_id, page_count, language, publisher FROM BookDetails;

-- 6. List all books with their authors
SELECT Books.title, Authors.first_name, Authors.last_name
FROM Books
JOIN Authors ON Books.book_id = Authors.author_id; -- (adjust if many-to-many later)

-- 7. List all borrow records with member names and book titles
SELECT BorrowRecords.borrow_id, Members.first_name, Members.last_name, Books.title, BorrowRecords.borrow_date, BorrowRecords.return_date
FROM BorrowRecords
JOIN Members ON BorrowRecords.members_id = Members.members_id
JOIN Books ON BorrowRecords.book_id = Books.book_id;

-- 8. Show all members who borrowed a book but haven't returned it
SELECT Members.first_name, Members.last_name, Books.title
FROM BorrowRecords
JOIN Members ON BorrowRecords.members_id = Members.members_id
JOIN Books ON BorrowRecords.book_id = Books.book_id
WHERE BorrowRecords.return_date IS NULL;

-- 9. Count how many books each member has borrowed
SELECT Members.first_name, Members.last_name, COUNT(BorrowRecords.book_id) AS total_borrowed
FROM Members
LEFT JOIN BorrowRecords ON Members.members_id = BorrowRecords.members_id
GROUP BY Members.first_name, Members.last_name;

-- 10. Show all books with their detailed info
SELECT Books.title, BookDetails.page_count, BookDetails.language, BookDetails.publisher
FROM Books
JOIN BookDetails ON Books.book_id = BookDetails.book_id;

-- 11. List all books published after 2015
SELECT title, published_year FROM Books WHERE published_year > 2015;

-- 12. Show all borrow records for a specific member (e.g., member with ID = 1)
SELECT BorrowRecords.borrow_id, Books.title, BorrowRecords.borrow_date, BorrowRecords.return_date
FROM BorrowRecords
JOIN Books ON BorrowRecords.book_id = Books.book_id
WHERE BorrowRecords.members_id = 1;

-- 13. Find the most borrowed book
SELECT Books.title, COUNT(BorrowRecords.borrow_id) AS times_borrowed
FROM Books
JOIN BorrowRecords ON Books.book_id = BorrowRecords.book_id
GROUP BY Books.title
ORDER BY times_borrowed DESC
LIMIT 1;

-- 14. Show members and the number of books they have returned
SELECT Members.first_name, Members.last_name, COUNT(BorrowRecords.book_id) AS returned_books
FROM Members
JOIN BorrowRecords ON Members.members_id = BorrowRecords.members_id
WHERE BorrowRecords.return_date IS NOT NULL
GROUP BY Members.first_name, Members.last_name;

-- 15. Show all books that have not been borrowed yet
SELECT Books.title
FROM Books
LEFT JOIN BorrowRecords ON Books.book_id = BorrowRecords.book_id
WHERE BorrowRecords.book_id IS NULL;


-- ===============================
-- Library Management System (LMS)
-- Tasks mirrored from your previous question
-- ===============================

-- 1) Create Database
CREATE DATABASE db_library_Anamul;
USE db_library_Anamul;

-- 2) Create Tables (DDL)
CREATE TABLE tbl_member (
    memberID INT PRIMARY KEY,
    mb_name VARCHAR(50),
    mb_dob DATE,
    mb_mobile VARCHAR(15),
    mb_category VARCHAR(20) -- e.g., silver/gold/platinum
);

CREATE TABLE tbl_book (
    bookID INT PRIMARY KEY,
    bk_title VARCHAR(100),
    bk_genre VARCHAR(30),
    bk_shelf VARCHAR(10)
);

CREATE TABLE tbl_loan (
    loanID INT PRIMARY KEY,
    loan_date DATE,
    due_date DATE,
    loan_note VARCHAR(100),
    memberID INT,
    bookID INT,
    CONSTRAINT fk_loan_member FOREIGN KEY (memberID) REFERENCES tbl_member(memberID),
    CONSTRAINT fk_loan_book FOREIGN KEY (bookID) REFERENCES tbl_book(bookID)
);

-- 3) Add new attribute (like ev_type earlier) -> book format
ALTER TABLE tbl_book
ADD bk_format ENUM('print', 'ebook', 'audiobook');

-- 4) Insert tuples (5 each where applicable) maintaining referential integrity
INSERT INTO tbl_member VALUES
(1, 'Rahim',  '1995-03-12', '01611111111', 'silver'),
(2, 'Karim',  '1992-07-25', '01612222222', 'gold'),
(3, 'Hasan',  '1998-01-10', '01613333333', 'silver'),
(4, 'Rafiq',  '1990-05-15', '01614444444', 'gold'),
(5, 'Imran',  '1993-08-30', '01611117227', 'silver'); -- will be upgraded

INSERT INTO tbl_book (bookID, bk_title, bk_genre, bk_shelf, bk_format) VALUES
(1001, 'Database System Concepts', 'Education', 'A1', 'print'),
(1002, 'Clean Code',               'Education', 'A2', 'print'),
(1003, 'The Alchemist',            'Fiction',   'B3', 'ebook'),
(1004, '1984',                     'Fiction',   'B1', 'print'),
(1005, 'Atomic Habits',            'SelfHelp',  'C2', 'audiobook');

INSERT INTO tbl_loan VALUES
(501, '2024-01-01', '2024-01-15', 'First loan', 1, 1001),
(502, '2024-01-05', '2024-01-20', 'Clean Code checkout', 2, 1002),
(503, '2024-02-10', '2024-02-25', 'Story reading', 3, 1003),
(504, '2024-02-15', '2024-03-01', 'Dystopian novel', 4, 1004),
(505, '2024-03-01', '2024-03-16', 'Habits guide', 5, 1005);

-- 5) Update (e.g., upgrade a member category like before)
UPDATE tbl_member
SET mb_category = 'gold'
WHERE mb_category = 'silver' AND mb_mobile = '01611117227';

-- 6) Delete old loans (before 2020-01-01), mirrors earlier delete
DELETE FROM tbl_loan
WHERE loan_date < '2020-01-01';

-- 7) Create a view (summary like earlier)
CREATE VIEW vw_total_member_by_category AS
SELECT mb_category, COUNT(*) AS total_members
FROM tbl_member
GROUP BY mb_category;

-- ========== Show Outputs for verification ==========
SELECT 'DATABASES LIST' AS info;
SHOW DATABASES;

SELECT 'TABLES IN db_library_Anamul' AS info;
SHOW TABLES;

SELECT 'DATA IN tbl_member' AS info;
SELECT * FROM tbl_member;

SELECT 'DATA IN tbl_book' AS info;
SELECT * FROM tbl_book;

SELECT 'DATA IN tbl_loan' AS info;
SELECT * FROM tbl_loan;

SELECT 'VIEW: total members by category' AS info;
SELECT * FROM vw_total_member_by_category;

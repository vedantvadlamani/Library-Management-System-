CREATE DATABASE LibraryDB;
USE LibraryDB;
CREATE TABLE Books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100),
    author VARCHAR(100),
    publisher VARCHAR(100),
    year INT,
    quantity INT
);
CREATE TABLE Members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(15),
    address VARCHAR(150)
);
CREATE TABLE IssuedBooks (
    issue_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT,
    member_id INT,
    issue_date DATE,
    return_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
);
INSERT INTO Books (title, author, publisher, year, quantity)
VALUES
('DBMS', 'Korth', 'McGraw Hill', 2015, 10),
('Operating Systems', 'Galvin', 'Wiley', 2018, 5),
('Computer Networks', 'Tanenbaum', 'Pearson', 2017, 7),
('Data Structures', 'Mark Allen', 'Oxford', 2016, 8);
INSERT INTO Members (name, email, phone, address)
VALUES
('Rahul Sharma', 'rahul@gmail.com', '9876543210', 'Delhi'),
('Amit Verma', 'amit@gmail.com', '9876501234', 'Mumbai'),
('Priya Singh', 'priya@gmail.com', '9123456780', 'Pune');
INSERT INTO IssuedBooks (book_id, member_id, issue_date, return_date, status)
VALUES
(1, 1, '2025-02-01', '2025-02-10', 'Returned'),
(2, 2, '2025-02-05', NULL, 'Issued'),
(3, 3, '2025-02-06', NULL, 'Issued');
SELECT * FROM Books;
SELECT Members.name, Books.title, IssuedBooks.issue_date, IssuedBooks.status
FROM IssuedBooks
JOIN Members ON IssuedBooks.member_id = Members.member_id
JOIN Books ON IssuedBooks.book_id = Books.book_id;
SELECT Books.title, Members.name, IssuedBooks.issue_date
FROM IssuedBooks
JOIN Books ON IssuedBooks.book_id = Books.book_id
JOIN Members ON IssuedBooks.member_id = Members.member_id
WHERE IssuedBooks.status = 'Issued';
SELECT COUNT(*) AS Total_Books FROM Books;
SELECT Members.name, Members.email
FROM IssuedBooks
JOIN Members ON IssuedBooks.member_id = Members.member_id
JOIN Books ON IssuedBooks.book_id = Books.book_id
WHERE Books.title = 'DBMS';






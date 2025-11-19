Create Database LibraryDS
USe LibraryDS

-- 1. Members Table
CREATE TABLE Members (
    MemberID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    Address TEXT
);

INSERT INTO Members (MemberID, Name, Email, Phone, Address) VALUES
(1, 'Akash Gawande', 'akash@email.com', '2109876543', 'Buldhana, Maharashtra'),
(2, 'Kunal Patil', 'kunal@email.com', '1239456789', 'Pune, Maharashtra'),
(3, 'Ketan Mali', 'ketan@email.com', '4339776655', 'Nagpur, Maharashtra');

-- 2. Books Table
CREATE TABLE Books (
    BookID INT PRIMARY KEY,
    Title VARCHAR(200),
    Author VARCHAR(100),
    Publisher VARCHAR(100),
    YearPublished INT,
    ISBN VARCHAR(20)
);

INSERT INTO Books (BookID, Title, Author, Publisher, YearPublished, ISBN) VALUES
(101, 'Clean Code', 'Robert C. Martin', 'Prentice Hall', 2008, '9780132350884'),
(102, 'Java: The Complete Reference', 'Herbert Schildt', 'McGraw-Hill', 2018, '9781260440232'),
(103, 'SQL Fundamentals', 'John J. Patrick', 'Pearson', 2015, '9780133970777');

-- 3. Categories Table
CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(100)
);
INSERT INTO Categories (CategoryID, CategoryName) VALUES
(1, 'Programming'),
(2, 'Databases'),
(3, 'Software Design');

-- 4. BookCategory Table (Many-to-One relationship)
CREATE TABLE BookCategory (
    BookID INT,
    CategoryID INT,
    PRIMARY KEY (BookID, CategoryID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID),
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);
INSERT INTO BookCategory (BookID, CategoryID) VALUES
(101, 3),
(102, 1),
(103, 2);

-- 5. IssuedBooks Table
CREATE TABLE IssuedBooks (
    IssueID INT PRIMARY KEY,
    MemberID INT,
    BookID INT,
    IssueDate DATE,
    DueDate DATE,
    ReturnDate DATE,
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID)
);
INSERT INTO IssuedBooks (IssueID, MemberID, BookID, IssueDate, DueDate, ReturnDate) VALUES
(1001, 1, 101, '2025-11-01', '2025-11-15', '2025-11-10'),
(1002, 2, 102, '2025-11-05', '2025-11-20', NULL),
(1003, 3, 103, '2025-11-07', '2025-11-21', NULL);



SELECT MemberID, COUNT(*) AS TotalBooksIssued
FROM IssuedBooks
GROUP BY MemberID;

SELECT B.Title, COUNT(*) AS TimesIssued
FROM IssuedBooks I
JOIN Books B ON I.BookID = B.BookID
GROUP BY B.Title;

SELECT IssueDate, COUNT(*) AS BooksIssued
FROM IssuedBooks
GROUP BY IssueDate
ORDER BY IssueDate;

SELECT C.CategoryName, COUNT(*) AS TotalBooks
FROM BookCategory BC
JOIN Categories C ON BC.CategoryID = C.CategoryID
GROUP BY C.CategoryName;

SELECT MemberID, COUNT(*) AS TotalIssued
FROM IssuedBooks
GROUP BY MemberID;

SELECT MemberID,
       SUM(DATEDIFF(DueDate, IssueDate)) AS TotalLoanDays
FROM IssuedBooks
GROUP BY MemberID;





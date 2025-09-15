----->DATA ANALYSIS PROJECT(LIBRARY MANAGEMENT SYSTEM);

--books table
CREATE TABLE books (
book_id int,
title varchar(100),
genre varchar(50),
author varchar(100)
);

--members table
CREATE TABLE members (
member_id int,
name varchar(50),
join_date date
);


--borrowing table
CREATE TABLE borrowings (
borrow_id int,
book_id int,
member_id int,
borrow_date date,
due_date date,
return_date date
);


--inserting values for books
INSERT INTO books VALUES
(1, 'The Great Gatsby', 'Fiction', 'F. Scott Fitzgerald'),
(2, 'To Kill A Mockingbird', 'Fiction', 'Harper Lee'),
(3, 'A Brief History of Time', 'Science', 'Stephen Hawking'),
(4, 'The Art of War', 'Philosophy', 'Sun Tzu'),
(5, 'Harry Porter and the Sorcerer''s Stone', 'Fantasy', 'J.K. Rowling'),
(6, 'Pride and Prejudice', 'Classic Romance', 'Jane Austen'),
(7, '1984', 'Fiction', 'George Orwell'),
(8, 'The Lord of The Rings', 'Fantasy', 'J.R.R. Tolkien'),
(9, 'Murder on the Orient Express', 'Thriller', 'Agatha Christie'),
(10, 'The Shining', 'Thriller', 'Stephen King'),
(11, 'A Song of Ice and Fire', 'Fantasy', 'George R.R. Martin'),
(12, 'Ulysses', 'Literary Fiction', 'James Joyce'),
(13, 'The Red and the Black', 'Political', 'Stendhal'),
(14, 'Animal Farm', 'Political', 'George Orwell'),
(15, 'Moby-Dick', 'Philosophy', 'Herman Melville'),
(16, 'The Adventures of Huckleberry Finn', 'Adventure', 'Mark Twain'),
(17, 'Crime and Punishment', 'Crime', 'Fyodor Dostoevsky'),
(18, 'The Story of Art', 'Art', 'Ernest H. Gombrich'),
(19, 'Lives of the Artists', 'Art', 'Giorgio Vasari'),
(20, 'Dracula', 'Horror', 'Bram Stroker');
SELECT * FROM books


--inserting members values
INSERT INTO members VALUES 
(1, 'Arum Nasomkpali', '2024-09-10'),
(2, 'Chenille Sakwal', '2024-09-15'),
(3, 'Jude Law', '2024-09-05'),
(4, 'Diane Prince', '2024-10-20'),
(5, 'Harry David', '2024-10-01'),
(6, 'Titus Isaac', '2025-01-10'),
(7, 'Marvelous Mako', '2025-03-05'),
(8, 'Patricia Titus', '2025-02-10'),
(9, 'Josiah Bok', '2025-04-01'),
(10, 'Dr Njemonwu Tasie', '2025-05-01');
SELECT * FROM members


--inserting borrowings values
INSERT INTO borrowings VALUES
(1, 1, 1, '2024-11-01', '2024-11-16', '2024-11-11'), ---Arum borrowed
(2, 2, 1, '2024-12-01', '2024-12-16', '2024-12-22'), ---Arum overdue
(3, 3, 2, '2024-12-10', '2024-12-27', NULL), ---Chenille still has it 
(4, 1, 3, '2025-01-01', '2025-01-16', '2025-01-13'), ---Jude borrowed
(5, 4, 4, '2025-01-05', '2025-01-22', '2025-01-26'), ---Diane overdue
(6, 5, 2, '2025-01-01', '2025-01-16', '2025-01-11'), ---Chenille borrowed
(7, 4, 3, '2025-02-01', '2025-02-16', NULL), ---Jude still has it
(8, 6, 5, '2025-02-01', '2025-02-16', NULL), ---still has it
(9, 7, 8, '2025-03-05', '2025-03-15', '2025-03-14'), ---returned
(10, 20, 6, '2025-03-01', '2025-03-20', '2025-03-25'), ---overdue
(11, 11, 9, '2025-04-05', '2025-04-25', '2025-04-28'), ---overdue
(12, 13, 8, '2025-04-01', '2025-04-20', null), ---still has it
(13, 4, 10, '2025-05-01', '2025-05-20', '2025-05-19'), ---returned
(14, 19, 4, '2025-05-01', '2025-05-21', '2025-05-19'), ---returned
(15, 14, 5, '2025-06-05', '2025-06-24', null), ---still has it
(16, 15, 10, '2025-06-05', '2025-06-23', '2025-06-27'), ---overdue
(17, 16, 9, '2025-07-04', '2025-07-15', '2025-07-11'), ---returned
(18, 17, 6, '2025-07-05', '2025-07-16', '2025-07-14'), ---returned
(19, 10, 10, '2025-08-01', '2025-08-20', '2025-08-25'), ---overdue
(20, 8, 4, '2025-08-01', '2025-08-15', '2025-08-12'), ---returned
(21, 11, 6, '2025-08-01', '2025-08-27', '2025-08-26'), ---returned
(22, 15, 5, '2025-09-01', '2025-09-25', '2025-09-24'), ---returned
(23, 11, 8, '2025-09-01', '2025-09-25', null); ---overdue
SELECT * FROM borrowings


----->Questions
--1. Which books are most frequently borrowed?
	SELECT b.title, count(*) AS Borrow_count
	FROM borrowings br
	JOIN books b
	ON br.book_id = b.book_id
	GROUP BY b.title
	ORDER BY Borrow_count desc;


--2. What's the average borrowing duration by genre?
SELECT b.genre, AVG(DATEDIFF(day, br.borrow_date, br.return_date)) AS Avg_duration  
FROM borrowings br
JOIN books b 
ON br.book_id = b.book_id
WHERE br.return_date IS NOT NULL 
GROUP BY b.genre;



--3. Which members are most active?
SELECT m.name, COUNT(*) AS Total_borrowed
FROM borrowings br
JOIN members m
ON br.member_id = m.member_id 
GROUP BY m.name 
ORDER BY Total_borrowed desc;


--4. Identify overdue books and their borrowers
SELECT m.name AS Borrowers, b.title as Overdue_books, br.due_date, br.return_date
FROM borrowings br
JOIN members m
ON br.member_id = m.member_id
JOIN books b
ON br.book_id = b.book_id
WHERE br.return_date > br.due_date;



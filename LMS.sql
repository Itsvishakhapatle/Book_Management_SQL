create database books_management;
use books_management;

create table books(
book_id int primary key auto_increment,
title varchar(100) not null,
author varchar(100) not null,
category varchar(50),
total_copies int not null,
available_copies int not null
);

create table members(
member_id int primary key auto_increment,
name varchar(100) not null,
email varchar(100) unique not null,
join_date date,
status ENUM("active", "inactive")
);

create table book_issue(
issue_id int primary key auto_increment,
book_id int,
member_id int,
issue_date date,
due_date date,
return_date date null,
FOREIGN KEY (book_id) REFERENCES books(book_id)
        ON DELETE CASCADE,
    FOREIGN KEY (member_id) REFERENCES members(member_id)
        ON DELETE CASCADE
);

INSERT INTO books (title, author, category, total_copies, available_copies)
VALUES
('The Alchemist', 'Paulo Coelho', 'Fiction', 10, 10),
('Atomic Habits', 'James Clear', 'Self-help', 8, 8),
('Rich Dad Poor Dad', 'Robert Kiyosaki', 'Finance', 6, 6),
('Harry Potter', 'J.K. Rowling', 'Fantasy', 12, 12),
('The Power of SQL', 'John Smith', 'Education', 5, 5);

INSERT INTO members (name, email, join_date, status)
VALUES
('Rahul Sharma', 'rahul@gmail.com', '2024-01-10', 'active'),
('Sneha Patil', 'sneha@gmail.com', '2024-02-15', 'active'),
('Amit Verma', 'amit@gmail.com', '2024-03-01', 'inactive'),
('Priya Singh', 'priya@gmail.com', '2024-03-20', 'active');

INSERT INTO books (title, author, category, total_copies, available_copies)
VALUES ('Deep Work', 'Cal Newport', 'Productivity', 7, 7);

select*from books;

update books
set available_copies = available_copies - 1
where book_id = 1;

DELETE FROM members
WHERE member_id = 3;

select * from book_issue;

INSERT INTO book_issue (book_id, member_id, issue_date, due_date)
VALUES (1, 1, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 7 DAY));

UPDATE books
SET available_copies = available_copies - 1
WHERE book_id = 1 AND available_copies > 0;

UPDATE book_issue
SET return_date = CURDATE()
WHERE issue_id = 1;

UPDATE books
SET available_copies = available_copies + 1
WHERE book_id = 1;

select sum(available_copies) as total_books from books;

SELECT m.name, b.title, bi.issue_date, bi.due_date
FROM book_issue bi
JOIN members m ON bi.member_id = m.member_id
JOIN books b ON bi.book_id = b.book_id
WHERE bi.return_date IS NULL;

SELECT m.name, b.title, bi.due_date
FROM book_issue bi
JOIN members m ON bi.member_id = m.member_id
JOIN books b ON bi.book_id = b.book_id
WHERE bi.return_date IS NULL
AND bi.due_date < CURDATE();

SELECT b.title, COUNT(bi.book_id) AS total_borrowed
FROM book_issue bi
JOIN books b ON bi.book_id = b.book_id
GROUP BY b.title
ORDER BY total_borrowed DESC
LIMIT 5;

SELECT m.name, COUNT(*) AS delayed_books
FROM book_issue bi
JOIN members m ON bi.member_id = m.member_id
WHERE bi.return_date > bi.due_date
GROUP BY m.name;

DELIMITER //

CREATE TRIGGER check_available_copies
BEFORE INSERT ON book_issue
FOR EACH ROW
BEGIN
    DECLARE copies INT;

    SELECT available_copies INTO copies
    FROM books
    WHERE book_id = NEW.book_id;

    IF copies <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Book not available';
    END IF;
END //

DELIMITER ;
















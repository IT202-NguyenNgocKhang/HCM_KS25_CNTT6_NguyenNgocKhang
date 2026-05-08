CREATE DATABASE BookStoreDB;
USE BookStoreDB;

CREATE TABLE Category (
	category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL,
	`description` VARCHAR(255)
);

CREATE TABLE Book (
	book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    `status` INT DEFAULT 1,
    publish_date DATE,
    price DECIMAL(18,2) CHECK(price >= 0) DEFAULT 0,
    category_id INT,
    CONSTRAINT fk_category_id FOREIGN KEY (category_id) REFERENCES Category(category_id)
);

CREATE TABLE BookOrder (
	order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    book_id INT,
    order_date DATE DEFAULT (CURRENT_DATE),
    delivery_date DATE,
    CONSTRAINT fk_book_id FOREIGN KEY (book_id) REFERENCES Book(book_id) ON DELETE CASCADE
);

ALTER TABLE Book
ADD COLUMN author_name VARCHAR(100) NOT NULL;

ALTER TABLE BookOrder
MODIFY customer_name VARCHAR(200);

ALTER TABLE BookOrder
ADD CONSTRAINT delivery_date CHECK(DATE(delivery_date ) >= DATE(order_date));

INSERT INTO Category(category_name, `description`) VALUES 
('IT & Tech', 'Sách lập trình'),
('Business', 'Sách kinh doanh'),
('Novel', 'Tiểu thuyết');

INSERT INTO Book(title, `status`, publish_date, price, category_id, author_name) VALUES
('Clean Code', 1, '2020-05-10', 500000, 1, 'Robert C. Martin'),
('Đắc Nhân Tâm', 0, '2018-08-20', 150000, 2, 'Dale Carnegie'),
('JavaScript Nâng cao', 1, '2023-01-15', 350000, 1, 'Kyle Simpson'),
('Nhà Giả Kim', 0, '2015-11-25', 120000, 3, 'Paulo Coelho');

INSERT INTO BookOrder VALUES
(101, 'Nguyen Hai Nam', 1, '2025-01-10', '2025-01-15'),
(102, 'Tran Bao Ngoc', 3, '2025-02-05', '2025-02-10'),
(103, 'Le Hoang Yen', 4, '2025-03-12',  NULL);

SET SQL_SAFE_UPDATES = 0;
UPDATE Book
SET price = price + 50000 
WHERE category_id = 1;

UPDATE BookOrder
SET delivery_date = '2025-12-31'
WHERE delivery_date IS NULL;

DELETE FROM BookOrder WHERE DATE(order_date) < '2025-02-01';

SELECT  b.title, b.author_name,
	CASE 
		WHEN `status` = 1  THEN  'Còn hàng'
        WHEN `status` = 0  THEN  'Hết hàng'
	END AS status_name
FROM Book b;

SELECT UPPER(title) AS title_upper, TIMESTAMPDIFF(YEAR, publish_date, CURDATE()) AS years_since_publish
FROM book; 

SELECT  b.title, b.price, c.category_name
FROM Book b
INNER JOIN Category c ON b.category_id = b.category_id;

SELECT *
FROM Book
ORDER BY price DESC
LIMIT 2;

SELECT c.category_name, COUNT(b.book_id) AS count_book
FROM Book b
INNER JOIN Category c ON b.category_id = c.category_id
GROUP BY c.category_name
HAVING COUNT(b.book_id) >= 2;

SELECT *
FROM Book b
WHERE b.price > (SELECT AVG(Book.price) FROM Book);

SELECT *
FROM Book b
WHERE b.book_id IN (SELECT COUNT(bo.book_id) FROM BookOrder bo);

SELECT * 
FROM Book b
WHERE b.price = (SELECT MAX(price) FROM Book WHERE category_id = b.category_id);
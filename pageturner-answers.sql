-- =====================================================================
--  Friday Workshop — "PageTurner" Online Bookstore
--  Run this whole file ONCE in MySQL Workbench to build the database.
--  (Open the file, then click the lightning bolt to run everything.)
--
--  You do NOT need to understand every line here. Your job in the
--  workshop is to QUERY this database, not to build it.
-- =====================================================================

DROP DATABASE IF EXISTS bookstore;
CREATE DATABASE bookstore;
USE bookstore;
-- ---------------------------------------------------------------------
--  Tables
-- ---------------------------------------------------------------------

CREATE TABLE genres (
    genre_id   INT AUTO_INCREMENT PRIMARY KEY,
    name       VARCHAR(50) NOT NULL
);

CREATE TABLE authors (
    author_id  INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name  VARCHAR(50) NOT NULL,
    country    VARCHAR(50)
);

CREATE TABLE books (
    book_id          INT AUTO_INCREMENT PRIMARY KEY,
    title            VARCHAR(150) NOT NULL,
    author_id        INT,
    genre_id         INT,
    price            DECIMAL(6,2) NOT NULL,
    publication_year INT,
    stock_quantity   INT NOT NULL DEFAULT 0,
    FOREIGN KEY (author_id) REFERENCES authors(author_id),
    FOREIGN KEY (genre_id)  REFERENCES genres(genre_id)
);

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name  VARCHAR(50) NOT NULL,
    last_name   VARCHAR(50) NOT NULL,
    email       VARCHAR(100) NOT NULL,
    city        VARCHAR(50),
    country     VARCHAR(50),
    signup_date DATE
);

CREATE TABLE orders (
    order_id    INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date  DATE NOT NULL,
    status      VARCHAR(20) NOT NULL,      -- Completed, Shipped, Pending, Cancelled
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id      INT,
    book_id       INT,
    quantity      INT NOT NULL,
    unit_price    DECIMAL(6,2) NOT NULL,   -- price at the time of the order
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (book_id)  REFERENCES books(book_id)
);

CREATE TABLE reviews (
    review_id   INT AUTO_INCREMENT PRIMARY KEY,
    book_id     INT,
    customer_id INT,
    rating      TINYINT NOT NULL,          -- 1 to 5
    review_date DATE,
    comment     VARCHAR(255),
    FOREIGN KEY (book_id)     REFERENCES books(book_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- ---------------------------------------------------------------------
--  Seed data
-- ---------------------------------------------------------------------

INSERT INTO genres (name) VALUES
    ('Fiction'),          -- 1
    ('Science Fiction'),  -- 2
    ('Mystery'),          -- 3
    ('Non-Fiction'),      -- 4
    ('Fantasy'),          -- 5
    ('Romance');          -- 6

INSERT INTO authors (first_name, last_name, country) VALUES
    ('George',  'Orwell',   'UK'),       -- 1
    ('Isaac',   'Asimov',   'USA'),      -- 2
    ('Agatha',  'Christie', 'UK'),       -- 3
    ('Joanne',  'Rowling',  'UK'),       -- 4
    ('Yuval',   'Harari',   'Israel'),   -- 5
    ('Stephen', 'King',     'USA'),      -- 6
    ('Jane',    'Austen',   'UK'),       -- 7
    ('Haruki',  'Murakami', 'Japan'),    -- 8
    ('Emily',   'Bronte',   'UK');       -- 9  (intentionally has NO books)

INSERT INTO books (title, author_id, genre_id, price, publication_year, stock_quantity) VALUES
    ('1984',                                   1, 2, 12.99, 1949, 50),  -- 1
    ('Animal Farm',                            1, 1,  9.99, 1945, 30),  -- 2
    ('Foundation',                             2, 2, 14.50, 1951, 20),  -- 3
    ('I, Robot',                               2, 2, 13.00, 1950, 15),  -- 4
    ('Murder on the Orient Express',           3, 3, 11.99, 1934, 40),  -- 5
    ('And Then There Were None',               3, 3, 10.99, 1939, 25),  -- 6
    ('Harry Potter and the Sorcerer''s Stone', 4, 5, 19.99, 1997, 100), -- 7
    ('Harry Potter and the Chamber of Secrets',4, 5, 18.99, 1998, 80),  -- 8
    ('Sapiens',                                5, 4, 24.99, 2011, 60),  -- 9
    ('Homo Deus',                              5, 4, 22.99, 2015, 35),  -- 10
    ('The Shining',                            6, 1, 15.99, 1977, 45),  -- 11
    ('It',                                     6, 1, 18.99, 1986, 30),  -- 12
    ('Pride and Prejudice',                    7, 6,  8.99, 1813, 55),  -- 13
    ('Emma',                                   7, 6,  8.50, 1815, 20),  -- 14
    ('Norwegian Wood',                         8, 1, 16.50, 1987, 25),  -- 15
    ('Kafka on the Shore',                     8, 1, 17.50, 2002, 18),  -- 16
    ('The Stand',                              6, 2, 21.00, 1978, 12),  -- 17 (never ordered)
    ('Persuasion',                             7, 6,  9.50, 1817,  0),  -- 18 (out of stock)
    ('Second Foundation',                      2, 2, 14.99, 1953, 22),  -- 19 (never ordered)
    ('Killing Commendatore',                   8, 1, 19.50, 2017, 16);  -- 20 (never ordered)

INSERT INTO customers (first_name, last_name, email, city, country, signup_date) VALUES
    ('Alice', 'Smith',    'alice@example.com',  'New York',   'USA',       '2022-01-15'),  -- 1
    ('Bob',   'Johnson',  'bob@example.com',    'London',     'UK',        '2022-03-22'),  -- 2
    ('Carol', 'Williams', 'carol@example.com',  'Toronto',    'Canada',    '2022-05-10'),  -- 3
    ('David', 'Brown',    'david@example.com',  'Sydney',     'Australia', '2023-02-01'),  -- 4
    ('Emma',  'Davis',    'emma@example.com',   'New York',   'USA',       '2023-04-18'),  -- 5
    ('Frank', 'Miller',   'frank@example.com',  'London',     'UK',        '2023-06-30'),  -- 6
    ('Grace', 'Wilson',   'grace@example.com',  'Chicago',    'USA',       '2023-08-12'),  -- 7
    ('Henry', 'Moore',    'henry@example.com',  'Manchester', 'UK',        '2024-01-05'),  -- 8
    ('Ivy',   'Taylor',   'ivy@example.com',    'Toronto',    'Canada',    '2024-02-20'),  -- 9
    ('Jack',  'Anderson', 'jack@example.com',   'Melbourne',  'Australia', '2024-03-15'),  -- 10
    ('Karen', 'Thomas',   'karen@example.com',  'New York',   'USA',       '2024-05-01'),  -- 11 (no orders)
    ('Leo',   'Martin',   'leo@example.com',    'Boston',     'USA',       '2024-06-10');  -- 12 (no orders)

INSERT INTO orders (customer_id, order_date, status) VALUES
    ( 1, '2023-01-10', 'Completed'),  -- 1
    ( 1, '2023-03-15', 'Completed'),  -- 2
    ( 2, '2023-02-20', 'Completed'),  -- 3
    ( 3, '2023-05-01', 'Shipped'),    -- 4
    ( 4, '2023-07-22', 'Completed'),  -- 5
    ( 5, '2023-09-10', 'Completed'),  -- 6
    ( 2, '2024-01-05', 'Cancelled'),  -- 7
    ( 6, '2024-02-14', 'Completed'),  -- 8
    ( 7, '2024-03-30', 'Shipped'),    -- 9
    ( 1, '2024-04-12', 'Completed'),  -- 10
    ( 8, '2024-05-20', 'Pending'),    -- 11
    ( 3, '2024-06-01', 'Completed'),  -- 12
    ( 9, '2024-07-15', 'Completed'),  -- 13
    (10, '2024-08-08', 'Shipped'),    -- 14
    ( 5, '2024-09-19', 'Completed');  -- 15

INSERT INTO order_items (order_id, book_id, quantity, unit_price) VALUES
    ( 1,  1, 2, 12.99),
    ( 1,  9, 1, 24.99),
    ( 2,  7, 1, 19.99),
    ( 2,  8, 1, 18.99),
    ( 3,  5, 1, 11.99),
    ( 3,  6, 1, 10.99),
    ( 3,  1, 1, 12.99),
    ( 4,  9, 3, 24.99),
    ( 5, 11, 1, 15.99),
    ( 5, 12, 1, 18.99),
    ( 6, 13, 3,  8.99),
    ( 7,  3, 1, 14.50),   -- belongs to a Cancelled order
    ( 8,  7, 2, 19.99),
    ( 8,  9, 1, 24.99),
    ( 9,  1, 1, 12.99),
    ( 9, 15, 1, 16.50),
    (10, 10, 1, 22.99),
    (11,  4, 1, 13.00),
    (12,  7, 1, 19.99),
    (12, 16, 1, 17.50),
    (13,  9, 1, 24.99),
    (13,  1, 1, 12.99),
    (14, 13, 1,  8.99),
    (15, 12, 1, 18.99),
    (15, 11, 1, 15.99);

INSERT INTO reviews (book_id, customer_id, rating, review_date, comment) VALUES
    ( 1,  1, 5, '2023-01-20', 'A timeless classic'),
    ( 1,  2, 4, '2023-03-01', 'Chilling and still relevant'),
    ( 1,  7, 4, '2024-04-02', 'Loved every page'),
    ( 9,  1, 5, '2023-02-01', 'Eye-opening read'),
    ( 9,  3, 4, '2023-05-15', 'Very informative'),
    ( 9,  6, 3, '2024-02-20', 'A bit long in places'),
    ( 9,  7, 4, '2024-05-01', 'Worth the hype'),
    ( 7,  1, 5, '2023-04-01', 'Pure magic'),
    ( 7,  6, 5, '2024-02-25', 'My kids adore it'),
    ( 7,  3, 4, '2024-06-10', 'Great fun'),
    ( 5,  2, 4, '2023-02-28', 'Clever and twisty'),
    (11,  4, 3, '2023-08-01', 'Scary but a slow start'),
    (12,  4, 4, '2023-08-02', 'Genuinely terrifying'),
    (13,  5, 5, '2023-09-20', 'Beautifully written'),
    (13, 10, 4, '2024-08-20', 'A romance classic'),
    (15,  7, 4, '2024-04-05', 'Melancholic and lovely'),
    (10,  1, 2, '2024-04-15', 'Not as good as Sapiens'),
    ( 3,  2, 3, '2024-01-10', 'Dated but enjoyable'),
    (16,  3, 5, '2024-06-12', 'A surreal masterpiece');

-- =====================================================================
--  Quick sanity check (optional) — run these to confirm the data loaded:
   SELECT COUNT(*) FROM books;        -- expect 20
--      SELECT COUNT(*) FROM orders;       -- expect 15
--      SELECT COUNT(*) FROM order_items;  -- expect 25
--      SELECT COUNT(*) FROM reviews;      -- expect 19
-- =====================================================================
USE bookstore;

-- Q1
SELECT title, price
FROM books
ORDER BY price DESC;

-- Q2
SELECT title, publication_year
FROM books
WHERE publication_year > 2000;

-- Q3
SELECT *
FROM customers
WHERE country = 'USA';

-- Q4
SELECT DISTINCT country
FROM customers;

-- Q5
SELECT title, price
FROM books
ORDER BY price ASC
LIMIT 5;

-- Q6
SELECT title
FROM books
WHERE title LIKE '%Foundation%';

-- Q7
SELECT *
FROM books
WHERE stock_quantity = 0;

-- Q8
SELECT COUNT(*) AS total_books
FROM books;

-- Q9
SELECT ROUND(AVG(price), 2) AS average_price
FROM books;

-- Q10
SELECT
MAX(price) AS highest_price,
MIN(price) AS lowest_price
FROM books;

-- Q11
SELECT genre_id, COUNT(*) AS book_count
FROM books
GROUP BY genre_id;

-- Q12
SELECT genre_id, SUM(stock_quantity) AS total_stock
FROM books
GROUP BY genre_id;

-- Q13
SELECT genre_id, COUNT(*) AS book_count
FROM books
GROUP BY genre_id
HAVING COUNT(*) > 3;

-- Q14
SELECT status, COUNT(*) AS order_count
FROM orders
GROUP BY status;

-- Q15
SELECT
books.title,
CONCAT(authors.first_name, ' ', authors.last_name) AS author_name
FROM books
JOIN authors
ON books.author_id = authors.author_id;

-- Q16
SELECT
books.title,
genres.name AS genre_name
FROM books
JOIN genres
ON books.genre_id = genres.genre_id;

-- Q17
SELECT
orders.order_id,
orders.order_date,
CONCAT(customers.first_name, ' ', customers.last_name) AS customer_name
FROM orders
JOIN customers
ON orders.customer_id = customers.customer_id;

-- Q18
SELECT
books.title,
order_items.quantity,
order_items.unit_price
FROM order_items
JOIN books
ON order_items.book_id = books.book_id;

-- Q19
SELECT
CONCAT(authors.first_name, ' ', authors.last_name) AS author_name,
COUNT(books.book_id) AS book_count
FROM authors
LEFT JOIN books
ON authors.author_id = books.author_id
GROUP BY authors.author_id, authors.first_name, authors.last_name;

-- Q20
SELECT
CONCAT(customers.first_name, ' ', customers.last_name) AS customer_name,
COUNT(orders.order_id) AS order_count
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id
GROUP BY customers.customer_id, customers.first_name, customers.last_name;

-- Q21
SELECT
books.title,
ROUND(AVG(reviews.rating), 1) AS average_rating
FROM books
JOIN reviews
ON books.book_id = reviews.book_id
GROUP BY books.book_id, books.title;

-- Q22
SELECT title, price
FROM books
WHERE price > (
SELECT AVG(price)
FROM books
);

-- Q23
SELECT title
FROM books
WHERE book_id NOT IN (
SELECT book_id
FROM order_items
);

-- Q24
SELECT
CONCAT(first_name, ' ', last_name) AS customer_name
FROM customers
WHERE customer_id NOT IN (
SELECT customer_id
FROM orders
);

-- Q25
SELECT
books.title,
COUNT(reviews.review_id) AS review_count
FROM books
JOIN reviews
ON books.book_id = reviews.book_id
GROUP BY books.book_id, books.title
ORDER BY review_count DESC
LIMIT 1;

-- Q26
SELECT
books.title,
SUM(order_items.quantity) AS total_copies_sold
FROM books
JOIN order_items
ON books.book_id = order_items.book_id
GROUP BY books.book_id, books.title
ORDER BY total_copies_sold DESC
LIMIT 1;

-- Q27
SELECT
genres.name AS genre_name,
SUM(order_items.quantity * order_items.unit_price) AS total_revenue
FROM genres
JOIN books
ON genres.genre_id = books.genre_id
JOIN order_items
ON books.book_id = order_items.book_id
GROUP BY genres.genre_id, genres.name
ORDER BY total_revenue DESC;

-- Q28
-- This version leaves out customers who never ordered.
SELECT
CONCAT(customers.first_name, ' ', customers.last_name) AS customer_name,
SUM(order_items.quantity * order_items.unit_price) AS total_spent
FROM customers
JOIN orders
ON customers.customer_id = orders.customer_id
JOIN order_items
ON orders.order_id = order_items.order_id
GROUP BY customers.customer_id, customers.first_name, customers.last_name
ORDER BY total_spent DESC;

-- Q29
SELECT
CONCAT(authors.first_name, ' ', authors.last_name) AS author_name,
ROUND(AVG(reviews.rating), 2) AS average_rating
FROM authors
JOIN books
ON authors.author_id = books.author_id
JOIN reviews
ON books.book_id = reviews.book_id
GROUP BY authors.author_id, authors.first_name, authors.last_name
ORDER BY average_rating DESC
LIMIT 1;

-- Q30
SELECT
genres.name AS genre_name,
books.title,
books.price
FROM books
JOIN genres
ON books.genre_id = genres.genre_id
WHERE books.price = (
SELECT MAX(b2.price)
FROM books AS b2
WHERE b2.genre_id = books.genre_id
)
ORDER BY genres.name;

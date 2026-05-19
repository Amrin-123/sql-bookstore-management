create table Books(
    Book_ID serial primary key,
    Title varchar(50),
	Author varchar(50),
	Genre varchar(50),
	Published_Year int,
	Price numeric(10,2),
	Stock int
);

create table Customers(
	Customer_ID serial primary key,
	Name varchar(50),
	Email varchar(50),
	Phone varchar(50),
	City varchar(50),
	Country varchar(50)
);

create table Orders(
	Order_ID serial primary key,
	Customer_ID int references Customers(Customer_ID),
	Book_ID INT references Books(Book_ID),
	Order_Date Date,
	Quantity int,
	Total_Amount numeric(10,2)
);

select * from Customers;
select * from Books;
select * from Orders;

--Queries
--1)Retrieve all books in the "Fiction" genre
select * from Books
where genre='Fiction';
--2) Find books published after the year 1950
select * from Books
where published_year>1950;
--3) List all customers from the Canada
select * from Customers 
where City='Canada';
--4)Show orders placed in November 2023
select * from Orders
where order_date between '2023-11-01' and '2023-11-30';
--5) Retrieve the total stock of books available
SELECT SUM(stock) AS total_stock
FROM Books;
--6) Find the details of the most expensive book
SELECT *
FROM Books
WHERE price = (SELECT MAX(price) FROM Books);
--7) Show all customers who ordered more than 1 quantity of a book
SELECT *
FROM Orders
WHERE quantity > 1;
--8) Retrieve all orders where the total amount exceeds $20
SELECT *
FROM Orders
WHERE total_amount > 20;
--9) List all genres available in the Books table
SELECT DISTINCT genre
FROM Books;
--10) Find the book with the lowest stock
SELECT *
FROM Books
WHERE stock = (SELECT MIN(stock) FROM Books);
--11) Calculate the total revenue generated from all orders
SELECT SUM(total_amount) AS total_revenue
FROM Orders;
--1) Retrieve the total number of books sold for each genre
SELECT b.genre,
SUM(o.quantity) AS total_books_sold
FROM Orders o
JOIN Books b
ON o.book_id = b.book_id
GROUP BY b.genre;
--2) Find the average price of books in the "Fantasy" genre
SELECT AVG(price) AS average_price
FROM Books
WHERE genre = 'Fantasy';
--3) List customers who have placed at least 2 orders
SELECT customer_id,
COUNT(order_id) AS total_orders
FROM Orders
GROUP BY customer_id
HAVING COUNT(order_id) >= 2;
--4) Find the most frequently ordered book
SELECT b.title,
COUNT(o.order_id) AS total_orders
FROM Orders o
JOIN Books b
ON o.book_id = b.book_id
GROUP BY b.title
ORDER BY total_orders DESC
LIMIT 1;
--5) Show the top 3 most expensive books of 'Fantasy' Genre
SELECT *
FROM Books
WHERE genre = 'Fantasy'
ORDER BY price DESC
LIMIT 3;
--6) Retrieve the total quantity of books sold by each author
SELECT b.author,
SUM(o.quantity) AS total_quantity_sold
FROM Orders o
JOIN Books b
ON o.book_id = b.book_id
GROUP BY b.author;
--7) List the cities where customers who spent over $30 are located
SELECT DISTINCT c.city
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
WHERE o.total_amount > 30;
--8) Find the customer who spent the most on orders
SELECT c.customer_name,
SUM(o.total_amount) AS total_spent
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY total_spent DESC
LIMIT 1;
--9) Calculate the stock remaining after fulfilling all orders
SELECT b.book_id,
b.title,
b.stock - COALESCE(SUM(o.quantity),0) AS remaining_stock
FROM Books b
LEFT JOIN Orders o
ON b.book_id = o.book_id
GROUP BY b.book_id, b.title, b.stock;


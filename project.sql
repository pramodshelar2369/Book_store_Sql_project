
SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;


-- 1) Retrieve all books in the "Fiction" genre:
select * from Books
where Genre = 'fiction'


-- 2) Find books published after the year 1950:
select * from books 
where Published_Year > 1950

-- 3) List all customers from the Canada:
select * from Customers
where Country = 'canada'


create procedure pramod
@county varchar(20)
as 
begin
select * from Customers where Country = @county
end

exec pramod @county = 'canada'


-- 4) Show orders placed in November 2023:
select * from orders 
where Order_Date between '2023-11-01' and '2023-11-30'

select * from Orders
where Order_Date >= '2023-11-01' and Order_Date < '2023-11-30'

-- 5) Retrieve the total stock of books available:
select sum(stock) as total_stock from Books


-- 6) Find the details of the most expensive book:
select top 1  * from books 
order by price desc

select * from Books 
where price = (select MAX(price)  from Books )

-- 7) Show all customers who ordered more than 1 quantity of a book:
select * from orders 
where Quantity > 1

select c.Customer_ID , c.Name , o.Order_ID , o.Quantity from orders o 
join Customers c on o.Customer_ID = c.Customer_ID
where Quantity > 1

-- 8) Retrieve all orders where the total amount exceeds $20:
select * from orders 
where Total_Amount > 20

-- 9) List all genres available in the Books table:
select distinct genre from Books

SELECT Genre, COUNT(*) AS BookCount
FROM Books
GROUP BY Genre
ORDER BY BookCount DESC;

 select genre from Books
 group by genre 
 order by genre 

-- 10) Find the book with the lowest stock:
select * from Books 
where stock = (
select min(stock) as lowest_stock from books )

select top 1 * from books 
order by stock asc


-- 11) Calculate the total revenue generated from all orders:
select sum(total_amount) as revenue from orders 

-- Advance Questions : 

-- 1) Retrieve the total number of books sold for each genre:
select b.Genre , sum(o.quantity) as total_book from books b
join orders o on b.Book_ID = o.Book_ID
group by b.Genre


-- 2) Find the average price of books in the "Fantasy" genre:
select avg(price) as avg_price from Books
where Genre = 'fantasy'

-- 3) List customers who have placed at least 2 orders:
select  c.customer_id , c.name , count(o.Quantity) as total_count from Customers c
join orders o on c.Customer_ID = o.Customer_ID
group by c.name ,c.Customer_ID
having count(o.Quantity) >= 2

select c.Customer_ID, c.name , count(o.Order_ID) as total_order from Customers c
join orders o on c.Customer_ID = o.Customer_ID
group by c.name , c.Customer_ID
having count(o.Order_ID)>=2


-- 4) Find the most frequently ordered book:   
select top 1 o.Book_ID , b.Title, count(o.order_id) as most_frequent from Orders o
join Books b  on o.book_id = b.Book_ID 
group by o.Book_ID , b.Title
order by most_frequent desc

SELECT top 1 o.Book_id, b.title , COUNT(o.order_id) AS ORDER_COUNT
FROM orders o
JOIN books b ON o.book_id=b.book_id
GROUP BY o.book_id, b.title
ORDER BY ORDER_COUNT DESC ;


-- 5) Show the top 3 most expensive books of 'Fantasy' Genre :
select top 3 * from books 
where Genre = 'fantasy'
order by price desc




-- 6) Retrieve the total quantity of books sold by each author:
select  b.Author, sum( o.Quantity) as total_sold from Orders o
join Books b on o.Book_ID = b.Book_ID
group by b.Author


-- 7) List the cities where customers who spent over $30 are located:
select c.City , o.Total_Amount from orders o
 join Customers c on o.Customer_ID = c.Customer_ID
 where o.Total_Amount > 30


-- 8) Find the customer who spent the most on orders:
select top 1 c.Customer_ID ,c.name , sum(o.Total_Amount) as expensive_order from Orders o 
join Customers c on o.Customer_ID = c.Customer_ID
group by c.Customer_ID , c.name
order by expensive_order desc


--9) Calculate the stock remaining after fulfilling all orders:

SELECT 
  b.book_id, 
  b.title, 
  b.stock, 
  COALESCE(SUM(o.quantity), 0) AS Order_quantity,  
  b.stock - COALESCE(SUM(o.quantity), 0) AS Remaining_Quantity
FROM books b
LEFT JOIN orders o ON b.book_id = o.book_id
GROUP BY b.book_id, b.title, b.stock
ORDER BY b.book_id;


select b.Book_ID , b.Title , b.Stock ,
isnull(sum(o.quantity ) , 0) as total_order ,
b.stock - isnull(sum(o.quantity ) , 0) as remaning_order
from Books b 
left join orders o on b.Book_ID = o.Book_ID
group by b.book_id , b.title , b.stock



SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

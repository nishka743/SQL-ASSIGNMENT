#1. Create a table called employees with the following structure
    #emp_id (integer, should not be NULL and should be a primary key) 
    #age (integer, should have a check constraint to ensure the age is at least 18) 
	#email (text, should be unique for each employee) 
	#salary (decimal, with a default value of 30,000). 
	#Write the SQL query to create the above table with all constraints.
create database Assignment_pw;
use assignment_pw;

create table employees
(emp_id int primary key,
emp_name varchar(50) not null,
age int check(age>=18),
email varchar(70) unique,
salary decimal(10,2) default(30000.00));

select * from employees;

#2. Explain the purpose of constraints and how they help maintain data integrity in a database. 
    #Provide examples of common types of constraints.
#ans - PRIMARY KEY - Uniquely identifies each row in a table and prevents duplicate or NULL values.
		#FOREIGN KEY - Maintains referential integrity by linking rows between two related tables.
		#NOT NULL - Ensures a column cannot have NULL (empty) values.
		#UNIQUE - Guarantees all values in a column are different (no duplicates).
		#CHECK - Validates data based on a specific condition (e.g., age ≥ 18).
		#DEFAULT - Automatically assigns a default value to a column when none is provided.

#3.Why would you apply the NOT NULL constraint to a column? Can a primary key contain NULL values? Justify your answer
#ans we apply not null constraint to a column in which columns we didn't want null value in column
	# primary key is the combination of not null and unique value which allow enter only not null and unique value in column
    
#4. Explain the steps and SQL commands used to add or remove constraints on an existing table. 
#   Provide an example for both adding and removing a constraint.
#ans Add a constraint	ALTER TABLE table_name ADD CONSTRAINT constraint_name CONSTRAINT_TYPE(column);
	#Remove constraint	ALTER TABLE table_name DROP CONSTRAINT constraint_name

#5. Explain the consequences of attempting to insert, update, or delete data in a way that violates constraints. 
#   Provide an example of an error message that might occur when violating a constraint.
#ans PRIMARY KEY - INSERT >> Fails if duplicate key is inserted >> 
	############ERROR: Duplicate entry '1' for key 'PRIMARY'
	#NOT NULL - INSERT/UPDATE >> Fails if NULL is inserted in NOT NULL col >> 
	#############ERROR: Column 'emp_name' cannot be null
	#UNIQUE - INSERT/UPDATE >> Fails if duplicate value is inserted >> 
	#############ERROR: Duplicate entry 'amit@gmail.com' for key 'email'
	#CHECK - INSERT/UPDATE >> Fails if condition is violated >> 
	#############ERROR: Check constraint 'employees_chk_1' is violated
	#FOREIGN KEY - NSERT/UPDATE/DELETE >> Fails if value not found in parent table or referenced row is deleted	
	############ERROR: Cannot add or update a child row: a foreign key constraint fails
    
#6. You created a products table without constraints as follows: 
CREATE TABLE products 
( product_id INT, 
product_name VARCHAR(50), 
price DECIMAL(10, 2));
#Now, you realise that The product_id should be a primary key The price should have a default value of 50.00
#ans 
alter table products
add constraint product_id primary key (product_id),
modify price decimal(10,2) default(50.00);

select * from products;

#7 Write a query to fetch the student_name and class_name for each student using an INNER JOIN.
create table students
(student_id int primary key,
student_name varchar(30),
class_id int);

insert into students values
(1,"Alice",101),
(2,"bob",102),
(3,"charlie",103);

select * from students;

create table classes
(class_id int,
class_name varchar(20));

insert into classes values
(101,"math"),
(102,"science"),
(103,"history");

select * from classes;

select student_name , class_name 
from students inner join classes
on
students.class_id = classes.class_id;

#8 Write a query that shows all order_id, customer_name, and product_name, 
#  ensuring that all products are listed even if they are not associated with an order 

create table orders
(order_id int ,
order_date date,
customer_id int);
insert into orders values
(1,"2024-01-01",101),
(2,"2024-01-03",102);

create table customers
(customer_id int,
customer_name varchar(30));

insert into customers values
(101,"alice"),
(102,"bob");

create table products
(product_id int,
product_name varchar(30),
order_id int);
insert into products values
(1,"laptop",1),
(2,"phone",null);

select * from orders;
select * from customers;
select * from products;

select orders.order_id , customers.customer_name,products.product_name
from orders 
left join customers
on orders.customer_id = customers.customer_id
left join products
on orders.order_id = products.order_id;

#9 Write a query to find the total sales amount for each product using an INNER JOIN and the SUM() function.
create table sales
(sale_id int,
product_id int,
amount int);
insert into sales values
(1,101,500),
(2,102,300),
(3,101,700);

create table prod
(prod_id int,
prod_name varchar(30));
insert into prod values
(101,"laptop"),
(102,"phone");

select * from sales;
select * from prod;

select prod_name,  prod_id,count(distinct product_id ) as pdt_ids,sum(amount) as total_amount
from sales 
inner join prod
on sales.product_id = prod.prod_id
group by prod_name, product_id;

#10 Write a query to display the order_id, customer_name, 
#   and the quantity of products ordered by each customer using an INNER JOIN between all three tables.
#ans
create table order_details
(order_id int,
product_id int,
quantity int);
insert into order_details values
(1,101,2),
(1,102,1),
(2,101,3);

select * from order_details;
select * from orders;
select * from customers;

select count(distinct order_details.order_id ) as nos,order_details.product_id ,order_details.order_id, customers.customer_name , 
sum(order_details.quantity) as total_qty
from orders 
inner join customers
on orders.customer_id = customers.customer_id
inner join order_details
on orders.order_id = order_details.order_id
group by 
order_details.order_id,
order_details.product_id,
customers.customer_name;
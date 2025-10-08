create database library;
use library;

select * from employees;
select * from branch;

select * from books;

-- Create a New Book Record
insert into books
values(
"978-1-60129-456-2", 'To Kill a Mockingbird', 
'Classic', 6.00, 'yes', 'Harper Lee', 'J.B. Lippincott & Co.'
);

-- Update an Existing Member's Address
select * from members;

-- check current setting (optional)
SELECT @@SQL_SAFE_UPDATES;

-- disable for this session
SET SQL_SAFE_UPDATES = 0;

update members
set member_address = '125 Oak St'
where member_id = 'C103';

SET SQL_SAFE_UPDATES = 1;

-- Delete a Record from the Issued Status Table 
-- Objective: Delete the record with issued_id = 'IS121' 
-- from the issued_status table.

delete from issued_status
where issued_id = 'IS121';

-- Objective: Select all books issued by the employee with emp_id = 'E101'.

select * from books;
select * from employees;
select * from branch;
select * from members;
select * from issued_status;
select * from return_status;

select * from issued_status
	where issued_emp_id = 'E101';

-- Objective: Use GROUP BY to find members who have issued more than one book.
select * from members;
select * from issued_status;

select * from(
select count(issued_member_id) as counted , issued_member_id from issued_status
group by issued_member_id) as x
where counted>1
;


select count(issued_member_id) as counted , issued_member_id from issued_status
group by issued_member_id
having counted>1
;

--  Find Total Rental Income by Category: book could be issued more than once
select * from books;
select * from issued_status;
select distinct category from books;

select sum(rental_price) as total , category
from books
group by category;

select sum(b.rental_price), b.category from books b
inner join issued_status ist
on b.isbn = ist.issued_book_isbn
group by b.category ;


select b.isbn, sum(b.rental_price), b.category from books b
inner join issued_status ist
on b.isbn = ist.issued_book_isbn
group by b.category, b.isbn ;

-- List Employees with Their Branch Manager's Name and their branch details:
select * from employees;
select * from branch;

select e.emp_id, b.branch_id, b.manager_id
	from employees e
    inner join branch b
		on e.branch_id = b.branch_id;


select e.emp_id, emp2.emp_name, b.manager_id, e.branch_id
	from employees e
		join branch b
        on e.branch_id = b.branch_id
        inner join employees emp2
        on emp2.emp_id = b.manager_id;

-- Retrieve the List of Books Not Yet Returned

select * from return_status;
select * from issued_status;

select * from issued_status as ist
LEFT JOIN
return_status as rs
ON rs.issued_id = ist.issued_id
WHERE rs.return_id IS NULL;





video link --https://drive.google.com/file/d/1LL4vrg1OVLhhMtITz_E4uuJ31pWgWigq/view?usp=sharing
CREATE DATABASE datatransformer;
USE datatransformer;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    RegistrationDate DATE
);

INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, RegistrationDate)
VALUES
(1, 'john', 'sharma', 'john.sharma@email.com', '2026-12-11'),
(2, 'jane', 'rio', 'jane.rio@email.com', '2026-12-12');

SELECT * FROM Customers;
create table employees(
        employeesid  int primary key,
        firstname varchar (50),
        lastname varchar (50),
        department varchar (50),
        hiredate date,
        salary decimal (10,2)
);
INSERT INTO employees VALUES
(1, 'john', 'sharma', 'it', '2026-12-11', 80000),
(2, 'jane', 'rio', 'hr', '2026-12-12', 90000);

SELECT * FROM employees;    
  select * from customers c 
  inner join orders o 
  on c.CustomerID  = o.CustomerID 
  select * from  customers c 
  left join orders o
  on c.CustomerID = o.CustomerID
  select * from  customers c 
  right  join orders o
  on c.CustomerID = o.CustomerID
  select * from  customers c 
  left join orders o
  on c.CustomerID = o.CustomerID 
  union 
   select * from  customers c 
  right  join orders o
  on c.CustomerID = o.CustomerID;
  select * from customers
  where customerID in (
  select customerID 
  from orders 
  where totalamount >(
  select avg (totalamount)
  from orders
  ));
  select * from employees
  where salary >(
  select avg(salary)
  from employees
  );
  select 
  orderdate ,
  datediff(curdate(),orderdate) as date 
  from orders;
  select 
  date_format(orderdate,'%d-%b-%y')  as  formatteddate 
     from  orders;
     select 
     concat(firstname,'',lastname) as fullname
     from customers 
	select 
    replace (firstname,'john','jane') as firstname
    from customers
    select 
    upper(firstname) as firstname ,
    lower (lastname) as lastname 
    from customers
    select
    trim (email) as email
    from customers;
    select 
    orderid ,
    totalamount,
    sum(totalamount) over ( order by 
    orderdate ,orderid
    )as runningtotal from orders ;
    select
    orderid,
    rank()over(
    order by totalamount desc
    ) as orderrank
    from orders;
    select
    orderid ,
    totalamount,
    case
    when totalamount >1000 then '10% discount'
    when totalamount <500 then '15% discount'
    else 'no discount'
    end as discount 
    from orders 
    select 
    employeeid,
    firstname,
    salary,
    case
    when salary>=70000 then'high'
    when salary<=80000 then 'medium'
    else 'low'
    end as selectcategory
    from employees;

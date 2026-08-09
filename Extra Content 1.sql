-- Synonym

create synonym our_customers for sales.customers;

select * from our_customers;


-- View
create view customer_details as
select CONCAT(first_name, ' ', last_name) as customer_name
from sales.customers;

select * from customer_details;


-- Stored Procedure
Create procedure sp_customers as
select CONCAT(first_name, ' ', last_name) as customer_name
from sales.customers;

exec sp_customers;


Create procedure sp_customers_det(@state as varchar(200))
as 
Begin
	select CONCAT(first_name, ' ', last_name) as customer_name
	from sales.customers where state = @state
end;

exec sp_customers_det 'NY';

select * from sales.customers where state = 'NY';


--Atomicity

--consistency

--Isolation

--Durability
--1
create table products(
	product_id serial primary key,
	name varchar(50),
	stock int
);
--2
create table sales(
	sale_id serial primary key,
	product_id int references products(product_id),
	quantity int
);
--3
create or replace function check_stock()
returns trigger
as
$$
declare
	v_stock int;
begin
	select stock
	into v_stock
	from products
	where product_id = new.product_id;

	if v_stock < new.quantity then
		raise exception 'khong du hang trong kho';
	end if;

	return new;
end;
$$
language plpgsql;

create trigger trg_check_stock
before insert
on sales
for each row
execute function check_stock();
--4
insert into products(name, stock)
values
('laptop', 5),
('chuot', 10);

insert into sales(product_id, quantity)
values (1, 8);

select * from products;

select * from sales;
 
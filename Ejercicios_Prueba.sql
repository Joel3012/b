USE master;
ALTER DATABASE BDD_TiendaBicicletas SET SINGLE_USER WITH ROLLBACK IMMEDIATE;


drop database BDD_TiendaBicicletas

select *
from sales.customers
where city = 'campbell'


select city, count (*) as #Clientes 
from sales.customers
where state = 'CA'
group by city 
order by city

select city from sales.customers
where state = 'CA'
order by city 


--consultar que me devuelva las ciudades de CA que tienen mas de 10 clientes
select city, count (*) as #Clientes 
from sales.customers
where state = 'CA'
group by city 
having count(*)>10
order by city


--offset y fetch 
select product_name, list_price
from production.products
order by list_price, product_name
offset 10 rows
fetch next 10 rows only;

select * 
from production.products
where (brand_id = 1 or brand_id = 2) and list_price > 1000
order by brand_id desc



--subconsulta
select * from production.stokcs 

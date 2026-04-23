create database ss3_bt4_dtb;
use ss3_bt4_dtb;

create table orders (
	orderId int primary key auto_increment,
    customerNme varchar(100),
    orderDate datetime,
    totalAmount decimal(10,2),
    statusOrder varchar(20),
    
    isDeleted tinyint(1) default 0
) engine= InnoDB default charset=utf8mb4;

insert into orders (customerNme,orderDate,totalAmount,statusOrder)
values 
('Nguyễn Văn A', '2023-01-10', 500000, 'Completed'),
('Khách hàng vãng lai', '2023-02-15', 1200000, 'Canceled'),
('Trần Thị B', '2023-05-20', 300000, 'Canceled'),
('Lê Văn C', '2024-01-05', 850000, 'Completed');

alter table orders
add is_deleted tinyint default 0;

update orders
set is_deleted = 1
where statusOrder = 'Canceled';

select * 
from orders 
where is_deleted = 0;




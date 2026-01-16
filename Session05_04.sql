create table customers (
	customer_id serial primary key,
	customer_name varchar(100),
	city varchar(50)
);

create table orders (
	order_id serial primary key,
	customer_id int references customers(customer_id),
	order_date date,
	total_amount numeric(10,2)
);

create table order_items (
	item_id serial primary key,
	order_id int references orders(order_id),
	product_name varchar(100),
	quantity int,
	price numeric(10,2)
);

insert into customers (customer_name, city) values
('Nguyễn Văn A', 'Hà Nội'),
('Nguyễn Thị B', 'Đà Nẵng'),
('Lê Văn C', 'Hồ Chí Minh'),
('Phạm Thị D', 'Hà Nội');

insert into orders (customer_id, order_date,total_amount) values
(1, '2024-12-20', 3000),
(2, '2025-01-05', 1500),
(1, '2025-02-10', 2500),
(3, '2025-02-15', 4000),
(4, '2025-03-01', 800);

insert into order_items (order_id, product_name, quantity, price) values
(1, 'Pen', 2, 1500),
(2, 'Pencil', 1, 1500),
(3, 'Eraser', 5, 500),
(4, 'Notebook', 4, 1000);

-- Hiển thị danh sách tất cả các đơn hàng với các cột Tên khách, Ngày đặt hàng, Tổng tiền
select c.customer_name as "Tên khách", o.order_date as "Ngày đặt", o.total_amount as "Tổng Tiền"
from customers c join orders o on c.customer_id = o.customer_id
group by c.customer_name, o.order_date, o.total_amount;

-- Tính các thông tin tổng hợp
-- Tổng doanh thu, trung bình giá trị đơn hàng, đơn hàng lớn nhấ, đơn hàng nhỏ nhất, số lượng đơn hàng
select c.customer_name as "Tên khách", sum(o.total_amount) as "Tổng doanh thu",
round(avg(o.total_amount),2) as "Trung bình giá trị đơn hàng",
max(o.total_amount) as "Đơn hàng lớn nhất",
min(o.total_amount) as "Đơn hàng nhỏ nhất",
count(o.order_id) as "Số lượng đơn hàng"
from customers c join orders o on c.customer_id = o.customer_id
group by c.customer_name;

-- Tính tổng doanh thu theo từng thành phố
-- Chỉ hiển thị những thành phố có tổng doanh thu lớn hơn 10.000
select c.city, sum(o.total_amount) as "Tổng doanh thu"
from customers c join orders o on c.customer_id = o.customer_id
group by c.city
having sum(o.total_amount) > 10000;

-- Liệt kê tất cả các sản phẩm đã bán
-- Kèm tên khách hàng, ngày đặt hàng
select oi.product_name, c.customer_name, o.order_date
from orders o
join order_items oi on oi.order_id = o.order_id
join customers c on o.customer_id = c.customer_id
group by oi.product_name, c.customer_name, o.order_date;

-- Tìm tên khách hàng có tổng doanh thu cao nhất
select c.customer_name, sum(o.total_amount) as total
from customers c join orders o on o.customer_id = c.customer_id
group by c.customer_name
having sum(o.total_amount) = (
select max(total) from (
select c.customer_name, sum(o.total_amount) as total
from customers c join orders o on o.customer_id = c.customer_id
group by c.customer_name ));

-- Dùng union để hiển thị danh sách tất cả thành phố có khách hàng hoặc có đơn hàng
select distinct city from customers
union
select distinct c.city 
from orders o join customers c on o.customer_id = c.customer_id;

-- Dùng intersect để hiển thị các thành phố vừa có khách hàng vừa có đơn hàng
select distinct city from customers
intersect
select distinct c.city 
from orders o join customers c on o.customer_id = c.customer_id;

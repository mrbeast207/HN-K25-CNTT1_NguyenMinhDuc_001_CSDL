create database md;
use md;
create table Books (
book_id	VARCHAR(5) primary key ,
title VARCHAR(150) not null unique,
author VARCHAR(100) not null,
category VARCHAR(50) not null,
price DECIMAL(10,2) not null,
status VARCHAR(20) not null
);
create table Members (
member_id VARCHAR(5) primary key,
full_name VARCHAR(100) not null,
email VARCHAR(100) not null unique,
phone VARCHAR(15) not null,
membership_type VARCHAR(50) not null
);
create table Loans (
loan_id INT primary key auto_increment,
book_id VARCHAR(5) not null,
member_id VARCHAR(5) not null,
loan_date DATE not null ,
return_date DATE,
foreign key (book_id) references Books(book_id),
foreign key (member_id) references Members(member_id)
);
create table Fines (
fine_id INT primary key auto_increment,
loan_id INT not null,
fine_amount DECIMAL(10,2) not null,
fine_reason VARCHAR(255) not null
);
alter table Books 
modify price DECIMAL(10,2) not null check(price > 0);
alter table Books 
modify status VARCHAR(20) not null  default 'Available'  ;
alter table Books
add  published_year int ;
insert into Books 
values 
('B01', 'Đất rừng phương Nam', 'Đoàn Giỏi', 'Tiểu thuyết', 120000.00, 'Available', 2020),
('B02', 'Lập trình Python', 'Nguyễn Anh', 'Công nghệ', 250000.00, 'Borrowed', 2022),
('B03', 'Kỹ thuật lập trình C', 'Lê Nam', 'Công nghệ', 180000.00, 'Available', 2021),
('B04', 'Số đỏ', 'Vũ Trọng Phụng', 'Tiểu thuyết', 85000.00, 'Borrowed', 2019),
('B05', 'Tư duy logic', 'Phạm Minh', 'Kỹ năng', 150000.00, 'Available', 2023);
insert into Members 
values
('M01', 'Trần Văn An', 'an.tv@gmail.com', '0912345678', 'Student'),
('M02', 'Nguyễn Thị Bình', 'binh.nt@gmail.com', '0987654321', 'Teacher'),
('M03', 'Nguyễn Minh Hiếu', 'hieu.nm@gmail.com', '0911223344', 'Student'),
('M04', 'Phạm Bảo Ngọc', 'ngoc.pb@gmail.com', '0922334455', 'Guest'),
('M05', 'Lê Hồng Anh', 'anh.lh@gmail.com', '0933445566', 'Student');
insert into Loans 
values 
(1, 'B02', 'M01', '2025-11-10', '2025-11-20'),
(2, 'B04', 'M03', '2025-11-12', NULL),
(3, 'B01', 'M02', '2025-11-15', '2025-11-25'),
(4, 'B02', 'M05', '2025-12-01', NULL),
(5, 'B03', 'M01', '2025-12-05', '2025-12-15'),
(6, 'B05', 'M03', '2025-12-10', NULL),
(7, 'B04', 'M01', '2025-12-10', NULL);
insert into Fines 
values 
(1, 1, 15000.00, 'Quá hạn 5 ngày'),
(2, 3, 5000.00, 'Làm rách trang sách'),
(3, 5, 20000.00, 'Quá hạn 7 ngày');
update Members
set membership_type = 'Teacher' where member_id = 'M01';
update Books
set price = price + price * 0.05 where category =  'Công nghệ';
delete from Fines
where fine_amount < 10000;
update Books
set status = 'Lost' where published_year < 2020;
update Loans
set return_date = now() where member_id = 'M01' and return_date is null;
-- Truy vấn dữ liệu 
-- 1 
select * from Books
where price between 100000 and 500000;
-- 2
select full_name, email from Members
where full_name like 'Nguyễn%';
-- 3 
select title, author from Books
order by price  desc ;
-- 4 
select * from Books
order by published_year desc
limit 3;
-- 5 
select * from Loans 
where loan_date between '2025-11-1' and '2025-11-30';
-- 6 
select * from Books
where title like 'L%' or title like '%n';
-- 7 
select * from Loans 
where loan_date between '2025-11-01' and '2025-12-15';
-- 8 
select member_id, full_name, phone from Members 
order by full_name asc;
-- Nâng cao 
-- 1 
select loan_id, full_name, title, loan_date from Loans as l
join Members as m
on m.member_id = l.member_id
join Books as b
on b.book_id = l.book_id
where membership_type = 'Student';
-- 2  
select category , count(book_id) as sl from Books
group by category;
-- 3
select m.full_name, count(l.loan_id) as total_loans from Members as m
left join Loans as l 
on m.member_id = l.member_id
group by m.member_id, m.full_name;
-- 4 
select title from Books
where book_id not in (select distinct book_id from Loans);
-- 5 
select full_name,sum(fine_amount) as total_fine from Members as m
join Loans as l
on m.member_id = l.member_id
join Fines as f on
l.loan_id = f.loan_id
group by m.member_id;
-- 6 
select full_name from Members as m
join Loans as l 
on m.member_id = l.member_id
group by m.member_id, m.full_name
having count(distinct book_id) > 2;
-- 7
select full_name,title,price from Loans as l
join Members as m 
on l.member_id = m.member_id
join Books b on l.book_id = b.book_id
where price = (select max(price) from Books);
-- 8 
select distinct b.book_id,b.title,b.category from Books as b
join Loans as l 
on b.book_id = l.book_id
where b.category = 'Tiểu thuyết'; 

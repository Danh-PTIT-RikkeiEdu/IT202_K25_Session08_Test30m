-- Câu 1: Thiết kế Cơ sở dữ liệu (DDL)
create database CompanyDB;
use CompanyDB;

-- 1. Bảng Department (Phòng ban)
create table Department (
	dept_id int primary key auto_increment,
    dept_name varchar(100) not null,
    location varchar(100)
);

-- 2. Bảng Employee (Nhân viên)
create table Employee (
	emp_id int primary key auto_increment,
    emp_name varchar(100) not null,
    gender int default 1,
    birth_date date,
    salary decimal (15, 0),
    dept_id int,
    foreign key (dept_id) references Department(dept_id)
);

-- 3. Bảng Project (Dự án)
create table Project (
	project_id int primary key auto_increment,
	project_name varchar(150) not null,
	start_date date default(current_date()),
    end_date date,
    emp_id int,
    foreign key (emp_id) references Employee(emp_id)
);


-- Câu 2: Thay đổi cấu trúc bảng (DDL)
-- 1. Thêm cột email (VARCHAR(100), UNIQUE) vào bảng Employee.
alter table Employee
add email varchar(100) unique;

-- 2. Thay đổi cột project_name trong bảng Project thành VARCHAR(200).


-- 3. Thêm ràng buộc CHECK cho bảng Project để đảm bảo end_date luôn lớn hơn hoặc bằng start_date.


-- Câu 3: Thao tác dữ liệu (DML)
-- 1. Thêm mới dữ liệu
insert into Department (dept_name, location)
values 
	('IT', 'Ha Noi'),
	('HR', 'HCM'),
    ('Marketing', 'Da Nang');
    
insert into Employee (emp_name, gender, birth_date, salary, dept_id, email)
values 
	('Nguyen Van A', 1, '1990-01-15', 1500, 1, 'a@gmail.com'),
    ('Tran Thi B', 0, '1995-05-20', 1200, 1, 'b@gmail.com'),
    ('Le Minh C', 1, '1988-10-10', 2000, 2, 'c@gmail.com'),
    ('Pham Thi D', 0, '1992-12-05', 1800, 3, 'd@gmail.com');
    
insert into Project (project_id, project_name, emp_id, start_date, end_date)
values 
	(101, 'Website Redesign', 1, '2024-01-01', '2024-06-01'),
    (102, 'Recruitment System', 3, '2024-02-01', '2024-08-01'),
    (103, 'Marketing Campaign', 4, '2024-03-01', null);
    
-- 2. Cập nhật dữ liệu
update Employee 
set salary = salary + 200
where dept_id = 1;

set SQL_SAFE_UPDATES = 0;
update Project 
set end_date = '2024-12-31'
where end_date is null;
set SQL_SAFE_UPDATES = 1;

-- 3. Xóa dữ liệu
delete from 
use baitap;
create table Employee (
	EmployId int primary key,
    EmployName Varchar(255) not null,
    salary int not null,
    DeptId int,
    Phone varchar(11) not null unique
);
drop table employee;
insert into employee (EmployId,Employname,salary,DeptId,Phone)
value 
(101,'Nguyễn Thị Mai','800','1','0901112233'),
(102,'Trần Văn Hùng','400','2','0912223344'),
(103,'Lê Hoàng Phúc','1500','1','0923334455'),
(104,'Nguyễn Tuấn Anh','2500','3','0934445566'),
(105,'Phạm Trà My','600','2','0945556677');
select * from employee;
select * from employee where salary > 800;
select * from employee where salary between 500 and 1500;
select * from employee where DeptId in (1,3);
select * from employee where Employname like('%Nguyễn%');
select 
EmployId,
Employname,
salary,
case 
when salary < 500 then 'Thực tập'
when salary < 1000 then 'Nhân viên'
when salary < 2000 then 'Trưởng nhóm'
else 'Quản lý'
end as SalaryLevel
from employee;
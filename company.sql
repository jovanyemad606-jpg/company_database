create database CompanyDB ;
use CompanyDB ;

create table Departments(
department_id int primary key ,
department_name varchar(50) ,
location varchar(100)
);


create table Employee (
employee_id int primary key ,
employee_name varchar(50),
job_title varchar(50) ,
department_id int,
manager_id int ,
foreign key(department_id) references Departments(department_id) on update cascade on delete cascade ,
foreign key(manager_id) references Employee(employee_id) on update cascade on delete cascade
);
  

create table Project(
project_id int primary key ,
project_name varchar(50) ,
buget numeric(12,2) ,
department_id int ,
foreign key(department_id) references Departments(department_id) on update cascade on delete set null
);

create table Attendance(
Attendance_id int primary key ,
employee_id int ,
check_in time ,
check_out time ,
date_day date ,
state enum("Present","Absent","Late","Excused") not null default "Absent" ,
foreign key(employee_id) references Employee(employee_id) on delete cascade
);


create table Salaries(
payroll_id int ,
employee_id int ,
month_year date ,
base_salary decimal,
bonuses decimal,
deductions decimal ,
foreign key(employee_id) references Employee(employee_id) on delete cascade
);


insert into departments(department_id,department_name,location)
values (1, 'IT', 'Cairo'),
(2, 'HR', 'Cairo'),
(3, 'Finance', 'Cairo'),
(4, 'Marketing', 'Cairo'),
(5, 'Sales', 'Cairo'),
(6, 'IT', 'Alexandria'),
(7, 'HR', 'Alexandria'),
(8, 'Sales', 'Alexandria'),
(9, 'Customer Support', 'Alexandria'),
(10, 'Operations', 'Alexandria'),
(11, 'IT', 'Giza'),
(12, 'Finance', 'Giza'),
(13, 'Marketing', 'Giza'),
(14, 'Logistics', 'Giza'),
(15, 'Legal', 'Giza'),
(16, 'Sales', 'Mansoura'),
(17, 'Customer Support', 'Mansoura'),
(18, 'HR', 'Mansoura'),
(19, 'IT', 'Mansoura'),
(20, 'Procurement', 'Mansoura'),
(21, 'IT', 'Dubai'),
(22, 'Finance', 'Dubai'),
(23, 'Marketing', 'Dubai'),
(24, 'Sales', 'Dubai'),
(25, 'Business Development', 'Dubai'),
(26, 'HR', 'Riyadh'),
(27, 'IT', 'Riyadh'),
(28, 'Operations', 'Riyadh'),
(29, 'Finance', 'Riyadh'),
(30, 'Legal', 'Riyadh'),
(31, 'Sales', 'Tanta'),
(32, 'Customer Support', 'Tanta'),
(33, 'Logistics', 'Tanta'),
(34, 'IT', 'Tanta'),
(35, 'HR', 'Tanta'),
(36, 'Marketing', 'Aswan'),
(37, 'Sales', 'Aswan'),
(38, 'Operations', 'Aswan'),
(39, 'Customer Support', 'Aswan'),
(40, 'Finance', 'Aswan'),
(41, 'IT', 'New Cairo'),
(42, 'Research & Development', 'New Cairo'),
(43, 'Quality Assurance', 'New Cairo'),
(44, 'Marketing', 'New Cairo'),
(45, 'HR', 'New Cairo'),
(46, 'Logistics', 'Suez'),
(47, 'Operations', 'Suez'),
(48, 'Procurement', 'Suez'),
(49, 'Finance', 'Suez'),
(50, 'IT', 'Suez');


insert into Employee (employee_id, employee_name, job_title, department_id, manager_id)
values
(1, 'Ahmed Ali', 'Software Engineer', 1, NULL),
(2, 'Mohamed Hassan', 'HR Specialist', 2, 1),
(3, 'Fatma Omar', 'Financial Analyst', 3, 1),
(4, 'Mahmoud Ibrahim', 'Marketing Specialist', 4, 1),
(5, 'Aya Khaled', 'Sales Representative', 5, 1),
(6, 'Ahmed Ali', 'Senior Developer', 6, 1),
(7, 'Mariam Tarek', 'HR Manager', 7, 2),
(8, 'Youssef Adel', 'Sales Manager', 8, 5),
(9, 'Salma Nabil', 'Support Agent', 9, 8),
(10, 'Ibrahim Mostafa', 'Operations Supervisor', 10, 8),
(11, 'Nada Gamal', 'Software Engineer', 11, 6),
(12, 'Ahmed Hassan', 'Accountant', 12, 3),
(13, 'Rania Mohamed', 'Marketing Specialist', 13, 4),
(14, 'Khaled Said', 'Logistics Coordinator', 14, 10),
(15, 'Dania Sameh', 'Legal Advisor', 15, 10),
(16, 'Omar Farouk', 'Sales Representative', 16, 8),
(17, 'Nourhan Zaki', 'Support Agent', 17, 9),
(18, 'Mostafa Kamal', 'HR Specialist', 18, 7),
(19, 'Hager Tarek', 'Software Engineer', 19, 6),
(20, 'Karim Essam', 'Procurement Officer', 20, 14),
(21, 'Sara Mahmoud', 'Software Engineer', 21, 6),
(22, 'Mohamed Ali', 'Financial Analyst', 22, 3),
(23, 'Amira Adel', 'Marketing Specialist', 23, 4),
(24, 'Tamer Hossam', 'Sales Representative', 24, 8),
(25, 'Yasmin Nader', 'Business Developer', 25, 8),
(26, 'Eman Fouad', 'HR Specialist', 26, 7),
(27, 'Ahmed Ibrahim', 'Senior Developer', 27, 6),
(28, 'Hassan Mostafa', 'Operations Supervisor', 28, 10),
(29, 'Mona Khaled', 'Accountant', 29, 3),
(30, 'Sherif Ragab', 'Legal Advisor', 30, 15),
(31, 'Doaa Saeed', 'Sales Representative', 31, 8),
(32, 'Walid Youssef', 'Support Agent', 32, 9),
(33, 'Ragy Mohamed', 'Logistics Coordinator', 33, 14),
(34, 'Salma Gamal', 'Software Engineer', 34, 6),
(35, 'Nermine Zaki', 'HR Specialist', 35, 7),
(36, 'Mahmoud Ali', 'Marketing Specialist', 36, 4),
(37, 'Hoda Tarek', 'Sales Representative', 37, 8),
(38, 'Ali Hassan', 'Operations Supervisor', 38, 10),
(39, 'Rehab Nabil', 'Support Agent', 39, 9),
(40, 'Khaled Mostafa', 'Financial Analyst', 40, 3),
(41, 'Nour Eldin', 'Software Engineer', 41, 6),
(42, 'Dina Sameh', 'R&D Specialist', 42, 6),
(43, 'Ziad Farouk', 'QA Engineer', 43, 6),
(44, 'Mai Kamal', 'Marketing Specialist', 44, 4),
(45, 'Adel Essam', 'HR Specialist', 45, 7),
(46, 'Basant Mahmoud', 'Logistics Coordinator', 46, 14),
(47, 'Mostafa Ali', 'Operations Supervisor', 47, 10),
(48, 'Radwa Mohamed', 'Procurement Officer', 48, 14),
(49, 'Shorouk Adel', 'Accountant', 49, 3),
(50, 'Hazem Tarek', 'Software Engineer', 50, 6);

insert into Project (project_id, project_name, buget, department_id) 
values
(1, 'Alpha CRM', 50000.00, 1),
(2, 'HR Portal Upgrade', 25000.50, 2),
(3, 'Financial Dashboard', 40000.00, 3),
(4, 'Digital Campaign', 30000.00, 4),
(5, 'Sales Expansion', 60000.00, 5),
(6, 'Beta CRM', 45000.00, 6),
(7, 'Employee Wellness', 15000.00, 7),
(8, 'Retail POS System', 70000.00, 8),
(9, 'Customer Portal', 20000.00, 9),
(10, 'Warehouse Automation', 85000.00, 10),
(11, 'Cloud Migration', 90000.00, 11),
(12, 'Budget Forecasting', 35000.00, 12),
(13, 'Social Media Hub', 18000.00, 13),
(14, 'Supply Chain Sync', 55000.00, 14),
(15, 'Compliance Audit', 22000.00, 15),
(16, 'Sales Analytics', 48000.00, 16),
(17, 'Helpdesk Redesign', 12000.00, 17),
(18, 'Talent Acquisition System', 28000.00, 18),
(19, 'Mobile App v1', 75000.00, 19),
(20, 'Vendor Portal', 33000.00, 20),
(21, 'AI Integration', 95000.00, 21),
(22, 'Risk Management', 42000.00, 22),
(23, 'Brand Refresh', 31000.00, 23),
(24, 'E-Commerce Growth', 65000.00, 24),
(25, 'Global Expansion', 110000.00, 25),
(26, 'HR Portal Upgrade', 26000.00, 26),
(27, 'Alpha CRM', 52000.00, 27),
(28, 'Warehouse Automation', 87000.00, 28),
(29, 'Financial Dashboard', 41000.00, 29),
(30, 'Compliance Audit', 24000.00, 30),
(31, 'Sales Expansion', 62000.00, 31),
(32, 'Customer Portal', 21000.00, 32),
(33, 'Supply Chain Sync', 56000.00, 33),
(34, 'Mobile App v1', 78000.00, 34),
(35, 'Employee Wellness', 16000.00, 35),
(36, 'Digital Campaign', 32000.00, 36),
(37, 'Retail POS System', 72000.00, 37),
(38, 'Warehouse Automation', 89000.00, 38),
(39, 'Helpdesk Redesign', 13000.00, 39),
(40, 'Budget Forecasting', 36000.00, 40),
(41, 'Cloud Migration', 92000.00, 41),
(42, 'R&D Initiative', 80000.00, 42),
(43, 'QA Automation', 45000.00, 43),
(44, 'Social Media Hub', 19000.00, 44),
(45, 'Talent Acquisition System', 29000.00, 45),
(46, 'Supply Chain Sync', 58000.00, 46),
(47, 'Warehouse Automation', 84000.00, 47),
(48, 'Vendor Portal', 34000.00, 48),
(49, 'Financial Dashboard', 43000.00, 49),
(50, 'AI Integration', 98000.00, 50);

insert into Attendance (Attendance_id, employee_id, check_in, check_out, date_day, state) 
values
(1, 1, '08:00:00', '16:00:00', '2026-06-01', 'Present'),
(2, 2, '08:15:00', '16:00:00', '2026-06-01', 'Late'),
(3, 3, NULL, NULL, '2026-06-01', 'Absent'),
(4, 4, '08:00:00', '16:00:00', '2026-06-01', 'Present'),
(5, 5, '09:00:00', '14:00:00', '2026-06-01', 'Excused'),
(6, 1, '08:05:00', '16:00:00', '2026-06-02', 'Present'),
(7, 2, '08:00:00', '16:00:00', '2026-06-02', 'Present'),
(8, 3, '08:30:00', '16:00:00', '2026-06-02', 'Late'),
(9, 6, '08:00:00', '16:00:00', '2026-06-01', 'Present'),
(10, 7, '08:10:00', '16:00:00', '2026-06-01', 'Late'),
(11, 8, NULL, NULL, '2026-06-01', 'Absent'),
(12, 9, '08:00:00', '16:00:00', '2026-06-01', 'Present'),
(13, 10, '08:00:00', '16:00:00', '2026-06-01', 'Present'),
(14, 11, '08:20:00', '16:00:00', '2026-06-01', 'Late'),
(15, 12, '08:00:00', '16:00:00', '2026-06-01', 'Present'),
(16, 13, NULL, NULL, '2026-06-01', 'Absent'),
(17, 14, '08:00:00', '16:00:00', '2026-06-01', 'Present'),
(18, 15, '08:00:00', '16:00:00', '2026-06-01', 'Present'),
(19, 16, '08:45:00', '16:00:00', '2026-06-01', 'Late'),
(20, 17, '08:00:00', '16:00:00', '2026-06-01', 'Present'),
(21, 18, '08:00:00', '15:00:00', '2026-06-01', 'Excused'),
(22, 19, '08:00:00', '16:00:00', '2026-06-01', 'Present'),
(23, 20, NULL, NULL, '2026-06-01', 'Absent'),
(24, 21, '08:00:00', '16:00:00', '2026-06-01', 'Present'),
(25, 22, '08:05:00', '16:00:00', '2026-06-01', 'Present'),
(26, 23, '08:15:00', '16:00:00', '2026-06-01', 'Late'),
(27, 24, '08:00:00', '16:00:00', '2026-06-01', 'Present'),
(28, 25, NULL, NULL, '2026-06-01', 'Absent'),
(29, 26, '08:00:00', '16:00:00', '2026-06-01', 'Present'),
(30, 27, '08:00:00', '16:00:00', '2026-06-01', 'Present'),
(31, 28, '08:25:00', '16:00:00', '2026-06-01', 'Late'),
(32, 29, '08:00:00', '16:00:00', '2026-06-01', 'Present'),
(33, 30, '08:00:00', '13:00:00', '2026-06-01', 'Excused'),
(34, 31, '08:00:00', '16:00:00', '2026-06-01', 'Present'),
(35, 32, NULL, NULL, '2026-06-01', 'Absent'),
(36, 33, '08:00:00', '16:00:00', '2026-06-01', 'Present'),
(37, 34, '08:10:00', '16:00:00', '2026-06-01', 'Late'),
(38, 35, '08:00:00', '16:00:00', '2026-06-01', 'Present'),
(39, 36, '08:00:00', '16:00:00', '2026-06-01', 'Present'),
(40, 37, NULL, NULL, '2026-06-01', 'Absent'),
(41, 38, '08:00:00', '16:00:00', '2026-06-01', 'Present'),
(42, 39, '08:20:00', '16:00:00', '2026-06-01', 'Late'),
(43, 40, '08:00:00', '16:00:00', '2026-06-01', 'Present'),
(44, 41, '08:00:00', '16:00:00', '2026-06-01', 'Present'),
(45, 42, '09:30:00', '16:00:00', '2026-06-01', 'Excused'),
(46, 43, '08:00:00', '16:00:00', '2026-06-01', 'Present'),
(47, 44, NULL, NULL, '2026-06-01', 'Absent'),
(48, 45, '08:00:00', '16:00:00', '2026-06-01', 'Present'),
(49, 46, '08:12:00', '16:00:00', '2026-06-01', 'Late'),
(50, 47, '08:00:00', '16:00:00', '2026-06-01', 'Present');



insert into Salaries (payroll_id, employee_id, month_year, base_salary, bonuses, deductions) 
values
(1, 1, '2026-01-01', 8000.00, 500.00, 200.00),
(2, 2, '2026-01-01', 6000.00, 300.00, 100.00),
(3, 3, '2026-01-01', 7500.00, 400.00, 150.00),
(4, 4, '2026-01-01', 6500.00, 250.00, 100.00),
(5, 5, '2026-01-01', 7000.00, 600.00, 200.00),
(6, 6, '2026-01-01', 9000.00, 800.00, 300.00),
(7, 7, '2026-01-01', 8500.00, 700.00, 250.00),
(8, 8, '2026-01-01', 9500.00, 1000.00, 400.00),
(9, 9, '2026-01-01', 5000.00, 200.00, 50.00),
(10, 10, '2026-01-01', 7200.00, 350.00, 120.00),
(11, 11, '2026-01-01', 8100.00, 450.00, 180.00),
(12, 12, '2026-01-01', 6200.00, 300.00, 100.00),
(13, 13, '2026-01-01', 6800.00, 350.00, 110.00),
(14, 14, '2026-01-01', 7100.00, 400.00, 130.00),
(15, 15, '2026-01-01', 8300.00, 500.00, 210.00),
(16, 16, '2026-01-01', 7000.00, 300.00, 100.00),
(17, 17, '2026-01-01', 5200.00, 150.00, 50.00),
(18, 18, '2026-01-01', 6300.00, 250.00, 90.00),
(19, 19, '2026-01-01', 8400.00, 600.00, 220.00),
(20, 20, '2026-01-01', 6900.00, 350.00, 110.00),
(21, 21, '2026-01-01', 8000.00, 500.00, 200.00),
(22, 22, '2026-01-01', 7500.00, 400.00, 150.00),
(23, 23, '2026-01-01', 6600.00, 250.00, 100.00),
(24, 24, '2026-01-01', 7100.00, 350.00, 120.00),
(25, 25, '2026-01-01', 8800.00, 750.00, 280.00),
(26, 26, '2026-01-01', 6400.00, 300.00, 100.00),
(27, 27, '2026-01-01', 9100.00, 850.00, 310.00),
(28, 28, '2026-01-01', 7300.00, 380.00, 130.00),
(29, 29, '2026-01-01', 6100.00, 200.00, 80.00),
(30, 30, '2026-01-01', 8500.00, 600.00, 230.00),
(31, 1, '2026-02-01', 8200.00, 600.00, 200.00),
(32, 2, '2026-02-01', 6000.00, 350.00, 100.00),
(33, 3, '2026-02-01', 7500.00, 450.00, 150.00),
(34, 4, '2026-02-01', 6500.00, 300.00, 100.00),
(35, 5, '2026-02-01', 7000.00, 500.00, 200.00),
(36, 6, '2026-02-01', 9000.00, 900.00, 300.00),
(37, 7, '2026-02-01', 8500.00, 750.00, 250.00),
(38, 8, '2026-02-01', 9500.00, 1100.00, 400.00),
(39, 9, '2026-02-01', 5000.00, 250.00, 50.00),
(40, 10, '2026-02-01', 7200.00, 400.00, 120.00),
(41, 11, '2026-02-01', 8100.00, 500.00, 180.00),
(42, 12, '2026-02-01', 6200.00, 300.00, 100.00),
(43, 13, '2026-02-01', 6800.00, 400.00, 110.00),
(44, 14, '2026-02-01', 7100.00, 450.00, 130.00),
(45, 15, '2026-02-01', 8300.00, 550.00, 210.00),
(46, 16, '2026-02-01', 7000.00, 350.00, 100.00),
(47, 17, '2026-02-01', 5200.00, 200.00, 50.00),
(48, 18, '2026-02-01', 6300.00, 300.00, 90.00),
(49, 19, '2026-02-01', 8400.00, 650.00, 220.00),
(50, 20, '2026-02-01', 6900.00, 400.00, 110.00);


select  manager_id ,COUNT(*) as employee_count 
from employee 
group by manager_id 
having count(*) > 1
order by employee_count desc ;


select e1.employee_name as Employee, e2.employee_name as Manager 
from employee e1
join employee e2 on e1.manager_id = e2.employee_id;


select d.department_name , e.employee_name ,d.location
from employee e 
inner join departments d on d.department_id = e.employee_id 
where d.department_name = "IT" 
order by employee_name ASC ;

select d.department_name , sum(s.base_salary + s.bonuses - s.deductions) as total_salary 
from departments d 
join salaries s on d.department_id = s.payroll_id 
join employee e on d.department_id = e.department_id 
group by d.department_name
order by total_salary ASC ;


create view  nam_and_msalary_d as
select e.employee_name,sum(s.base_salary + s.bonuses - s.deductions) as total_salary  ,d.department_name
from employee e 
join salaries s on e.employee_id = s.payroll_id 
join departments d on d.department_id = e.employee_id 
GROUP BY e.employee_id, e.employee_name
order by total_salary desc ;


create view count_in_deparment as
select department_name,count(department_name) as count_employee
from departments 
group by department_name;
 

select base_salary
from salaries
where base_salary > (select avg(base_salary)from salaries)
order by base_salary desc ;



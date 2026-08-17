create database Keys_test;
create table patients (p_id varchar(20) primary key,p_name varchar(20));
select * from patients;
insert into patients values('p01','Siva');
insert into patients (p_id,p_name) values
('p02','Kavin'),
('p03','Vicky'),
('p04','Saran');
insert into patients values ('p01','Sugan');
insert into patients (p_name) values ('Lokesh');
create table dept_k (dept_id varchar(20) primary key,dept_name varchar(25),location varchar(20),
Head_Doctor varchar(25));
insert into dept_K (dept_id, dept_name, location, Head_Doctor) values
('d101','Cardiology','Chennai','Srinivas'),
('d102','Neurology','Salem','Anand'),
('d103','ENT','Pondy','Raja'),
('d104','Orthopedics','Pondy','Durai'),
('d105','OPD','Goa','Senthil');
delete from dept_k where location = 'Salem';
create table doctor_k (doctor_id_k varchar(20) primary key,doctor_name varchar(25),gender varchar(10),
specialization varchar(20),experience int,phone int,email varchar(20),dept_id varchar(20),
salary int, foreign key (dept_id) references dept_k(dept_id));
select * from doctor_k;
insert into doctor_k (doctor_id_k,doctor_name,gender,specialization,experience,phone,
email,dept_id,salary) values
('did01','Srinivas','male','Cardiology',10,234554,'sri@gmail.com','d101',175000),
('did02','Anand','male','Neurology',12,977797,'Anand@gmail.com','d102',200000),
('did03','Raja','male','ENT',6,796657,'Raja@gmail.com','d103',90000),
('did04','Durai','male','Orthopedics',8,987766,'Durai@gmail.com','d104',125000),
('did05','Senthil','male','OPD',4,874322,'Senthil@gmail.com','d105',80000);
insert into doctor_k values ('did06','keys','male','OCD',5,23535,'cod@gmail.com','di106',40000);
delete from dept_k where location = 'Salem';
create table Appointment_k (App_id_k varchar(20),p_id varchar(20),doctor_id_k varchar(20),App_date date,
App_time time,status varchar(20),foreign key(doctor_id_k) references doctor_k(doctor_id_k));
drop table Appointment_k;
select* from Appointment_k;
insert into Appointment_k (App_id_k,p_id,doctor_id_k,App_date,App_time,status) values
('a01','p01','did04','2026-08-09','18:30:00','confirmed'),
('a02','p02','did01','2026-08-10','20:30:00','cancelled'),
('a03','p03','did03','2026-08-10','17:30:00','confirmed'),
('a04','p04','did02','2026-08-12','12:00:00','confirmed'),
('a05','p05','did05','2026-08-08','13:30:00','confirmed'),
('a06','p06','did05','2026-08-13','15:15:00','cancelled');
insert into Appointment_k values ('a07','p02','did01','2026-08-10','17:30:00','confirmed');
insert into Appointment_k values ('a08','p02','did02','2026-09-10','17:30:00','confirmed');
create table patient_Unique (p_name varchar(25), phone int ,email varchar(40) unique);
select * from patient_Unique;
insert into patient_Unique values ('Nina',12345,'123@gmail.com');
insert into patient_Unique values ('Siva',12233,'123@gmail.com');
create table student_c (Std_id varchar(20)primary key,Std_name varchar(20),Std_phone int unique,Std_email varchar(20)
unique);
create table insurance_rec (record_id int generated always as identity(start with 101) primary key,r_name varchar(20),
Phone int unique);
drop table insurance_rec;
select * from insurance_rec;
insert into insurance_rec (r_name,Phone) values
('Kumar',12344),
('Selvi',1223);
insert into insurance_rec (r_name,Phone) values ('Kumar',1234);
delete from insurance_rec where Phone = 1234;
alter table insurance_rec add column insur_id varchar(20);
update insurance_rec set insur_id = 'Ins101' where phone = 12344;
update insurance_rec set insur_id = 'Ins102' where phone = 1223;
create table Self_reference_emp_hierarchy (emp_id varchar(20)primary key,emp_name varchar(20),Manager_id 
varchar(20),  foreign key (Manager_id) references Self_reference_fkey(emp_id));
select * from Self_reference_emp_hierarchy;
insert into Self_reference_emp_hierarchy (emp_id,emp_name,Manager_id) values
('101','Suba',null),
('102','Siva','101'),
('103','Singh','102');
insert into Self_reference_emp_hierarchy (emp_id,emp_name,Manager_id) values
('104','Singh','105');
create table Room (Rid varchar(20) primary key,R_type varchar(20),floor int,charges_PD int,
availability varchar(20));
select * from Room;
insert into Room (Rid,R_type,floor,charges_PD,availability) values
('r01','General',1,1500,'Available'),
('r02','General',1,1500,'Occupied'),
('r03','Semi_private',2,2500,'Available'),
('r04','Private',3,4000,'Available'),
('r05','Private',3,4000,'Availeble'),
('r06','ICU',4,7500,'Available'),
('r07','Deluxe',4,8000,'Occupied');
create table Admission (Ad_id varchar(20),pid varchar(20),Rid varchar(20),Ad_date date,Dis_date date,
foreign key (pid) references patient(pid),foreign key (Rid) references Room(Rid));
select * from Admission;
insert into Admission values ('ad03','p01','r08','2026-08-09','2026-08-10');
insert into Admission (Ad_id,pid,Rid,Ad_date,Dis_date) values
('ad01','p01','r02','2026-08-09','2026-08-10'),
('ad02','p05','r07','2026-08-08','2026-08-09');

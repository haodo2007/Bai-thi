create database StudentScoreManagement;
use StudentScoreManagement;

create table student (
student_id VARCHAR(10) primary key,
fullname varchar (100) not null,
dateofbirth date,
gender enum('nam','nu') default 'Nam',
email varchar(100) unique
);

create table subjects (
subjects_id varchar(10) primary key,
subjects_name varchar(100) not null,
credit INT not null
);

create table Result (
student_id varchar(10),
subjects_id varchar(10),
score decimal(4,2),
primary key (student_id, subjects_id),
foreign key (student_id) references student(student_id),
foreign key (subjects_id) references subjects(subjects_id)
);

insert into student(student_id,fullname,dateofbirth,gender,email)values
('SV001', 'Nguyen Van A', '2000-01-15', 'Nam', 'a.nguyen@email.com'),
('SV002', 'Tran Thi B', '2001-05-20', 'Nu', 'b.tran@email.com'),
('SV003', 'Le Van C', '1999-11-02', 'Nam', 'c.le@email.com'),
('SV004', 'Pham Thi D', '2002-03-10', 'Nu', 'd.pham@email.com'),
('SV005', 'Hoang Van E', '2000-08-25', 'Nam', 'e.hoang@email.com');

insert into subjects(subjects_id,subjects_name,credit)values
('MH01', 'Co So Du Lieu', 3),
('MH02', 'Lap Trinh Java', 4),
('MH03', 'Lap Trinh Web', 3);

insert into result(student_id,subjects_id,score)values 
('SV001', 'MH01', 8.5),
('SV001', 'MH02', 7.0),
('SV002', 'MH01', 9.0),
('SV002', 'MH02', 6.5),
('SV003', 'MH01', 5.5),
('SV003', 'MH03', 8.0),
('SV004', 'MH02', 4.0);

update subjects
set subjects_name = 'Co So Du Lieu Nang Cao'
where subjects_id = 'MH01';

update result
set score = 5.5
where student_id = 'SV004' and subjects_id = 'MH02';

delete from result
where student_id = 'SV001' and subjects_id = 'MH02';

select student_id, fullname, dateofbirth, gender, email
from Student
where gender = 'nu';

select subjects_id, subjects_name, credit
from subjects
where credit >= 4;

select student_id, subjects_id, score
from result
where subjects_id = 'MH01'
order by score desc;

select *
from student
where fullname like 'nguyen%';

select student_id, subjects_id, score
from Result
where score between 8.0 and 10.0;

select *
from student
order by dateofbirth asc
limit 3;

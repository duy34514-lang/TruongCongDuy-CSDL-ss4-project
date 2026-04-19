create database dangkykhoahoc;
use dangkykhoahoc;
create table students (
    id int auto_increment primary key,
    studentname varchar(50) not null,
    birthofdate date,
    email varchar(100) not null unique
);
create table courses (
    id int auto_increment primary key,
    corename varchar(50) not null,
    description varchar(100),
    sessions int
);
create table teachers (
    id int auto_increment primary key,
    teachername varchar(50) not null,
    teacheremail varchar(100)
);
create table enrollment (
    id int auto_increment primary key,
    student_id int,
    course_id int,
    enroll_date date,
    unique(student_id, course_id),

    foreign key (student_id) references students(id)
        on delete cascade
        on update cascade,

    foreign key (course_id) references courses(id)
        on delete cascade
        on update cascade
);
create table score (
    id int auto_increment primary key,
    enrollment_id int,
    mid_score float check (mid_score between 0 and 10),
    final_score float check (final_score between 0 and 10),
    unique(enrollment_id),
    foreign key (enrollment_id) references enrollment(id)
        on delete cascade
        on update cascade
);
insert into students (studentname, birthofdate, email) values
('Nguyen Van A', '2000-01-01', 'a@gmail.com'),
('Tran Thi B', '2001-02-02', 'b@gmail.com'),
('Le Van C', '2002-03-03', 'c@gmail.com'),
('Pham Thi D', '2000-04-04', 'd@gmail.com'),
('Hoang Van E', '1999-05-05', 'e@gmail.com');
select * from students;
insert into courses (corename, description, sessions) values
('SQL Basic', 'Hoc SQL co ban', 10),
('HTML CSS', 'Lap trinh web co ban', 12),
('JavaScript', 'JS nang cao', 15),
('Python', 'Python co ban', 20),
('Java', 'Lap trinh Java', 18);
select * from teachers;
insert into teachers (teachername, teacheremail) values
('Teacher A', 't1@gmail.com'),
('Teacher B', 't2@gmail.com'),
('Teacher C', 't3@gmail.com'),
('Teacher D', 't4@gmail.com'),
('Teacher E', 't5@gmail.com');
select * from courses;
insert into enrollment (student_id, course_id, enroll_date) values
(1,1,'2024-01-01'),
(1,2,'2024-01-02'),
(2,1,'2024-01-03'),
(3,3,'2024-01-04'),
(4,4,'2024-01-05');
insert into score (enrollment_id, mid_score, final_score) values
(1, 7, 8),
(2, 6, 7),
(3, 8, 9),
(4, 5, 6),
(5, 9, 10);
select * from enrollment;
select * from score;
update students
set email = 'newemail@gmail.com'
where id = 1;

-- cập nhật mô tả khóa học
update courses
set description = 'SQL tu co ban den nang cao'
where id = 1;
update score

set final_score = 9
where id = 1;
delete from enrollment
where id = 5;
delete from score
where enrollment_id = 5;


select * from students;
select * from teachers;
select * from courses;
select * from enrollment;
select * from score;
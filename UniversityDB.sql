create Schema university;
set search_path to university;

create table Students(
                         student_id serial primary key,
                         first_name varchar(50) not null,
                         last_name varchar(50)not null,
                         birth_date date not null,
                         email varchar(50) unique not null
);
create table Courses(
                        Courses_id serial primary key,
                        course_name varchar(50) not null,
                        credits int not null
);
create table Enrollments (
                             enrollment_id serial primary key,
                             student_id int not null,
                             course_id int not null,
                             enroll_date date not null

);
alter table Enrollments add FOREIGN key (student_id ) REFERENCES Students(student_id);
alter table Enrollments add FOREIGN key (course_id ) REFERENCES Courses(Courses_id);
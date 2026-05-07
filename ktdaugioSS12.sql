CREATE DATABASE StudentDB;
USE StudentDB;

-- 1. Bảng Khoa
CREATE TABLE Department (
    DeptID VARCHAR(5) PRIMARY KEY,
    DeptName VARCHAR(50) NOT NULL
);

-- 2. Bảng SinhVien
CREATE TABLE Student (
    StudentID VARCHAR(6) PRIMARY KEY,
    FullName VARCHAR(50),
    Gender VARCHAR(10),
    BirthDate DATE,
    DeptID VARCHAR(5),
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);

-- 3. Bảng MonHoc
CREATE TABLE Course (
    CourseID VARCHAR(6) PRIMARY KEY,
    CourseName VARCHAR(50),
    Credits INT
);

-- 4. Bảng DangKy
CREATE TABLE Enrollment (
    StudentID VARCHAR(6),
    CourseID VARCHAR(6),
    Score DECIMAL(4,2), 
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

-- Chèn dữ liệu mẫu
INSERT INTO Department VALUES
('IT','Information Technology'),
('BA','Business Administration'),
('ACC','Accounting');

INSERT INTO Student VALUES
('S00001','Nguyen An','Male','2003-05-10','IT'),
('S00002','Tran Binh','Male','2003-06-15','IT'),
('S00003','Le Hoa','Female','2003-08-20','BA'),
('S00004','Pham Minh','Male','2002-12-12','ACC'),
('S00005','Vo Lan','Female','2003-03-01','IT'),
('S00006','Do Hung','Male','2002-11-11','BA'),
('S00007','Nguyen Mai','Female','2003-07-07','ACC'),
('S00008','Tran Phuc','Male','2003-09-09','IT');

insert into Course values
('it01', 'Day lap trinh', 90),
('it02', 'Day java',80);

insert into Enrollment values
('S00001', 'it01', 9.25),
('S00002', 'it02', 8.05);

-- cau 1
create view ViewStudentBasic
as 
select s.StudentID, s.FullName, d.DeptName
from Student s
left join Department d
on s.DeptID = d.DeptID;

select * from ViewStudentBasic;

-- cau 2
create index idxFullName 
on Student(FullName);

-- cau 3
delimiter $$

create procedure GetStudentsIT ()

begin
	select s.StudentID, s.Fullname, s.Gender, s.BirthDate, d.DeptID
    from Student s
    inner join Department d
    on s.DeptID = d.DeptID
    where DeptName = 'Information Technology';
end $$
delimiter ;

call GetStudentsIT;

-- cau 4
create view ViewStudentCountByDept as
select 
    d.dept_name,
    count(s.student_id) as total_students
from departments d
left join students s 
    on d.dept_id = s.dept_id
group by d.dept_name;

select *
from ViewStudentCountByDept
where total_students = (
    select max(total_students)
    from ViewStudentCountByDept
);


-- cau 5
delimiter $$

create procedure GetTopScoreStudent(
    in varCourseID varchar(6)
)
begin
    select s.student_id,s.student_name,c.course_name,sc.score
    from students s
    inner join scores sc 
	on s.student_id = sc.student_id
    inner join courses c 
	on c.course_id = sc.course_id
    where sc.course_id = varCourseID and sc.score = (
        select max(score)
        from scores
        where course_id = varCourseID
    );
end $$
delimiter ;

call GetTopScoreStudent('C00001');

-- câu 6











-- Tạo CSDL 
CREATE SCHEMA `new_csdl`;
-- Xóa cơ sở dữ liệu
DROP DATABASE `new_csdl`;
-- Tạo bảng dữ liệu
CREATE TABLE `database`.`table_name`(
`column1` INT NOT NULL,
`column2` VARCHAR(40) NOT NULL,
`column3` INT 
);

CREATE TABLE `student_course_manager`.`course`(
`id` INT ,
`name` VARCHAR(50) NOT NULL,
`duration` INT 
);

ALTER TABLE `database_name`.`table_name`
ADD COLUMN `new_column` INT NOT NULL,
CHANGE COLUMN `column` `column`	INT NOT NULL;
ALTER TABLE `student_course_manager`.`course` 
CHANGE COLUMN `duration` `duration`	INT NOT NULL;

-- Bài tập
CREATE DATABASE IF NOT EXISTS SchoolManagement;
USE SchoolManagement;

-- Bài 1 Quản lý Lớp học và Sinh viên
CREATE TABLE Class (
    ClassID VARCHAR(10) PRIMARY KEY,
    ClassName VARCHAR(100) NOT NULL,
    AcademicYear VARCHAR(20) NOT NULL
);

CREATE TABLE Student (
    StudentID VARCHAR(10) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    DateOfBirth DATE,
    ClassID VARCHAR(10),
    FOREIGN KEY (ClassID) REFERENCES Class(ClassID)
);

-- Bài 2 Quản lý Môn học
CREATE TABLE Subject (
    SubjectID VARCHAR(10) PRIMARY KEY,
    SubjectName VARCHAR(100) NOT NULL,
    Credits INT CHECK (Credits > 0)
);

-- Bài 3 Đăng ký môn học (Quan hệ N-N)
CREATE TABLE Enrollment (
    StudentID VARCHAR(10),
    SubjectID VARCHAR(10),
    EnrollmentDate DATE NOT NULL,
    PRIMARY KEY (StudentID, SubjectID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (SubjectID) REFERENCES Subject(SubjectID)
);
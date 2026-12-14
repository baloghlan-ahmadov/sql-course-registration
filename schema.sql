-- Student Course Registration Database
-- DBMS: MySQL 8
-- Run order: schema.sql -> data.sql -> queries.sql

SET NAMES utf8mb4;

CREATE DATABASE IF NOT EXISTS course_registration
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_0900_ai_ci;
USE course_registration;

-- Drop child tables first, then parent tables.
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS student_phones;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS instructors;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id   INT          NOT NULL AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL,
    building        VARCHAR(50)  NOT NULL,
    CONSTRAINT pk_departments PRIMARY KEY (department_id),
    CONSTRAINT uq_departments_name UNIQUE (department_name)
);

CREATE TABLE instructors (
    instructor_id INT         NOT NULL AUTO_INCREMENT,
    first_name    VARCHAR(50) NOT NULL,
    last_name     VARCHAR(50) NOT NULL,
    department_id INT         NOT NULL,
    CONSTRAINT pk_instructors PRIMARY KEY (instructor_id),
    CONSTRAINT fk_instructors_department
        FOREIGN KEY (department_id) REFERENCES departments (department_id)
);

CREATE TABLE students (
    student_id VARCHAR(10)  NOT NULL,
    first_name VARCHAR(50)  NOT NULL,
    last_name  VARCHAR(50)  NOT NULL,
    email      VARCHAR(100) NOT NULL,
    CONSTRAINT pk_students PRIMARY KEY (student_id),
    CONSTRAINT uq_students_email UNIQUE (email),
    CONSTRAINT chk_students_email CHECK (email LIKE '%_@_%._%')
);

CREATE TABLE student_phones (
    student_id VARCHAR(10) NOT NULL,
    phone      VARCHAR(20) NOT NULL,
    CONSTRAINT pk_student_phones PRIMARY KEY (student_id, phone),
    CONSTRAINT fk_student_phones_student
        FOREIGN KEY (student_id) REFERENCES students (student_id)
        ON DELETE CASCADE
);

CREATE TABLE courses (
    course_code   VARCHAR(10)  NOT NULL,
    course_title  VARCHAR(100) NOT NULL,
    credits       INT          NOT NULL,
    department_id INT          NOT NULL,
    instructor_id INT          NOT NULL,
    CONSTRAINT pk_courses PRIMARY KEY (course_code),
    CONSTRAINT chk_courses_credits CHECK (credits BETWEEN 1 AND 6),
    CONSTRAINT fk_courses_department
        FOREIGN KEY (department_id) REFERENCES departments (department_id),
    CONSTRAINT fk_courses_instructor
        FOREIGN KEY (instructor_id) REFERENCES instructors (instructor_id)
);

CREATE TABLE enrollments (
    student_id  VARCHAR(10)  NOT NULL,
    course_code VARCHAR(10)  NOT NULL,
    semester    VARCHAR(20)  NOT NULL,
    grade       DECIMAL(5,2) NULL,   -- NULL means "not graded yet"
    -- The same student cannot take the same course twice in one semester.
    CONSTRAINT pk_enrollments PRIMARY KEY (student_id, course_code, semester),
    CONSTRAINT chk_enrollments_grade CHECK (grade BETWEEN 0 AND 100),
    CONSTRAINT chk_enrollments_semester
        CHECK (semester REGEXP '^(Payız|Yaz|Yay) [0-9]{4}$'),
    CONSTRAINT fk_enrollments_student
        FOREIGN KEY (student_id) REFERENCES students (student_id),
    CONSTRAINT fk_enrollments_course
        FOREIGN KEY (course_code) REFERENCES courses (course_code)
);

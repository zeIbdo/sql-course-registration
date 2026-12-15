-- Tələbələrin kurslara qeydiyyatı
-- DBMS: PostgreSQL 16
-- Ardıcıllıq: schema.sql -> data.sql -> queries.sql

SET client_encoding = 'UTF8';

-- əvvəl başqa cədvələ istinad edən cədvəllər silinir
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS student_phones;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS semesters;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS instructors;
DROP TABLE IF EXISTS departments;


CREATE TABLE departments (
    dept_id    SERIAL PRIMARY KEY,
    dept_name  VARCHAR(100) NOT NULL UNIQUE,
    building   VARCHAR(50) NOT NULL
);

CREATE TABLE instructors (
    instructor_id  SERIAL PRIMARY KEY,
    first_name     VARCHAR(50) NOT NULL,
    last_name      VARCHAR(50) NOT NULL,
    dept_id        INT NOT NULL,
    FOREIGN KEY (dept_id) REFERENCES departments (dept_id)
);

CREATE TABLE students (
    student_id  VARCHAR(10) PRIMARY KEY,
    first_name  VARCHAR(50) NOT NULL,
    last_name   VARCHAR(50) NOT NULL,
    email       VARCHAR(100) NOT NULL UNIQUE
);

-- tələbənin bir neçə nömrəsi ola bilər, hər nömrə ayrı sətirdə
CREATE TABLE student_phones (
    student_id  VARCHAR(10) NOT NULL,
    phone       VARCHAR(20) NOT NULL,
    PRIMARY KEY (student_id, phone),
    FOREIGN KEY (student_id) REFERENCES students (student_id) ON DELETE CASCADE
);

CREATE TABLE courses (
    course_code    VARCHAR(10) PRIMARY KEY,
    title          VARCHAR(100) NOT NULL,
    credits        INT NOT NULL CHECK (credits BETWEEN 1 AND 6),
    dept_id        INT NOT NULL,
    instructor_id  INT NOT NULL,
    FOREIGN KEY (dept_id) REFERENCES departments (dept_id),
    FOREIGN KEY (instructor_id) REFERENCES instructors (instructor_id)
);

CREATE TABLE semesters (
    semester_id  SERIAL PRIMARY KEY,
    term         VARCHAR(10) NOT NULL CHECK (term IN ('Payız', 'Yaz')),
    year         INT NOT NULL CHECK (year BETWEEN 2000 AND 2100),
    start_date   DATE NOT NULL,
    end_date     DATE NOT NULL,
    UNIQUE (term, year),
    CHECK (end_date > start_date)
);

CREATE TABLE enrollments (
    student_id   VARCHAR(10) NOT NULL,
    course_code  VARCHAR(10) NOT NULL,
    semester_id  INT NOT NULL,
    grade        DECIMAL(5,2) CHECK (grade BETWEEN 0 AND 100),  -- imtahana qədər boş ola bilər
    -- eyni tələbə eyni semestrdə eyni kursa iki dəfə yazıla bilməz,
    -- başqa semestrdə isə təkrar götürə bilər
    PRIMARY KEY (student_id, course_code, semester_id),
    FOREIGN KEY (student_id) REFERENCES students (student_id),
    FOREIGN KEY (course_code) REFERENCES courses (course_code),
    FOREIGN KEY (semester_id) REFERENCES semesters (semester_id)
);

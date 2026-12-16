-- Təqdimat üçün canlı demo (bazanın məhdudiyyətləri və anomaliyaların yoxluğu)
-- schema.sql və data.sql-dən sonra işlədin. Əmrləri bir-bir seçib işlədin (DataGrip: Ctrl+Enter).
-- Sonda bazanı əvvəlki halına qaytarmaq üçün schema.sql və data.sql-i yenidən işlədin
-- (Docker-də: docker compose down -v, sonra docker compose up -d --wait).

SET client_encoding = 'UTF8';


-- 1. Bazada nə var
SELECT 'departments' AS cedvel, COUNT(*) AS setir FROM departments
UNION ALL SELECT 'instructors', COUNT(*) FROM instructors
UNION ALL SELECT 'students', COUNT(*) FROM students
UNION ALL SELECT 'student_phones', COUNT(*) FROM student_phones
UNION ALL SELECT 'courses', COUNT(*) FROM courses
UNION ALL SELECT 'semesters', COUNT(*) FROM semesters
UNION ALL SELECT 'enrollments', COUNT(*) FROM enrollments;


-- 2. Baza səhv məlumatı qəbul etmir (hər biri XƏTA verməlidir)

-- 2a. Aysel Payız 2026-da CS101-ə artıq yazılıb, ikinci dəfə olmaz (mürəkkəb PRIMARY KEY)
INSERT INTO enrollments (student_id, course_code, semester_id, grade) VALUES ('S101', 'CS101', 2, 50);

-- 2b. Kredit 1 ilə 6 arasında olmalıdır (CHECK)
INSERT INTO courses (course_code, title, credits, dept_id, instructor_id) VALUES ('CS999', 'Test kurs', 8, 1, 1);

-- 2c. Qiymət 0 ilə 100 arasında olmalıdır (CHECK)
UPDATE enrollments SET grade = 120 WHERE student_id = 'S101' AND course_code = 'CS101';

-- 2d. Eyni e-poçtla ikinci tələbə olmaz (UNIQUE)
INSERT INTO students (student_id, first_name, last_name, email) VALUES ('S200', 'Test', 'Tələbə', 'aysel@uni.edu');

-- 2e. Olmayan kursa yazılmaq olmaz (FOREIGN KEY)
INSERT INTO enrollments (student_id, course_code, semester_id, grade) VALUES ('S101', 'XX999', 2, 80);

-- 2f. Eyni fakültə ikinci dəfə yazıla bilməz, hekayədəki ikiqat ödəniş buradan çıxırdı (UNIQUE)
INSERT INTO departments (dept_name, building) VALUES ('Kompüter elmləri', 'F korpusu');


-- 3. Köhnə cədvəlin anomaliyaları artıq yoxdur

-- 3a. Daxil etmə: tələbəsi olmayan yeni kurs əlavə etmək olur
INSERT INTO courses (course_code, title, credits, dept_id, instructor_id) VALUES ('CS340', 'Maşın öyrənməsi', 3, 1, 5);

SELECT c.course_code, c.title, COUNT(e.student_id) AS student_count
FROM courses c
LEFT JOIN enrollments e ON e.course_code = c.course_code
WHERE c.course_code IN ('CS330', 'CS340')
GROUP BY c.course_code, c.title;

-- 3b. Yeniləmə: Kompüter elmləri F korpusuna köçür, bir sətri dəyişmək kifayətdir
UPDATE departments SET building = 'F korpusu' WHERE dept_name = 'Kompüter elmləri';

SELECT c.course_code, c.title, d.dept_name, d.building
FROM courses c
JOIN departments d ON d.dept_id = c.dept_id
WHERE d.dept_name = 'Kompüter elmləri'
ORDER BY c.course_code;

-- 3c. Silmə: normalization.pdf-dəki nümunə. Leyla ECON110-dan çıxır, kursun məlumatı yerində qalır
DELETE FROM enrollments
WHERE student_id = 'S103'
  AND course_code = 'ECON110'
  AND semester_id = (SELECT semester_id FROM semesters WHERE term = 'Yaz' AND year = 2026);

SELECT c.course_code, c.title, c.credits,
       i.first_name || ' ' || i.last_name AS instructor,
       d.dept_name, d.building
FROM courses c
JOIN instructors i ON i.instructor_id = c.instructor_id
JOIN departments d ON d.dept_id = c.dept_id
WHERE c.course_code = 'ECON110';

-- 3d. Retake: S106 MATH201-i Yaz 2026-da kəsib, Payız 2026-da yenidən götürüb (açar buna icazə verir)
SELECT e.student_id, e.course_code, sm.term || ' ' || sm.year AS semester, e.grade
FROM enrollments e
JOIN semesters sm ON sm.semester_id = e.semester_id
WHERE e.student_id = 'S106' AND e.course_code = 'MATH201'
ORDER BY sm.start_date;

-- Sorğular
-- schema.sql və data.sql-dən sonra işlədilir

SET client_encoding = 'UTF8';


-- Q1: Bütün tələbələri ada görə sırala (A -> Z).
SELECT student_id, first_name, last_name, email
FROM students
ORDER BY first_name, last_name;


-- Q2: Krediti 4 və daha çox olan bütün kursları göstər.
SELECT course_code, title, credits
FROM courses
WHERE credits >= 4
ORDER BY credits DESC, course_code;


-- Q3: Adı verilmiş hərflə başlayan tələbələri tap (burada 'A' hərfi).
SELECT student_id, first_name, last_name
FROM students
WHERE first_name LIKE 'A%'
ORDER BY first_name;


-- Q4: Hər qeydiyyatı tələbənin adı, kursun adı, semestr və qiymətlə birlikdə göstər.
SELECT s.first_name || ' ' || s.last_name AS student,
       c.title AS course,
       sm.term || ' ' || sm.year AS semester,
       e.grade
FROM enrollments e
JOIN students s ON s.student_id = e.student_id
JOIN courses c ON c.course_code = e.course_code
JOIN semesters sm ON sm.semester_id = e.semester_id
ORDER BY sm.start_date, student, course;


-- Q5: Hər kursu müəllimin adı və fakültənin adı ilə birlikdə göstər.
SELECT c.course_code,
       c.title,
       i.first_name || ' ' || i.last_name AS instructor,
       d.dept_name
FROM courses c
JOIN instructors i ON i.instructor_id = c.instructor_id
JOIN departments d ON d.dept_id = c.dept_id
ORDER BY c.course_code;

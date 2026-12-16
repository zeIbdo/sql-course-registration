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


-- Q6: Hər kursdakı tələbələrin sayını göstər, 0 tələbəsi olan kurslar da daxil olmaqla.
-- kursu təkrar götürən tələbə bir dəfə sayılır
SELECT c.course_code,
       c.title,
       COUNT(DISTINCT e.student_id) AS student_count
FROM courses c
LEFT JOIN enrollments e ON e.course_code = c.course_code
GROUP BY c.course_code, c.title
ORDER BY student_count DESC, c.course_code;


-- Q7: Hər kursun orta qiymətini göstər, yalnız ən azı 3 tələbəsi olan kurslar üçün.
SELECT c.course_code,
       c.title,
       COUNT(DISTINCT e.student_id) AS student_count,
       ROUND(AVG(e.grade), 2) AS avg_grade
FROM courses c
JOIN enrollments e ON e.course_code = c.course_code
GROUP BY c.course_code, c.title
HAVING COUNT(DISTINCT e.student_id) >= 3
ORDER BY avg_grade DESC;


-- Q8: Payız 2026 semestrində 3-dən çox kurs götürən tələbələri tap.
SELECT s.student_id,
       s.first_name || ' ' || s.last_name AS student,
       COUNT(*) AS course_count
FROM enrollments e
JOIN students s ON s.student_id = e.student_id
JOIN semesters sm ON sm.semester_id = e.semester_id
WHERE sm.term = 'Payız' AND sm.year = 2026
GROUP BY s.student_id, s.first_name, s.last_name
HAVING COUNT(*) > 3
ORDER BY course_count DESC, s.student_id;


-- Q9: Orta qiyməti bütün tələbələrin orta qiymətindən yüksək olan tələbələri tap (alt sorğu).
SELECT s.student_id,
       s.first_name || ' ' || s.last_name AS student,
       ROUND(AVG(e.grade), 2) AS avg_grade
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
GROUP BY s.student_id, s.first_name, s.last_name
HAVING AVG(e.grade) > (SELECT AVG(grade) FROM enrollments)
ORDER BY avg_grade DESC;


-- Q10: Hər tələbənin Payız 2026 semestrində götürdüyü ümumi krediti çoxdan aza doğru göstər.
SELECT s.student_id,
       s.first_name || ' ' || s.last_name AS student,
       SUM(c.credits) AS total_credits
FROM enrollments e
JOIN students s ON s.student_id = e.student_id
JOIN courses c ON c.course_code = e.course_code
JOIN semesters sm ON sm.semester_id = e.semester_id
WHERE sm.term = 'Payız' AND sm.year = 2026
GROUP BY s.student_id, s.first_name, s.last_name
ORDER BY total_credits DESC, s.student_id;


-- Q11: UPDATE. Qiymət səhv daxil edilib: Tural Kərimovun (S102) Payız 2026-da CS101 qiyməti 65 yox, 75 olmalıdır.
UPDATE enrollments
SET grade = 75
WHERE student_id = 'S102'
  AND course_code = 'CS101'
  AND semester_id = (SELECT semester_id FROM semesters WHERE term = 'Payız' AND year = 2026);

-- yoxlama
SELECT student_id, course_code, semester_id, grade
FROM enrollments
WHERE student_id = 'S102' AND course_code = 'CS101';


-- Q12: DELETE. Kənan Məlikov (S108) Payız 2026-da PHYS210 kursundan çıxır.
DELETE FROM enrollments
WHERE student_id = 'S108'
  AND course_code = 'PHYS210'
  AND semester_id = (SELECT semester_id FROM semesters WHERE term = 'Payız' AND year = 2026);

-- yoxlama: qeydiyyat silindi, kurs isə courses cədvəlində qalır
SELECT c.course_code, c.title, COUNT(e.student_id) AS student_count
FROM courses c
LEFT JOIN enrollments e ON e.course_code = c.course_code
WHERE c.course_code = 'PHYS210'
GROUP BY c.course_code, c.title;

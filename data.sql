-- Nümunə məlumatlar (adlar və nömrələr uydurmadır)
-- schema.sql-dən sonra işlədilir

SET client_encoding = 'UTF8';

-- fayl təkrar işlədiləndə eyni açarlar xəta verməsin deyə əvvəlcə təmizləyirik
TRUNCATE enrollments, student_phones, courses, semesters, students, instructors, departments RESTART IDENTITY;


-- 1 Kompüter elmləri, 2 Riyaziyyat, 3 İqtisadiyyat, 4 Fizika, 5 Xarici dillər
INSERT INTO departments (dept_name, building) VALUES
    ('Kompüter elmləri', 'A korpusu'),
    ('Riyaziyyat', 'C korpusu'),
    ('İqtisadiyyat', 'B korpusu'),
    ('Fizika', 'D korpusu'),
    ('Xarici dillər', 'E korpusu');

INSERT INTO instructors (first_name, last_name, dept_id) VALUES
    ('Rauf', 'Həsənov', 1),       -- 1
    ('Nicat', 'İsmayılov', 1),    -- 2
    ('Lalə', 'Əliyeva', 2),       -- 3
    ('Fərid', 'Quliyev', 3),      -- 4
    ('Elvin', 'Babayev', 1),      -- 5
    ('Günay', 'Novruzova', 2),    -- 6
    ('Səbinə', 'Rzayeva', 4),     -- 7
    ('Kamran', 'Səfərov', 3),     -- 8
    ('Aynur', 'Mehdiyeva', 5);    -- 9

INSERT INTO courses (course_code, title, credits, dept_id, instructor_id) VALUES
    ('CS101', 'Proqramlaşdırmaya giriş', 4, 1, 1),
    ('CS150', 'Diskret riyaziyyat', 3, 1, 6),     -- Kompüter elmlərinin kursudur, Riyaziyyatdan Günay müəllim keçir
    ('CS205', 'Verilənlər bazası', 3, 1, 2),
    ('CS210', 'Məlumat strukturları və alqoritmlər', 4, 1, 5),
    ('CS330', 'Süni intellektə giriş', 3, 1, 5),  -- yeni açılıb, hələ heç kim yazılmayıb
    ('MATH101', 'Riyazi analiz I', 5, 2, 6),
    ('MATH201', 'Xətti cəbr', 3, 2, 3),
    ('ECON110', 'Mikroiqtisadiyyat', 3, 3, 4),
    ('ECON220', 'Makroiqtisadiyyat', 3, 3, 8),
    ('PHYS101', 'Ümumi fizika I', 4, 4, 7),
    ('PHYS210', 'Elektrik və maqnetizm', 4, 4, 7),
    ('ENG101', 'Akademik ingilis dili', 2, 5, 9);

-- 1 = Yaz 2026, 2 = Payız 2026
INSERT INTO semesters (term, year, start_date, end_date) VALUES
    ('Yaz', 2026, '2026-02-09', '2026-06-12'),
    ('Payız', 2026, '2026-09-15', '2026-12-30');


INSERT INTO students (student_id, first_name, last_name, email) VALUES
    ('S101', 'Aysel', 'Məmmədova', 'aysel@uni.edu'),
    ('S102', 'Tural', 'Kərimov', 'tural@uni.edu'),
    ('S103', 'Leyla', 'Hüseynova', 'leyla@uni.edu'),
    ('S104', 'Murad', 'Əliyev', 'murad@uni.edu'),
    ('S105', 'Nərmin', 'Qasımova', 'nermin@uni.edu'),
    ('S106', 'Elçin', 'Rəhimov', 'elcin@uni.edu'),
    ('S107', 'Zəhra', 'Abbasova', 'zehra@uni.edu'),
    ('S108', 'Kənan', 'Məlikov', 'kenan@uni.edu'),
    ('S109', 'Fidan', 'Cəfərova', 'fidan@uni.edu'),
    ('S110', 'Orxan', 'Bağırov', 'orxan@uni.edu'),
    ('S111', 'Aytən', 'Süleymanova', 'ayten@uni.edu'),
    ('S112', 'Rəşad', 'Nəsirov', 'resad@uni.edu'),
    ('S113', 'İlkin', 'Vəliyev', 'ilkin@uni.edu'),
    ('S114', 'Lamiyə', 'Musayeva', 'lamiye@uni.edu'),
    ('S115', 'Murad', 'Hüseynli', 'murad.h@uni.edu'),  -- ikinci Murad, ona görə e-poçt fərqlidir
    ('S116', 'Cavid', 'Əhmədov', 'cavid@uni.edu'),
    ('S117', 'Nigar', 'Rüstəmova', 'nigar@uni.edu'),
    ('S118', 'Toğrul', 'Sadıqov', 'togrul@uni.edu');   -- hələ heç bir kursa yazılmayıb

INSERT INTO student_phones (student_id, phone) VALUES
    ('S101', '050-111-2233'),
    ('S101', '055-444-5566'),
    ('S102', '070-222-3344'),
    ('S103', '051-333-4455'),
    ('S103', '077-666-7788'),
    ('S104', '050-234-5678'),
    ('S105', '055-321-7788'),
    ('S105', '012-441-2030'),
    ('S106', '070-555-1020'),
    ('S107', '077-210-3344'),
    ('S108', '051-778-9900'),
    ('S109', '050-909-1212'),
    ('S110', '055-600-7070'),
    ('S110', '070-600-7070'),
    ('S111', '099-123-4567'),
    ('S112', '050-777-8811'),
    ('S113', '070-313-1414'),
    ('S114', '051-246-8135'),
    ('S115', '055-135-7924'),
    ('S116', '077-484-5656'),
    ('S117', '050-622-1919'),
    ('S118', '070-818-2727');


-- Yaz 2026
INSERT INTO enrollments (student_id, course_code, semester_id, grade) VALUES
    ('S101', 'CS150', 1, 84),
    ('S101', 'ENG101', 1, 90),
    ('S102', 'MATH101', 1, 58),
    ('S102', 'CS150', 1, 71),
    ('S103', 'ECON110', 1, 82),
    ('S103', 'MATH101', 1, 88),
    ('S104', 'CS101', 1, 73),
    ('S105', 'ECON110', 1, 91),
    ('S106', 'MATH201', 1, 42),   -- kəsildi, Payızda təkrar götürür
    ('S106', 'CS101', 1, 55),
    ('S107', 'PHYS101', 1, 79),
    ('S108', 'CS101', 1, 93),
    ('S108', 'CS150', 1, 89),
    ('S109', 'ECON110', 1, 67),
    ('S110', 'PHYS101', 1, 61);

-- Payız 2026
INSERT INTO enrollments (student_id, course_code, semester_id, grade) VALUES
    ('S101', 'CS101', 2, 91),
    ('S101', 'MATH201', 2, 78),
    ('S101', 'CS205', 2, 86),
    ('S101', 'CS210', 2, 88),
    ('S102', 'CS101', 2, 65),
    ('S102', 'CS205', 2, 88),
    ('S102', 'ECON110', 2, 72),
    ('S103', 'MATH201', 2, 95),
    ('S103', 'CS205', 2, 92),
    ('S103', 'ECON220', 2, 87),
    ('S103', 'ENG101', 2, 94),
    ('S104', 'CS210', 2, 68),
    ('S104', 'CS205', 2, 74),
    ('S105', 'ECON220', 2, 90),
    ('S105', 'MATH201', 2, 81),
    ('S105', 'CS101', 2, 77),
    ('S105', 'PHYS101', 2, 70),
    ('S105', 'ENG101', 2, 88),
    ('S106', 'MATH201', 2, 67),
    ('S106', 'CS210', 2, 60),
    ('S107', 'CS101', 2, 82),
    ('S107', 'ECON110', 2, 76),
    ('S108', 'CS205', 2, 97),
    ('S108', 'CS210', 2, 95),
    ('S108', 'MATH201', 2, 90),
    ('S108', 'PHYS210', 2, 85),
    ('S110', 'MATH201', 2, 57),
    ('S110', 'CS101', 2, 62),
    ('S111', 'CS101', 2, 88),
    ('S111', 'ENG101', 2, 91),
    ('S112', 'ECON110', 2, 54),
    ('S113', 'CS150', 2, 75),
    ('S113', 'PHYS101', 2, 68),
    ('S114', 'ENG101', 2, 96),
    ('S115', 'CS101', 2, 70),
    ('S116', 'PHYS101', 2, 52),
    ('S117', 'CS205', 2, 83);

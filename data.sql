-- Sample data (all people and values are fictional)
-- Run after schema.sql

SET NAMES utf8mb4;
USE course_registration;

START TRANSACTION;

-- departments: 4 rows
INSERT INTO departments (department_id, department_name, building) VALUES
    (1, 'Kompüter elmləri', 'A korpusu'),
    (2, 'Riyaziyyat', 'C korpusu'),
    (3, 'İqtisadiyyat', 'B korpusu'),
    (4, 'Xarici dillər', 'D korpusu');

-- instructors: 7 rows
INSERT INTO instructors (instructor_id, first_name, last_name, department_id) VALUES
    (1, 'Rəşad', 'Həsənov', 1),
    (2, 'Lalə', 'Əliyeva', 2),
    (3, 'Nicat', 'İsmayılov', 1),
    (4, 'Fərid', 'Quliyev', 3),
    (5, 'Sevinc', 'Abbasova', 4),
    (6, 'Elnur', 'Məlikov', 2),
    (7, 'Günay', 'Rzayeva', 3);

-- students: 16 rows
INSERT INTO students (student_id, first_name, last_name, email) VALUES
    ('S101', 'Aysel', 'Məmmədova', 'aysel@uni.edu'),
    ('S102', 'Tural', 'Kərimov', 'tural@uni.edu'),
    ('S103', 'Leyla', 'Hüseynova', 'leyla@uni.edu'),
    ('S104', 'Anar', 'Vəliyev', 'anar@uni.edu'),
    ('S105', 'Nigar', 'Səfərova', 'nigar@uni.edu'),
    ('S106', 'Orxan', 'Babayev', 'orxan@uni.edu'),
    ('S107', 'Aytən', 'Qasımova', 'ayten@uni.edu'),
    ('S108', 'Rauf', 'Cəfərov', 'rauf@uni.edu'),
    ('S109', 'Zəhra', 'Nəbiyeva', 'zehra@uni.edu'),
    ('S110', 'Kənan', 'Əhmədov', 'kenan@uni.edu'),
    ('S111', 'Fidan', 'Mustafayeva', 'fidan@uni.edu'),
    ('S112', 'Elvin', 'Süleymanov', 'elvin@uni.edu'),
    ('S113', 'Aydan', 'İbrahimova', 'aydan@uni.edu'),
    ('S114', 'Murad', 'Allahverdiyev', 'murad@uni.edu'),
    ('S115', 'Səbinə', 'Tağıyeva', 'sebine@uni.edu'),
    ('S116', 'İlkin', 'Novruzov', 'ilkin@uni.edu');

-- student_phones: 19 rows
INSERT INTO student_phones (student_id, phone) VALUES
    ('S101', '050-111-2233'),
    ('S101', '055-444-5566'),
    ('S102', '070-222-3344'),
    ('S103', '051-333-4455'),
    ('S103', '077-666-7788'),
    ('S104', '050-214-3687'),
    ('S105', '055-318-4729'),
    ('S105', '070-905-1163'),
    ('S106', '051-427-5831'),
    ('S107', '070-536-6942'),
    ('S108', '077-645-7053'),
    ('S109', '050-754-8164'),
    ('S109', '099-812-3045'),
    ('S110', '055-863-9275'),
    ('S111', '099-972-0386'),
    ('S112', '051-183-1497'),
    ('S113', '070-294-2518'),
    ('S114', '077-305-3629'),
    ('S115', '050-416-4730');

-- courses: 11 rows
INSERT INTO courses (course_code, course_title, credits, department_id, instructor_id) VALUES
    ('CS101', 'Proqramlaşdırmaya giriş', 4, 1, 1),
    ('CS205', 'Verilənlər bazası', 3, 1, 3),
    ('CS310', 'Alqoritmlər', 5, 1, 1),
    ('CS220', 'Diskret strukturlar', 4, 1, 6),
    ('MATH201', 'Xətti cəbr', 3, 2, 2),
    ('MATH101', 'Riyazi analiz', 6, 2, 6),
    ('ECON110', 'Mikroiqtisadiyyat', 3, 3, 4),
    ('ECON210', 'Makroiqtisadiyyat', 4, 3, 7),
    ('ENG101', 'Akademik ingilis dili', 2, 4, 5),
    ('CS450', 'Süni intellekt', 5, 1, 3),
    ('ENG205', 'Texniki yazı', 2, 4, 5);

-- enrollments: 52 rows
INSERT INTO enrollments (student_id, course_code, semester, grade) VALUES
    ('S101', 'CS101', 'Payız 2026', 91),
    ('S101', 'MATH201', 'Payız 2026', 78),
    ('S101', 'CS205', 'Payız 2026', 94),
    ('S101', 'ENG101', 'Payız 2026', 88),
    ('S101', 'ECON110', 'Yaz 2026', 85),
    ('S101', 'MATH101', 'Yaz 2026', 80),
    ('S102', 'CS101', 'Payız 2026', 65),
    ('S102', 'CS205', 'Payız 2026', 88),
    ('S102', 'MATH101', 'Payız 2026', 59),
    ('S102', 'ENG101', 'Yaz 2026', 74),
    ('S103', 'MATH201', 'Payız 2026', 95),
    ('S103', 'CS101', 'Payız 2026', 89),
    ('S103', 'CS310', 'Payız 2026', 92),
    ('S103', 'ENG101', 'Payız 2026', 97),
    ('S103', 'ECON110', 'Yaz 2026', 82),
    ('S104', 'CS101', 'Payız 2026', 76),
    ('S104', 'CS205', 'Payız 2026', 81),
    ('S104', 'CS220', 'Payız 2026', 69),
    ('S104', 'MATH201', 'Payız 2026', 73),
    ('S104', 'ENG101', 'Payız 2026', 84),
    ('S105', 'CS101', 'Yaz 2026', 45),
    ('S105', 'MATH101', 'Yaz 2026', 62),
    ('S105', 'CS101', 'Payız 2026', 72),
    ('S105', 'CS205', 'Payız 2026', 77),
    ('S106', 'ECON110', 'Payız 2026', 68),
    ('S106', 'ECON210', 'Payız 2026', 71),
    ('S106', 'ENG101', 'Payız 2026', 80),
    ('S106', 'MATH201', 'Yaz 2026', 55),
    ('S107', 'CS101', 'Payız 2026', 98),
    ('S107', 'CS310', 'Payız 2026', 90),
    ('S107', 'CS220', 'Payız 2026', 93),
    ('S107', 'MATH201', 'Payız 2026', 96),
    ('S108', 'ECON110', 'Payız 2026', 57),
    ('S108', 'ECON210', 'Payız 2026', 63),
    ('S108', 'ENG101', 'Payız 2026', 70),
    ('S108', 'MATH101', 'Yaz 2026', 51),
    ('S109', 'CS205', 'Payız 2026', 86),
    ('S109', 'CS310', 'Payız 2026', 79),
    ('S109', 'CS101', 'Yaz 2026', 83),
    ('S110', 'ECON210', 'Payız 2026', 92),
    ('S110', 'MATH201', 'Payız 2026', 87),
    ('S110', 'ECON110', 'Yaz 2026', 90),
    ('S111', 'ENG101', 'Payız 2026', 66),
    ('S111', 'CS101', 'Payız 2026', 58),
    ('S111', 'ECON110', 'Yaz 2026', 61),
    ('S112', 'MATH101', 'Payız 2026', 74),
    ('S112', 'CS220', 'Payız 2026', 82),
    ('S113', 'ENG101', 'Yaz 2026', 93),
    ('S113', 'CS101', 'Yaz 2026', 87),
    ('S113', 'CS205', 'Payız 2026', 91),
    ('S114', 'ECON110', 'Payız 2026', 49),
    ('S114', 'MATH201', 'Payız 2026', 64);

COMMIT;

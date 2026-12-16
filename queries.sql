-- Student Course Registration Database - Queries Q1-Q12
-- Run after schema.sql and data.sql

SET NAMES utf8mb4;
USE course_registration;

-- Q1: Bütün tələbələri ada görə sıralayın (A -> Z).
SELECT student_id, first_name, last_name, email
FROM students
ORDER BY first_name, last_name;

-- Q2: Krediti 4 və daha çox olan bütün kursları göstərin.
SELECT course_code, course_title, credits
FROM courses
WHERE credits >= 4
ORDER BY credits DESC, course_code;

-- Q3: Adı verilmiş hərflə ('A') başlayan tələbələri tapın (LIKE).
SELECT student_id, first_name, last_name
FROM students
WHERE first_name LIKE 'A%'
ORDER BY first_name;

-- Q4: Hər qeydiyyatı tələbənin adı, kursun adı, semestr və qiymətlə birlikdə göstərin.
SELECT s.first_name, s.last_name, c.course_title, e.semester, e.grade
FROM enrollments AS e
INNER JOIN students AS s ON s.student_id = e.student_id
INNER JOIN courses  AS c ON c.course_code = e.course_code
ORDER BY s.student_id, e.semester, c.course_title;

-- Q5: Hər kursu müəllimin adı və fakültənin adı ilə birlikdə göstərin.
SELECT c.course_code,
       c.course_title,
       CONCAT(i.first_name, ' ', i.last_name) AS instructor_name,
       d.department_name
FROM courses AS c
INNER JOIN instructors AS i ON i.instructor_id = c.instructor_id
INNER JOIN departments AS d ON d.department_id = c.department_id
ORDER BY c.course_code;

-- Q6: Hər kursdakı tələbələrin sayını göstərin, 0 tələbəsi olan kurslar da daxil olmaqla.
-- DISTINCT: kursu təkrar götürən tələbə yalnız bir dəfə sayılır.
SELECT c.course_code,
       c.course_title,
       COUNT(DISTINCT e.student_id) AS student_count
FROM courses AS c
LEFT JOIN enrollments AS e ON e.course_code = c.course_code
GROUP BY c.course_code, c.course_title
ORDER BY student_count DESC, c.course_code;

-- Q7: Hər kursun orta qiymətini göstərin, yalnız ən azı 3 tələbəsi olan kurslar üçün.
SELECT c.course_code,
       c.course_title,
       COUNT(DISTINCT e.student_id) AS student_count,
       ROUND(AVG(e.grade), 2)       AS average_grade
FROM courses AS c
INNER JOIN enrollments AS e ON e.course_code = c.course_code
GROUP BY c.course_code, c.course_title
HAVING COUNT(DISTINCT e.student_id) >= 3
ORDER BY average_grade DESC;

-- Q8: Payız 2026 semestrində 3-dən çox kurs götürən tələbələri tapın.
SELECT s.student_id, s.first_name, s.last_name, COUNT(*) AS course_count
FROM students AS s
INNER JOIN enrollments AS e ON e.student_id = s.student_id
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.first_name, s.last_name
HAVING COUNT(*) > 3
ORDER BY course_count DESC, s.student_id;

-- Q9: Orta qiyməti bütün tələbələrin orta qiymətindən yüksək olan tələbələri tapın (alt sorğu).
SELECT s.student_id, s.first_name, s.last_name,
       ROUND(AVG(e.grade), 2) AS student_average
FROM students AS s
INNER JOIN enrollments AS e ON e.student_id = s.student_id
GROUP BY s.student_id, s.first_name, s.last_name
HAVING AVG(e.grade) > (SELECT AVG(grade) FROM enrollments)
ORDER BY student_average DESC;

-- Q10: Hər tələbənin Payız 2026 semestrində götürdüyü ümumi krediti çoxdan aza doğru göstərin.
-- Semestr şərti ON hissəsindədir ki, 0 kreditli tələbələr də nəticədə qalsın.
SELECT s.student_id, s.first_name, s.last_name,
       COALESCE(SUM(c.credits), 0) AS total_credits
FROM students AS s
LEFT JOIN enrollments AS e
       ON e.student_id = s.student_id
      AND e.semester = 'Payız 2026'
LEFT JOIN courses AS c ON c.course_code = e.course_code
GROUP BY s.student_id, s.first_name, s.last_name
ORDER BY total_credits DESC, s.student_id;

-- Q11: UPDATE: qiymət səhv daxil edilib - bir tələbənin bir kursdakı qiymətini dəyişin.
-- Əvvəl:
SELECT * FROM enrollments
WHERE student_id = 'S102' AND course_code = 'CS101' AND semester = 'Payız 2026';

UPDATE enrollments
SET grade = 70
WHERE student_id = 'S102' AND course_code = 'CS101' AND semester = 'Payız 2026';

-- Sonra:
SELECT * FROM enrollments
WHERE student_id = 'S102' AND course_code = 'CS101' AND semester = 'Payız 2026';

-- Q12: DELETE: tələbə kursdan çıxır - həmin bir qeydiyyatı silin.
-- Əvvəl (1 sətir):
SELECT * FROM enrollments
WHERE student_id = 'S108' AND course_code = 'ENG101' AND semester = 'Payız 2026';

DELETE FROM enrollments
WHERE student_id = 'S108' AND course_code = 'ENG101' AND semester = 'Payız 2026';

-- Sonra (S108-in Payız 2026 üzrə qalan qeydiyyatları):
SELECT * FROM enrollments
WHERE student_id = 'S108' AND semester = 'Payız 2026';

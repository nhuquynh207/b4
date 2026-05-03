-- 1
SELECT *
FROM students
WHERE date_of_birth > (
    SELECT date_of_birth
    FROM students
    WHERE student_code = 'SV001'
);
-- 2
SELECT s.full_name, s.student_code, e.score
FROM students s
JOIN enrollments e ON s.id = e.student_id
JOIN courses c ON e.course_id = c.id
WHERE c.course_name = 'Tiếng Anh Giao Tiếp'
AND e.score = (
    SELECT MAX(e2.score)
    FROM enrollments e2
    JOIN courses c2 ON e2.course_id = c2.id
    WHERE c2.course_name = 'Tiếng Anh Giao Tiếp'
);
-- 3
SELECT *
FROM students
WHERE id NOT IN (
    SELECT student_id
    FROM enrollments
);

-- 4
DELETE FROM enrollments
WHERE course_id = (
    SELECT id FROM courses WHERE course_name = 'Triết học'
);
DELETE FROM courses
WHERE course_name = 'Triết học';
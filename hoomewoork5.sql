DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS courses CASCADE;

CREATE TABLE IF NOT EXISTS courses(
	id SERIAL PRIMARY KEY,
	name VARCHAR(50),
	teacher VARCHAR(50)
);


CREATE TABLE IF NOT EXISTS students(
	id SERIAL PRIMARY KEY,
	full_name VARCHAR(100),
	age INTEGER,
	score INTEGER,
	course_id INTEGER REFERENCES courses(id)
);

INSERT INTO courses(name, teacher) VALUES
	('Python', 'Aliyev'),
	('Frontent', 'Karimova'),
	('Backend', 'Usmonov');

INSERT INTO students(full_name, age, score, course_id) VALUES
	('Anvar Ravshanov', 16, 85, 1),
	('Davron Dustov', 17, 90, 1),
	('Ravshan Umarov', 16, 75, 2),
	('Usmon Umarov', 18, 88, 2),
	('Akmal Jamshidov', 17, NULL, 3),
	('Jasur Tursunov', 19, 92, NULL);
	
SELECT * FROM students;

SELECT
	full_name as ismi_familiya,
	score as ball
FROM students;

SELECT * FROM students WHERE age > 16 ORDER BY score DESC;

SELECT * FROM students WHERE score IS NOT NULL ORDER BY score DESC LIMIT 3;

SELECT * FROM students
WHERE score IS NOT NULL 
ORDER BY score DESC
OFFSET 1
LIMIT 2;

SELECT * FROM students
FETCH FIRST 2 ROWS ONLY;

SELECT * FROM students WHERE course_id IN (1, 3);

SELECT * FROM students WHERE score BETWEEN 80 AND 90 ORDER BY score;

SELECT * FROM students WHERE full_name LIKE 'A%';

SELECT * FROM students WHERE score IS NULL;

SELECT course_id, COUNT(*) AS students_count
FROM students
GROUP BY course_id;


SELECT course_id, COUNT(*) AS students_count FROM students
GROUP BY course_id
HAVING COUNT(*) >= 2;

SELECT 
	students.full_name AS oquvchi_ismi,
	courses.name AS kurs_nomi
FROM students
JOIN courses ON students.course_id = courses.id;

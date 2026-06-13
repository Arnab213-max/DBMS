-- 1.. Create table student
CREATE TABLE student (
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    age INT NOT NULL CHECK (age < 20),
    mobile VARCHAR(15) UNIQUE NOT NULL,
    address VARCHAR(100) DEFAULT 'ktm'
);

-- 2.Create table stud
CREATE TABLE stud (
    sid INT PRIMARY KEY,
    id INT,
    fee_pay DECIMAL(10,2),
    fee_due DECIMAL(10,2),
    FOREIGN KEY (id) REFERENCES student(id)
);
-- 3.Add new column gender to student
ALTER TABLE student 
ADD COLUMN gender VARCHAR(10) NOT NULL DEFAULT 'male';
-- 4.Insert 5 records (1st invalid → violates age < 20)
--  Invalid: age 25 violates CHECK (age < 20)
INSERT INTO student (id, name, age, mobile, address, gender)
VALUES (1, 'InvalidUser', 25, '9800000001', 'lalitpur', 'male');

--  Valid records
INSERT INTO student (id, name, age, mobile, address, gender)
VALUES 
(2, 'Ram', 19, '9812345670', 'ktm', 'male'),
(3, 'Sita', 18, '9812345671', 'lalitpur', 'female'),
(4, 'Hari', 17, '9812345672', 'ktm', 'male'),
(5, 'Gita', 19, '9812345673', 'bhaktapur', 'female'),
(6, 'Raj', 16, '9812345674', 'ktm', 'male');

-- Insert into stud table
INSERT INTO stud (sid, id, fee_pay, fee_due) VALUES
(1, 2, 5000, 1000),
(2, 3, 6000, 500),
(3, 4, 5500, 800),
(4, 5, 7000, 200),
(5, 6, 4800, 1200);

-- 5.  Display all table info
SELECT * FROM student;
SELECT * FROM stud;
-- 6.Display distinct name
SELECT DISTINCT name FROM student;
-- 7. Select name and id of ‘ram’
SELECT name, id FROM student WHERE LOWER(name) = 'ram';
-- 8.Select info where id > 5
SELECT * FROM student WHERE id > 5;
-- 9. Select info where name = ‘ram’ and address = ‘ktm’
SELECT * FROM student WHERE LOWER(name) = 'ram' AND address = 'ktm';
-- 10. . Display name starting with R only
SELECT name FROM student WHERE name LIKE 'R%';
-- 11.Display info of male
SELECT * FROM student WHERE gender = 'male';
-- 12.Display info of female
SELECT * FROM student WHERE gender ='female';
-- 13.Display name which last letter is e
SELECT name FROM student WHERE name LIKE '%e';
-- 14. Display name and age whose age is 19
SELECT name, age FROM student WHERE age = 19;
-- 15. Display info of student whose mobile no. has 0 at the end
SELECT * FROM student WHERE mobile LIKE '%0';
-- 16.Display distinct age
SELECT DISTINCT age FROM student;
-- 17. Display age between 15 and 20
SELECT age FROM student WHERE age BETWEEN 15 AND 20;
-- 18. Display student information whose address starts with k and ends with u
SELECT * FROM student WHERE address LIKE 'k%u';
-- 19.  Display student information whose address ends with u, n, a
SELECT * FROM student WHERE address LIKE '%u' 
   OR address LIKE '%n' 
   OR address LIKE '%a';
--20. Display student information whose name does NOT start with a, c, d
SELECT * FROM student WHERE name NOT LIKE 'a%' 
   AND name NOT LIKE 'c%' 
   AND name NOT LIKE 'd%';
--  21. Add new column marks and add check constraint marks > 50
ALTER TABLE student ADD COLUMN marks INT;
ALTER TABLE student ADD CONSTRAINT chk_marks CHECK (marks > 50);
-- 22. Create new table teacher
CREATE TABLE teacher (
    tid INT,
    tname VARCHAR(50),
    taddress VARCHAR(100),
    tgender VARCHAR(10),
    tage INT
);
-- 23. Add constraints to teacher
ALTER TABLE teacher ADD PRIMARY KEY (tid);
ALTER TABLE teacher ADD CONSTRAINT unique_tname UNIQUE (tname);
ALTER TABLE teacher ADD CONSTRAINT check_tgender CHECK (tgender IN ('male', 'female'));
ALTER TABLE teacher ALTER COLUMN taddress SET DEFAULT 'ktm';
-- 24.Drop primary key
ALTER TABLE teacher DROP PRIMARY KEY;
-- 25.Drop foreign key (from stud table)
ALTER TABLE stud DROP FOREIGN KEY stud_ibfk_1;
-- 26.Drop check constraint (from student table)
ALTER TABLE student DROP CONSTRAINT chk_marks;
-- 27. Drop unique constraint (from teacher table)
ALTER TABLE teacher DROP INDEX unique_tname;
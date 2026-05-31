CREATE TABLE department (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE employee (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    department_id INT REFERENCES department(id),
    salary NUMERIC(10, 2)
);

INSERT INTO department (name)
VALUES
    ('IT'),
    ('HR'),
    ('Finance'),
    ('Marketing'),
    ('Sales');

INSERT INTO employee (full_name, department_id, salary)
VALUES
    ('Nguyễn Văn An', 1, 15000000),
    ('Trần Thị Mai', 1, 12000000),
    ('Lê Quốc Cường', 2, 9000000),
    ('Phạm Minh Anh', 3, 11000000),
    ('Đỗ Đức Huy', 3, 13000000),
    ('Bùi Thị Lan', 4, 8000000);

SELECT e.id, e.full_name, d.name AS department_name
FROM employee e
INNER JOIN department d ON e.department_id = d.id;

SELECT d.name AS department_name, AVG(e.salary) AS avg_salary
FROM department d
INNER JOIN employee e ON d.id = e.department_id
GROUP BY d.id, d.name;

SELECT d.name AS department_name, AVG(e.salary) AS avg_salary
FROM department d
INNER JOIN employee e ON d.id = e.department_id
GROUP BY d.id, d.name
HAVING AVG(e.salary) > 10000000;

SELECT d.id, d.name AS department_name
FROM department d
LEFT JOIN employee e ON d.id = e.department_id
WHERE e.id IS NULL;


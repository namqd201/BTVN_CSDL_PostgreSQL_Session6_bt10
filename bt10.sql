
-- 1. ALIAS: Hiển thị danh sách nhân viên gồm: Tên nhân viên, Phòng ban, Lương

SELECT
    e.emp_name AS "Tên nhân viên",
    d.dept_name AS "Phòng ban",
    e.salary AS "Lương"
FROM
    employees e
INNER JOIN
    departments d ON e.dept_id = d.dept_id;


-- 2. Aggregate Functions: Tính các thông số tổng hợp toàn công ty
SELECT
    SUM(salary) AS "Tổng quỹ lương toàn công ty",
    AVG(salary) AS "Mức lương trung bình",
    MAX(salary) AS "Lương cao nhất",
    MIN(salary) AS "Lương thấp nhất",
    COUNT(emp_id) AS "Số nhân viên"
FROM
    employees;


-- 3. GROUP BY / HAVING:
-- a. Tính mức lương trung bình của từng phòng ban
SELECT
    d.dept_name AS department_name,
    AVG(e.salary) AS avg_salary
FROM
    employees e
INNER JOIN
    departments d ON e.dept_id = d.dept_id
GROUP BY
    d.dept_name
ORDER BY
    avg_salary DESC;

-- b. Chỉ hiển thị những phòng ban có lương trung bình > 15.000.000
SELECT
    d.dept_name AS department_name,
    AVG(e.salary) AS avg_salary
FROM
    employees e
INNER JOIN
    departments d ON e.dept_id = d.dept_id
GROUP BY
    d.dept_name
HAVING
    AVG(e.salary) > 15000000.00;


-- 4. JOIN: Liệt kê danh sách dự án (project) cùng với phòng ban phụ trách và nhân viên thuộc phòng ban đó
SELECT
    p.project_name AS "Tên dự án",
    d.dept_name AS "Phòng ban phụ trách",
    e.emp_name AS "Nhân viên thuộc phòng"
FROM
    projects p
INNER JOIN
    departments d ON p.dept_id = d.dept_id
LEFT JOIN -- Sử dụng LEFT JOIN để liệt kê cả các dự án mà phòng ban phụ trách chưa có nhân viên
    employees e ON d.dept_id = e.dept_id
ORDER BY
    p.project_name, e.emp_name;


-- 5. Subquery: Tìm nhân viên có lương cao nhất trong mỗi phòng ban
-- Gợi ý: Subquery lồng trong WHERE salary = (SELECT MAX(...))
SELECT
    e.emp_name,
    d.dept_name,
    e.salary
FROM
    employees e
INNER JOIN
    departments d ON e.dept_id = d.dept_id
WHERE
    (e.dept_id, e.salary) IN ( -- Cần kết hợp cả dept_id và salary để tìm nhân viên chính xác
        SELECT
            dept_id,
            MAX(salary)
        FROM
            employees
        GROUP BY
            dept_id
    )
ORDER BY
    e.salary DESC;


-- 6. UNION và INTERSECT:
-- a. UNION: Liệt kê danh sách TẤT CẢ các phòng ban có nhân viên HOẶC có dự án
SELECT dept_name FROM departments d WHERE d.dept_id IN (SELECT DISTINCT dept_id FROM employees)
UNION
SELECT dept_name FROM departments d WHERE d.dept_id IN (SELECT DISTINCT dept_id FROM projects);

-- b. INTERSECT: Liệt kê các phòng ban VỪA có nhân viên VỪA có dự án
SELECT dept_name FROM departments d WHERE d.dept_id IN (SELECT DISTINCT dept_id FROM employees)
INTERSECT
SELECT dept_name FROM departments d WHERE d.dept_id IN (SELECT DISTINCT dept_id FROM projects);
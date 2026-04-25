CREATE DATABASE PROFIT_MANAGEMENT;
USE PROFIT_MANAGEMENT;


CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    student_id INT,
    amount INT,
    payment_date DATE
);

INSERT INTO Payments (payment_id, student_id, amount, payment_date) VALUES
(1, 1, 3000000, '2024-01-10'),
(2, 1, 4000000, '2024-02-15'),
(3, 1, 5000000, '2024-03-20'),  

(4, 2, 2000000, '2024-01-12'),
(5, 2, 3000000, '2024-02-18'), 

(6, 3, 7000000, '2024-01-25'),
(7, 3, 5000000, '2024-02-28'),  

(8, 4, 1000000, '2024-03-05'),  

(9, 5, 6000000, '2024-01-30'),
(10, 5, 5000000, '2024-02-20'); 

INSERT INTO Students (student_id, name) VALUES
(1, 'An'),
(2, 'Bình'),
(3, 'Chi'),
(4, 'Dũng'),
(5, 'Hà');


SELECT SUM(total_spent) AS TOTAL_SPENT_STUDENTS
FROM (
	SELECT student_id, SUM(amount) as total_spent
	FROM Payments
	GROUP BY student_id
	HAVING SUM(amount) > 100000000
) Student_Payment ;

-- Lỗi Syntax: "Every derived table must have its own alias" => Trong FROM yêu cầu bảng cần có tính xác thực nên cần phải đặt tên ALIAS.
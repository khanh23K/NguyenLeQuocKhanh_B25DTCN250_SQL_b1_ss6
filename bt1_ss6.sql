create database ss6;
use ss6;

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    city VARCHAR(50),
    total_price DECIMAL(10,2),
    status VARCHAR(20)
);
SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED' AND SUM(total_price) > 0
GROUP BY city;

-- WHERE chạy trước GROUP BY
-- Lúc này dữ liệu chưa được nhóm, nên chưa thể tính SUM()
-- where ko thể dùng SUM l

SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED' 
GROUP BY city
having SUM(total_price) > 0;
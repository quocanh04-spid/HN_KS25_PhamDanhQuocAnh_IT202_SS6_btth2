create database btth;
use btth;

CREATE TABLE Users (
id INT, 
name NVARCHAR(50)
);
CREATE TABLE Hotels (
id INT,
 star_rating INT
);
CREATE TABLE Bookings (
user_id INT, 
hotel_id INT, 
total_price DECIMAL(18,2), 
status NVARCHAR(20)
);

INSERT INTO Users VALUES (1, 'Anh Tuấn'), (2, 'Chị Lan');
INSERT INTO Hotels VALUES (101, 5), (102, 4), (103, 5);

INSERT INTO Bookings VALUES 
(1, 101, 40000000, 'COMPLETED'), 
(1, 103, 20000000, 'COMPLETED'), 
(1, 102, 20000000, 'COMPLETED'),
(2, 101, 90000000, 'COMPLETED'),
(2, 101, -10000000, 'COMPLETED'), 
(2, 103, 100000000, 'CANCELLED');
-- group by theo cặp thông tin để phân loại 2 tiêu chí 	 
select
	u.name as "Tên khách hàng",
    h.Star_Rating as "Hạng khách hàng (sao)",
    sum(b.total_price) as "Tổng chi tiêu (VNĐ)" 
from bookings b
join Users u on b.user_id = u.id
join Hotels h on b.hotel_id = h.id
-- xử lý dữ liệu rác ở where vì lọc ngay từ đầu và gom nhóm nhanh hơn nêu mà dùng having còn tốn thêm tính sum 
where 
	b.status = 'COMPLETED'
    and b.total_price >	0
group by u.id ,u.name,h.Star_Rating
having sum(b.total_price) > 50000000
order by h.Star_Rating desc,
sum(b.total_price) desc;


























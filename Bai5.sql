CREATE TABLE USERS(
	user_id int primary key auto_increment,
    full_name varchar(100),
    total_orders int
);
INSERT INTO USERS(full_name, total_orders) 
VALUES
('Nguyễn Kim Cương', 600),
('Trần Thị Vàng', 250),
('Lê Văn Bạc', 50),
('Phạm Khách Mới', NULL);
SELECT 
    full_name AS Ten_Khach_Hang, 
    IF(IFNULL(total_orders, 0) > 500, 'Kim Cương', 
        IF(IFNULL(total_orders, 0) >= 100, 'Vàng', 'Bạc')
    ) AS Xep_Hang

FROM Users;
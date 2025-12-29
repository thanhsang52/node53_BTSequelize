CREATE DATABASE app_food
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE app_food;


CREATE TABLE `user` (
  user_id    INT AUTO_INCREMENT PRIMARY KEY,
  full_name  VARCHAR(100),
  email      VARCHAR(100) UNIQUE,
  `password` VARCHAR(100)
);
CREATE TABLE restaurant (
  res_id   INT AUTO_INCREMENT PRIMARY KEY,
  res_name VARCHAR(100),
  image    VARCHAR(255),
  `desc`   VARCHAR(255)
);
CREATE TABLE food_type (
  type_id   INT AUTO_INCREMENT PRIMARY KEY,
  type_name VARCHAR(100)
);
CREATE TABLE food (
  food_id  INT AUTO_INCREMENT PRIMARY KEY,
  food_name VARCHAR(100),
  image     VARCHAR(255),
  price     DECIMAL(10,2),
  `desc`    VARCHAR(255),
  type_id   INT,
  CONSTRAINT fk_food_type
    FOREIGN KEY (type_id) REFERENCES food_type(type_id)
);
CREATE TABLE sub_food (
  sub_id    INT AUTO_INCREMENT PRIMARY KEY,
  sub_name  VARCHAR(100),
  sub_price DECIMAL(10,2),
  food_id   INT,
  CONSTRAINT fk_sub_food_food
    FOREIGN KEY (food_id) REFERENCES food(food_id)
);
CREATE TABLE `order` (
  user_id    INT,
  food_id    INT,
  amount     INT,
  code       VARCHAR(50),
  arr_sub_id VARCHAR(255),
  CONSTRAINT fk_order_user
    FOREIGN KEY (user_id) REFERENCES `user`(user_id),
  CONSTRAINT fk_order_food
    FOREIGN KEY (food_id) REFERENCES food(food_id)
);
CREATE TABLE like_res (
  user_id   INT,
  res_id    INT,
  date_like DATETIME,
  CONSTRAINT fk_like_user
    FOREIGN KEY (user_id) REFERENCES `user`(user_id),
  CONSTRAINT fk_like_res
    FOREIGN KEY (res_id) REFERENCES restaurant(res_id)
);
CREATE TABLE rate_res (
  user_id   INT,
  res_id    INT,
  amount    INT,
  date_rate DATETIME,
  CONSTRAINT fk_rate_user
    FOREIGN KEY (user_id) REFERENCES `user`(user_id),
  CONSTRAINT fk_rate_res
    FOREIGN KEY (res_id) REFERENCES restaurant(res_id)
);
-- user
INSERT INTO `user` (full_name, email, `password`) VALUES
('Nguyen A', 'a@gmail.com', '123'),
('Tran B',   'b@gmail.com', '123'),
('Le C',     'c@gmail.com', '123'),
('Pham D',   'd@gmail.com', '123'),
('Vu E',     'e@gmail.com', '123'),
('Ho F',     'f@gmail.com', '123');

-- restaurant
INSERT INTO restaurant (res_name, image, `desc`) VALUES
('Nha hang 1', 'img1.jpg', 'Mo ta 1'),
('Nha hang 2', 'img2.jpg', 'Mo ta 2'),
('Nha hang 3', 'img3.jpg', 'Mo ta 3');

-- food_type
INSERT INTO food_type (type_name) VALUES
('Mon chinh'), ('Trang mieng');

-- food
INSERT INTO food (food_name, image, price, `desc`, type_id) VALUES
('Com ga',  'comga.jpg', 45000, 'Com ga ngon', 1),
('Lau bo',  'laubo.jpg', 120000, 'Lau bo',     1),
('Kem dua', 'kemdua.jpg', 30000, 'Kem dua',    2);

-- sub_food
INSERT INTO sub_food (sub_name, sub_price, food_id) VALUES
('Them trung', 5000, 1),
('Them pho mai', 7000, 1),
('Them rau', 4000, 2);

-- order
INSERT INTO `order` (user_id, food_id, amount, code, arr_sub_id) VALUES
(1, 1, 2, 'ORD001', '1,2'),
(1, 2, 1, 'ORD002', ''),
(2, 1, 1, 'ORD003', '1'),
(3, 3, 3, 'ORD004', ''),
(3, 1, 1, 'ORD005', ''),
(4, 2, 2, 'ORD006', '');

-- like_res
INSERT INTO like_res (user_id, res_id, date_like) VALUES
(1,1,NOW()),(1,2,NOW()),(1,3,NOW()),
(2,1,NOW()),(2,2,NOW()),
(3,1,NOW()),
(4,2,NOW()),(4,3,NOW()),
(5,1,NOW());

-- rate_res
INSERT INTO rate_res (user_id, res_id, amount, date_rate) VALUES
(1,1,5,NOW()),
(2,1,4,NOW()),
(3,2,3,NOW());
-- Tìm 5 người đã like nhà hàng nhiều nhất
SELECT 
    u.user_id,
    u.full_name,
    COUNT(*) AS total_like
FROM `user` u
JOIN like_res lr ON u.user_id = lr.user_id
GROUP BY u.user_id, u.full_name
ORDER BY total_like DESC
LIMIT 5;

-- Tìm 2 nhà hàng có lượt like nhiều nhất
SELECT 
    r.res_id,
    r.res_name,
    COUNT(*) AS total_like
FROM restaurant r
JOIN like_res lr ON r.res_id = lr.res_id
GROUP BY r.res_id, r.res_name
ORDER BY total_like DESC
LIMIT 2;
-- Tìm người đã đặt hàng nhiều nhất
SELECT 
    u.user_id,
    u.full_name,
    SUM(o.amount) AS total_amount
FROM `user` u
JOIN `order` o ON u.user_id = o.user_id
GROUP BY u.user_id, u.full_name
ORDER BY total_amount DESC
LIMIT 1;
-- Tìm người dùng không hoạt động trong hệ thống
SELECT 
    u.user_id,
    u.full_name,
    u.email
FROM `user` u
LEFT JOIN `order`   o  ON u.user_id = o.user_id
LEFT JOIN like_res  l  ON u.user_id = l.user_id
LEFT JOIN rate_res  rr ON u.user_id = rr.user_id
WHERE o.user_id  IS NULL
  AND l.user_id  IS NULL
  AND rr.user_id IS NULL;

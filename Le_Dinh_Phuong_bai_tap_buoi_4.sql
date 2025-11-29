CREATE DATABASE IF NOT EXISTS `bai_tap_buoi_4_restaurant`;
USE `bai_tap_buoi_4_restaurant`;

CREATE TABLE 
	IF NOT EXISTS `user` (
		`user_id` INT PRIMARY KEY AUTO_INCREMENT,
		`full_name` VARCHAR(255),
		`email` VARCHAR(255),
		`password` VARCHAR(255),
		--
		`createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
		`isDeleted` TINYINT (1) NOT NULL DEFAULT 0,
		`updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
	);

CREATE TABLE 
	IF NOT EXISTS `restaurant` (
		`res_id` INT PRIMARY KEY AUTO_INCREMENT,
		`res_name` VARCHAR(255),
		`image` VARCHAR(255),
		`desc` VARCHAR(255),
		--
		`createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
		`isDeleted` TINYINT (1) NOT NULL DEFAULT 0,
		`updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
	);

CREATE TABLE 
	IF NOT EXISTS `food_type` (
		`type_id` INT PRIMARY KEY AUTO_INCREMENT,
		`type_name` VARCHAR(255),
		--
		`createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
		`isDeleted` TINYINT (1) NOT NULL DEFAULT 0,
		`updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
	);

CREATE TABLE 
	IF NOT EXISTS `rate_res` (
		`user_id` INT,
		`res_id` INT,
		FOREIGN KEY (`user_id`) REFERENCES `user`(`user_id`),
		FOREIGN KEY (`res_id`) REFERENCES `restaurant`(`res_id`),
		`amount` INT,
		`date_rate` DATETIME,
		--
		`createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
		`isDeleted` TINYINT (1) NOT NULL DEFAULT 0,
		`updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
	);

ALTER TABLE `rate_res` ADD COLUMN `id` INT PRIMARY KEY AUTO_INCREMENT;


CREATE TABLE 
	IF NOT EXISTS `like_res` (
		`user_id` INT,
		`res_id` INT,
		FOREIGN KEY (`user_id`) REFERENCES `user`(`user_id`),
		FOREIGN KEY (`res_id`) REFERENCES `restaurant`(`res_id`),
		`date_like` DATETIME,
		--
		`createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
		`isDeleted` TINYINT (1) NOT NULL DEFAULT 0,
		`updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
	);

ALTER TABLE `like_res` ADD COLUMN `id` INT PRIMARY KEY AUTO_INCREMENT;

CREATE TABLE 
	IF NOT EXISTS `food` (
		`food_id` INT PRIMARY KEY AUTO_INCREMENT,
		`food_name` VARCHAR(255),
		`image` VARCHAR(255),
		`price` FLOAT,
		`desc` VARCHAR(255),
		`type_id` INT,
		FOREIGN KEY (`type_id`) REFERENCES `food_type`(`type_id`),
		--
		`createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
		`isDeleted` TINYINT (1) NOT NULL DEFAULT 0,
		`updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
	);

CREATE TABLE 
	IF NOT EXISTS `order` (
		`id` INT PRIMARY KEY AUTO_INCREMENT,
		`user_id` INT,
		FOREIGN KEY (`user_id`) REFERENCES `user`(`user_id`),
		`food_id` INT,
		FOREIGN KEY (`food_id`) REFERENCES `food`(`food_id`),
		`amount` INT,
		`code` VARCHAR(255),
		`arr_sub_id` VARCHAR(255)
	);

ALTER TABLE `order`
ADD COLUMN `createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
ADD COLUMN `isDeleted` TINYINT (1) NOT NULL DEFAULT 0,
ADD COLUMN `updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP

CREATE TABLE 
	IF NOT EXISTS `sub_food` (
		`sub_id` INT PRIMARY KEY AUTO_INCREMENT,
		`sub_name` VARCHAR(255),
		`sub_price` FLOAT,
		`food_id` INT,
		FOREIGN KEY (`food_id`) REFERENCES `food`(`food_id`),
		--
		`createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
		`isDeleted` TINYINT (1) NOT NULL DEFAULT 0,
		`updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
	);

-- Insert data for user table -------------------
INSERT INTO `user` (`full_name`, `email`, `password`)
VALUES
-- User 1: Quản trị viên (Admin)
('Nguyễn Văn An', 'an.nguyen@company.com', SHA2('An@123', 256)),
-- User 2: Quản lý (Manager)
('Trần Thị Bình', 'binh.tran@company.com', SHA2('Binh1234', 256)),
-- User 3: Nhân viên Kinh doanh (Sales)
('Lê Hoàng Chung', 'chung.le@company.com', SHA2('ChungLePass', 256)),
-- User 4: Nhân viên Kỹ thuật (Tech)
('Phạm Quang Dũng', 'dung.pham@company.com', SHA2('DungPQ!@#', 256)),
-- User 5: Nhân viên Kế toán (Accounting)
('Võ Thị Ánh', 'anh.vo@company.com', SHA2('VoAnh123', 256)),
-- User 6: Nhân viên mới (New Hire)
('Hoàng Minh Phát', 'phat.hoang@company.com', SHA2('PhatHM$$', 256)),
-- User 7: Nhân viên đã bị xóa logic (isDeleted=1)
('Đặng Thanh Tú', 'tu.dang@company.com', SHA2('TuDT@456', 256)),
-- User 8: Nhân viên Marketing
('Bùi Thúy Hằng', 'hang.bui@company.com', SHA2('HangBu123', 256)),
-- User 9: Trợ lý
('Mai Văn Khoa', 'khoa.mai@company.com', SHA2('KhoaMaiPass', 256)),
-- User 10: Giám đốc
('Ngô Thanh Loan', 'loan.ngo@company.com', SHA2('LoanNgo10!', 256));

SELECT * FROM `user`

-- Insert data for restaurant table -------------------
INSERT INTO `restaurant` (`res_name`, `image`, `desc`)
VALUES
-- Nhà hàng 1: Phổ biến, ẩm thực Việt
('Phở Gia Truyền 45', 'img/pho_gia_truyen.jpg', 'Chuyên các món phở bò tái, nạm, gầu đậm vị truyền thống Hà Nội.'),
-- Nhà hàng 2: Cao cấp, ẩm thực Âu
('The French Touch', 'img/french_touch.png', 'Nhà hàng fine-dining Pháp, phục vụ rượu vang và món bò nướng kiểu Âu.'),
-- Nhà hàng 3: Phong cách Nhật Bản
('Sushi Koi', 'img/sushi_koi.png', 'Sushi, sashimi tươi ngon và các món nướng Teppanyaki đặc trưng Nhật Bản.'),
-- Nhà hàng 4: Món ăn nhanh (Fast food)
('Burger Express', 'img/burger_express.jpg', 'Cung cấp các loại burger, khoai tây chiên và đồ uống có gas nhanh chóng.'),
-- Nhà hàng 5: Món chay
('Thiên An Vegetarian', 'img/thien_an_chay.png', 'Thực đơn chay đa dạng, tốt cho sức khỏe, không gian yên tĩnh và thanh tịnh.'),
-- Nhà hàng 6: Đặc sản hải sản
('Hải Sản Vịnh Xanh', 'img/hai_san_vinh_xanh.jpg', 'Hải sản tươi sống, chế biến tại chỗ, thích hợp cho tiệc gia đình.'),
-- Nhà hàng 7: Quán cà phê/Ăn nhẹ
('Coffee & Dessert Corner', 'img/coffee_corner.jpg', 'Phục vụ cà phê, trà sữa, bánh ngọt và các món ăn nhẹ.'),
-- Nhà hàng 8: Ẩm thực Hàn Quốc (Đã bị xóa logic: isDeleted=1)
('K-BBQ Delight', 'img/k_bbq_delight.jpg', 'Thịt nướng Hàn Quốc tại bàn, nhiều loại panchan kèm theo.'),
-- Nhà hàng 9: Món Ý (Pizza, Pasta)
('Bella Italia Pizza', 'img/bella_italia.png', 'Pizza nướng củi và các loại pasta thủ công, hương vị Ý đích thực.'),
-- Nhà hàng 10: Ẩm thực Thái Lan
('Bangkok Street Food', 'img/bangkok_street.jpg', 'Các món ăn đường phố Thái Lan cay nồng, lẩu Thái Tom Yum hấp dẫn.');

-- Insert data for food_type table -------------------
INSERT INTO `food_type` (`type_name`)
VALUES
-- Loại 1: Ẩm thực truyền thống
('Món Việt Nam'),
-- Loại 2: Ẩm thực quốc tế phổ biến
('Món Ý'),
-- Loại 3: Ẩm thực châu Á
('Món Nhật Bản'),
-- Loại 4: Phục vụ nhanh
('Ăn nhanh (Fast Food)'),
-- Loại 5: Lựa chọn healthy
('Món Chay/Thuần chay');

-- Insert data for rate_res table -------------------
INSERT INTO `rate_res` (`user_id`, `res_id`, `amount`, `date_rate`)
VALUES
-- --- USER 1: Đánh giá rất nhiều (5 đánh giá) ---
(1, 1, 5, DATE_SUB(NOW(), INTERVAL 50 DAY)),  -- Phở Gia Truyền (Đánh giá sớm nhất)
(1, 2, 4, DATE_SUB(NOW(), INTERVAL 45 DAY)),  -- The French Touch
(1, 3, 5, DATE_SUB(NOW(), INTERVAL 40 DAY)),  -- Sushi Koi
(1, 4, 4, DATE_SUB(NOW(), INTERVAL 35 DAY)),  -- Burger Express
(1, 5, 5, DATE_SUB(NOW(), INTERVAL 30 DAY)),  -- Thiên An Vegetarian
-- --- USER 2: Đánh giá nhiều (5 đánh giá) ---
(2, 6, 3, DATE_SUB(NOW(), INTERVAL 28 DAY)),  -- Hải Sản Vịnh Xanh
(2, 7, 5, DATE_SUB(NOW(), INTERVAL 26 DAY)),  -- Coffee & Dessert Corner
(2, 8, 4, DATE_SUB(NOW(), INTERVAL 24 DAY)),  -- K-BBQ Delight
(2, 9, 5, DATE_SUB(NOW(), INTERVAL 22 DAY)),  -- Bella Italia Pizza
(2, 1, 4, DATE_SUB(NOW(), INTERVAL 20 DAY)),  -- Phở Gia Truyền (Đánh giá lại)
-- --- USER 3: Đánh giá vừa phải (4 đánh giá) ---
(3, 2, 3, DATE_SUB(NOW(), INTERVAL 18 DAY)),  -- The French Touch
(3, 3, 4, DATE_SUB(NOW(), INTERVAL 16 DAY)),  -- Sushi Koi
(3, 9, 5, DATE_SUB(NOW(), INTERVAL 14 DAY)),  -- Bella Italia Pizza
(3, 10, 4, DATE_SUB(NOW(), INTERVAL 12 DAY)), -- Bangkok Street Food
-- --- USER 4: Đánh giá vừa phải (4 đánh giá) ---
(4, 1, 5, DATE_SUB(NOW(), INTERVAL 10 DAY)),  -- Phở Gia Truyền
(4, 5, 4, DATE_SUB(NOW(), INTERVAL 9 DAY)),   -- Thiên An Vegetarian
(4, 8, 3, DATE_SUB(NOW(), INTERVAL 8 DAY)),   -- K-BBQ Delight
(4, 10, 5, DATE_SUB(NOW(), INTERVAL 7 DAY)),  -- Bangkok Street Food
-- --- USER 5: Đánh giá trung bình (3 đánh giá) ---
(5, 2, 4, DATE_SUB(NOW(), INTERVAL 6 DAY)),   -- The French Touch
(5, 7, 5, DATE_SUB(NOW(), INTERVAL 5 DAY)),   -- Coffee & Dessert Corner
(5, 6, 4, DATE_SUB(NOW(), INTERVAL 4 DAY)),   -- Hải Sản Vịnh Xanh
-- --- SER 6: Đánh giá trung bình (3 đánh giá) ---
(6, 3, 5, DATE_SUB(NOW(), INTERVAL 3 DAY)),   -- Sushi Koi
(6, 4, 4, DATE_SUB(NOW(), INTERVAL 2 DAY)),   -- Burger Express
(6, 5, 5, DATE_SUB(NOW(), INTERVAL 1 DAY)),   -- Thiên An Vegetarian
-- --- USER 7: Đánh giá ít (2 đánh giá) ---
(7, 1, 4, NOW()),                             -- Phở Gia Truyền (Đánh giá mới nhất)
(7, 6, 3, DATE_SUB(NOW(), INTERVAL 1 DAY)),   -- Hải Sản Vịnh Xanh
-- --- USER 8: Đánh giá ít (2 đánh giá) ---
(8, 7, 5, DATE_SUB(NOW(), INTERVAL 2 DAY)),   -- Coffee & Dessert Corner
(8, 9, 4, DATE_SUB(NOW(), INTERVAL 3 DAY)),   -- Bella Italia Pizza
-- --- USER 9: Đánh giá ít (2 đánh giá) ---
(9, 10, 5, DATE_SUB(NOW(), INTERVAL 4 DAY)),  -- Bangkok Street Food
(9, 2, 5, DATE_SUB(NOW(), INTERVAL 5 DAY));   -- The French Touch
-- --- USER 10: KHÔNG CÓ ĐÁNH GIÁ NÀO TRONG BẢNG NÀY ---

-- Insert data for like_res table -------------------
INSERT INTO `like_res` (`user_id`, `res_id`, `date_like`)
VALUES
-- --- Lượt Like của User 1: Rất tích cực ---
(1, 1, DATE_SUB(NOW(), INTERVAL 60 DAY)),  -- Phở Gia Truyền
(1, 2, DATE_SUB(NOW(), INTERVAL 58 DAY)),  -- The French Touch
(1, 3, DATE_SUB(NOW(), INTERVAL 55 DAY)),  -- Sushi Koi
(1, 5, DATE_SUB(NOW(), INTERVAL 50 DAY)),  -- Thiên An Vegetarian
-- --- Lượt Like của User 2: Thích nhiều loại ---
(2, 6, DATE_SUB(NOW(), INTERVAL 45 DAY)),  -- Hải Sản Vịnh Xanh
(2, 7, DATE_SUB(NOW(), INTERVAL 40 DAY)),  -- Coffee & Dessert Corner
(2, 8, DATE_SUB(NOW(), INTERVAL 35 DAY)),  -- K-BBQ Delight
(2, 9, DATE_SUB(NOW(), INTERVAL 30 DAY)),  -- Bella Italia Pizza
-- --- Lượt Like của User 3: Tập trung vào món Âu/Ý ---
(3, 2, DATE_SUB(NOW(), INTERVAL 28 DAY)),  -- The French Touch
(3, 9, DATE_SUB(NOW(), INTERVAL 25 DAY)),  -- Bella Italia Pizza
(3, 10, DATE_SUB(NOW(), INTERVAL 23 DAY)), -- Bangkok Street Food
-- --- Lượt Like của User 4: Thích món Việt và Healthy ---
(4, 1, DATE_SUB(NOW(), INTERVAL 20 DAY)),  -- Phở Gia Truyền
(4, 5, DATE_SUB(NOW(), INTERVAL 18 DAY)),  -- Thiên An Vegetarian
(4, 7, DATE_SUB(NOW(), INTERVAL 15 DAY)),  -- Coffee & Dessert Corner
-- --- Lượt Like của User 5: Thích các món đặc biệt ---
(5, 3, DATE_SUB(NOW(), INTERVAL 14 DAY)),  -- Sushi Koi
(5, 6, DATE_SUB(NOW(), INTERVAL 12 DAY)),  -- Hải Sản Vịnh Xanh
-- --- Lượt Like của User 6: Thích K-BBQ và Món Việt
(6, 8, DATE_SUB(NOW(), INTERVAL 10 DAY)),  -- K-BBQ Delight
(6, 1, DATE_SUB(NOW(), INTERVAL 8 DAY)),   -- Phở Gia Truyền
-- --- Lượt Like của User 7: User bị xóa logic (từ bảng user) nhưng vẫn có thể like trước khi xóa
(7, 2, DATE_SUB(NOW(), INTERVAL 7 DAY)),   -- The French Touch
(7, 3, DATE_SUB(NOW(), INTERVAL 6 DAY)),   -- Sushi Koi
-- --- Lượt Like của User 8:
(8, 5, DATE_SUB(NOW(), INTERVAL 5 DAY)),   -- Thiên An Vegetarian
(8, 9, DATE_SUB(NOW(), INTERVAL 4 DAY)),   -- Bella Italia Pizza
-- --- Lượt Like của User 9:
(9, 10, DATE_SUB(NOW(), INTERVAL 3 DAY)),  -- Bangkok Street Food
(9, 6, DATE_SUB(NOW(), INTERVAL 2 DAY)),   -- Hải Sản Vịnh Xanh
(9, 8, NOW());                             -- K-BBQ Delight (Mới nhất)
-- --- User 10 (Ngô Thanh Loan) KHÔNG có lượt like nào ---
-- --- Restaurant 4 (Burger Express) KHÔNG có lượt like nào ---


-- Insert data for food table -------------------
INSERT INTO `food` (`food_name`, `image`, `price`, `desc`, `type_id`)
VALUES
-- --- TYPE 1: Món Việt Nam ---
('Phở Bò Đặc Biệt', 'food/pho_bo.jpg', 65000.00, 'Phở bò tái nạm gầu, nước dùng đậm đà.', 1),
('Bún Chả Hà Nội', 'food/bun_cha.jpg', 55000.00, 'Bún chả nem cua bể và thịt nướng than hoa.', 1),
('Gỏi Cuốn Tôm Thịt', 'food/goi_cuon.jpg', 40000.00, 'Gỏi cuốn tươi mát, chấm tương đậu phộng.', 1),
-- --- TYPE 2: Món Ý ---
('Pizza Margherita', 'food/pizza_margherita.jpg', 180000.00, 'Pizza truyền thống với sốt cà chua, phô mai Mozzarella và húng quế.', 2),
('Spaghetti Carbonara', 'food/carbonara.jpg', 125000.00, 'Mì ý sốt kem, trứng và thịt xông khói kiểu Ý.', 2),
('Lasagna Bò', 'food/lasagna_bo.jpg', 140000.00, 'Món Lasagna nhiều lớp, sốt thịt bò và phô mai Bechamel.', 2),
-- --- TYPE 3: Món Nhật Bản ---
('Sushi Combo Deluxe', 'food/sushi_combo.jpg', 250000.00, 'Combo 12 miếng sushi và sashimi tươi ngon.', 3),
('Ramen Tonkotsu', 'food/ramen_tonkotsu.jpg', 135000.00, 'Mì Ramen nước hầm xương heo đậm đà, trứng lòng đào.', 3),
('Tempura Tôm', 'food/tempura_tom.jpg', 90000.00, 'Tôm và rau củ chiên giòn kiểu Nhật.', 3),
-- --- TYPE 4: Ăn nhanh (Fast Food) ---
('Classic Beef Burger', 'food/classic_burger.jpg', 85000.00, 'Burger bò nướng, phô mai Cheddar và rau tươi.', 4),
('Combo Gà Rán', 'food/combo_ga.jpg', 110000.00, '3 miếng gà rán giòn tan và khoai tây chiên.', 4),
('Khoai Tây Chiên Phô Mai', 'food/khoai_tay_pho_mai.jpg', 45000.00, 'Khoai tây chiên phủ sốt phô mai béo ngậy.', 4),
-- --- TYPE 5: Món Chay/Thuần chay ---
('Phở Chay Sen Vàng', 'food/pho_chay.jpg', 60000.00, 'Phở chay, nước dùng rau củ thanh đạm.', 5),
('Bánh Mì Chả Lụa Chay', 'food/banh_mi_chay.jpg', 35000.00, 'Bánh mì kẹp chả lụa nấm và rau thơm.', 5),
('Cơm Chiên Rau Củ', 'food/com_chien_rau_cu.jpg', 70000.00, 'Cơm chiên với nhiều loại rau củ theo mùa.', 5);


-- Insert data for sub_food table -------------------
INSERT INTO `sub_food` (`sub_name`, `sub_price`, `food_id`)
VALUES
-- --- Kèm theo món Việt Nam (food_id 1, 2) ---
('Quẩy giòn', 10000.00, 1),         -- Phở Bò Đặc Biệt
('Trứng gà chần', 12000.00, 1),    -- Phở Bò Đặc Biệt
('Chả giò (2 cuốn)', 35000.00, 2), -- Bún Chả Hà Nội
-- --- Kèm theo món Ý (food_id 4, 5) ---
('Sốt cà chua phụ', 20000.00, 4),    -- Pizza Margherita
('Phô mai Parmesan phụ', 15000.00, 5), -- Spaghetti Carbonara
('Bánh mì bơ tỏi', 30000.00, 5),    -- Spaghetti Carbonara
-- --- Kèm theo món Nhật Bản (food_id 8, 9) ---
('Trứng lòng đào phụ', 18000.00, 8), -- Ramen Tonkotsu
('Thịt heo Char Siu phụ', 45000.00, 8), -- Ramen Tonkotsu
('Kim chi cải thảo', 25000.00, 8), -- Ramen Tonkotsu
('Sốt chấm Tempura', 10000.00, 9), -- Tempura Tôm
-- --- Kèm theo món Ăn nhanh (food_id 10, 11) ---
('Phô mai lát', 15000.00, 10),     -- Classic Beef Burger
('Thịt xông khói', 25000.00, 10),  -- Classic Beef Burger
('Nước ngọt size L', 25000.00, 10),-- Classic Beef Burger
('Rau trộn phụ', 20000.00, 11),    -- Combo Gà Rán
-- --- Kèm theo các món khác (food_id 3, 6, 13, 15) ---
('Nước tương đặc biệt', 5000.00, 3), -- Gỏi Cuốn Tôm Thịt
('Nước chanh tươi', 35000.00, 6),    -- Lasagna Bò
('Thịt bò chay phụ', 30000.00, 13),  -- Phở Chay Sen Vàng
('Ớt tươi & chanh', 5000.00, 13),    -- Phở Chay Sen Vàng
('Đậu hũ chiên giòn', 20000.00, 15), -- Cơm Chiên Rau Củ
('Trà đá', 5000.00, 15);           -- Cơm Chiên Rau Củ

-- Insert data for sub_food table -------------------
INSERT INTO `order` (`user_id`, `food_id`, `amount`, `code`, `arr_sub_id`)
VALUES
-- --- Đơn hàng của User 1 (Nhiều đơn) ---
(1, 1, 2, 'ORD001', '1,2'),            -- Phở Bò Đặc Biệt (kèm Quẩy giòn, Trứng gà chần)
(1, 10, 1, 'ORD002', '10,12,13'),      -- Classic Beef Burger (kèm Phô mai lát, Nước ngọt, Thịt xông khói)
(1, 4, 1, 'ORD003', '4'),              -- Pizza Margherita (kèm Sốt cà chua phụ)
-- --- Đơn hàng của User 2 (Nhiều đơn) ---
(2, 5, 2, 'ORD004', '5,6'),            -- Spaghetti Carbonara (kèm Phô mai Parmesan, Bánh mì bơ tỏi)
(2, 8, 1, 'ORD005', '7,8'),             -- Ramen Tonkotsu (kèm Trứng lòng đào, Thịt heo Char Siu)
(2, 11, 1, 'ORD006', '14'),            -- Combo Gà Rán (kèm Rau trộn phụ)
-- --- Đơn hàng của User 3 ---
(3, 1, 1, 'ORD007', '1'),              -- Phở Bò Đặc Biệt (kèm Quẩy giòn)
(3, 13, 2, 'ORD008', '17,18'),         -- Phở Chay Sen Vàng (kèm Thịt bò chay, Ớt tươi & chanh)
-- --- Đơn hàng của User 4 ---
(4, 10, 3, 'ORD009', '12'),            -- Classic Beef Burger (kèm Nước ngọt size L)
(4, 12, 1, 'ORD010', NULL),            -- Khoai Tây Chiên Phô Mai (Không kèm)
-- --- Đơn hàng của User 5 ---
(5, 7, 1, 'ORD011', NULL),             -- Sushi Combo Deluxe (Không kèm)
(5, 14, 1, 'ORD012', NULL),            -- Bánh Mì Chả Lụa Chay
-- --- Đơn hàng của User 6 ---
(6, 2, 2, 'ORD013', '3'),              -- Bún Chả Hà Nội (kèm Chả giò)
(6, 11, 1, 'ORD014', '14'),            -- Combo Gà Rán
-- --- Đơn hàng của User 7 ---
(7, 8, 1, 'ORD015', '7,9'),             -- Ramen Tonkotsu (kèm Trứng lòng đào, Kim chi cải thảo)
(7, 9, 1, 'ORD016', '10'),             -- Tempura Tôm (kèm Sốt chấm Tempura)
-- --- Đơn hàng của User 8 ---
(8, 1, 1, 'ORD017', '2'),              -- Phở Bò Đặc Biệt (kèm Trứng gà chần)
(8, 13, 1, 'ORD018', '18'),            -- Phở Chay Sen Vàng (kèm Ớt tươi & chanh)
-- --- Đơn hàng của User 10 ---
(10, 10, 1, 'ORD019', '10,12'),        -- Classic Beef Burger (kèm Phô mai lát, Nước ngọt)
(10, 4, 1, 'ORD020', '4');             -- Pizza Margherita (kèm Sốt cà chua phụ)
-- --- User 9 (Mai Văn Khoa) KHÔNG có đơn hàng nào ---
-- --- Food 15 (Cơm Chiên Rau Củ) KHÔNG được đặt ---

-- --- -- --- -- ---
-- Tìm 5 người đã like nhà hàng nhiều nhất.
SELECT `user`.`user_id`, `user`.`full_name`, COUNT(`user`.`user_id`) AS `Num_liked`  FROM `like_res`
INNER JOIN `user`
ON `like_res`.`user_id` = `user`.`user_id`
GROUP BY `like_res`.`user_id`
ORDER BY `Num_liked` DESC
LIMIT 5

-- Tìm 2 nhà hàng có lượt like nhiều nhất
SELECT `restaurant`.`res_id`, `restaurant`.`res_name`, COUNT(`restaurant`.`res_id`) AS `Num_liked`  FROM `like_res`
INNER JOIN `restaurant`
ON `like_res`.`res_id` = `restaurant`.`res_id`
GROUP BY `like_res`.`res_id`
ORDER BY `Num_liked` DESC
LIMIT 2

-- Tìm người đã đặt hàng nhiều nhất
SELECT `order`.`user_id`, `user`.`full_name`, COUNT(`order`.`id`) AS `num_order` FROM `order`
INNER JOIN `user`
ON `order`.`user_id` = `user`.`user_id`
GROUP BY `user`.`user_id`
ORDER BY `num_order` DESC
LIMIT 1

-- Tìm người dùng không hoạt động trong hệ thống (không đặt hàng, không like, không đánh giá nhà hàng)
SELECT * from `user`
LEFT JOIN `order` ON `user`.`user_id` = `order`.`user_id`
LEFT JOIN `like_res` ON `user`.`user_id` = `like_res`.`user_id`
LEFT JOIN `rate_res` ON `user`.`user_id` = `rate_res`.`user_id`
WHERE `order`.`id` IS NULL && `like_res`.`id` IS NULL && `rate_res`.`id` IS NULL


-- -------------------------------------------------------------
-- TablePlus 6.8.0(654)
--
-- https://tableplus.com/
--
-- Database: fruit
-- Generation Time: 2026-03-26 4:24:22.1410 CH
-- -------------------------------------------------------------


DROP TABLE IF EXISTS "public"."fruits_dataset";
-- Table Definition
CREATE TABLE "public"."fruits_dataset" (
    "fruit_name" text,
    "sugar_g" float8,
    "calories" int4,
    "acidity_pH" float8,
    "season" text,
    "top_vitamin" text,
    "top_mineral" text,
    "water_percent" int4,
    "fiber_g_per_100g" float8,
    "taste_profile" text,
    "image_url" text
);

INSERT INTO "public"."fruits_dataset" ("fruit_name", "sugar_g", "calories", "acidity_pH", "season", "top_vitamin", "top_mineral", "water_percent", "fiber_g_per_100g", "taste_profile", "image_url") VALUES
('Chuối', 12, 89, 5, 'Quanh năm', 'B6', 'Potassium', 74, 2.6, 'Ngọt', 'https://loremflickr.com/400/400/banana'),
('Dâu tây', 4.9, 32, 3, 'Xuân', 'C', 'Manganese', 91, 2, 'Ngọt', 'https://loremflickr.com/400/400/strawberry'),
('Táo', 10, 52, 3.3, 'Thu', 'C', 'Potassium', 86, 2.4, 'Ngọt', 'https://loremflickr.com/400/400/apple'),
('Lê', 9.8, 57, 3.5, 'Thu', 'C', 'Potassium', 84, 3.1, 'Ngọt', 'https://loremflickr.com/400/400/pear'),
('Cherry', 12, 63, 4, 'Hạ', 'C', 'Potassium', 82, 2.1, 'Ngọt', 'https://loremflickr.com/400/400/cherry'),
('Cam', 9, 47, 3.1, 'Đông', 'C', 'Potassium', 87, 2.4, 'Ngọt', 'https://loremflickr.com/400/400/orange'),
('Dứa', 10, 50, 3.2, 'Hạ', 'C', 'Manganese', 86, 1.4, 'Ngọt', 'https://loremflickr.com/400/400/pineapple'),
('Xoài', 14, 60, 3.4, 'Hạ', 'A', 'Potassium', 83, 1.6, 'Ngọt', 'https://loremflickr.com/400/400/mango'),
('Nho', 16, 69, 3.5, 'Thu', 'C', 'Potassium', 81, 0.9, 'Ngọt', 'https://loremflickr.com/400/400/grapes'),
('Dưa hấu', 6, 30, 5.2, 'Hạ', 'A', 'Potassium', 92, 0.4, 'Ngọt', 'https://loremflickr.com/400/400/watermelon'),
('Việt quất', 10, 57, 3.1, 'Hạ', 'C', 'Manganese', 84, 2.4, 'Ngọt', 'https://loremflickr.com/400/400/blueberry'),
('Mâm xôi', 4.9, 52, 3.2, 'Hạ', 'C', 'Manganese', 86, 6.5, 'Chua', 'https://loremflickr.com/400/400/raspberry'),
('Kiwi', 10.6, 61, 3.1, 'Thu', 'C', 'Potassium', 83, 3, 'Chua', 'https://loremflickr.com/400/400/kiwi'),
('Đu đủ', 5.9, 43, 5.5, 'Hạ', 'A', 'Potassium', 88, 1.7, 'Ngọt', 'https://loremflickr.com/400/400/papaya'),
('Đào', 9.5, 39, 3.3, 'Hạ', 'A', 'Potassium', 89, 1.5, 'Ngọt', 'https://loremflickr.com/400/400/peach'),
('Mận', 10, 46, 2.9, 'Hạ', 'A', 'Potassium', 87, 2, 'Ngọt', 'https://loremflickr.com/400/400/plum'),
('Mơ', 9, 48, 3.4, 'Xuân', 'A', 'Potassium', 86, 2, 'Ngọt', 'https://loremflickr.com/400/400/apricot'),
('Chanh vàng', 2.5, 29, 2.2, 'Đông', 'C', 'Potassium', 89, 2.5, 'Chua', 'https://loremflickr.com/400/400/lemon'),
('Chanh xanh', 1.7, 30, 2, 'Đông', 'C', 'Potassium', 88, 0.9, 'Chua', 'https://loremflickr.com/400/400/lime'),
('Dưa lưới', 8, 34, 6.5, 'Hạ', 'A', 'Potassium', 90, 2, 'Ngọt', 'https://loremflickr.com/400/400/cantaloupe'),
('Sung', 16, 74, 3.5, 'Thu', 'K', 'Calcium', 79, 2, 'Ngọt', 'https://loremflickr.com/400/400/fig'),
('Lựu', 13, 83, 3, 'Thu', 'C', 'Potassium', 78, 4, 'Ngọt', 'https://loremflickr.com/400/400/pomegranate'),
('Dừa', 6, 354, 6, 'Quanh năm', 'E', 'Potassium', 47, 9, 'Ngọt', 'https://loremflickr.com/400/400/coconut'),
('Bơ', 0.7, 160, 6.3, 'Quanh năm', 'K', 'Potassium', 73, 6.7, 'Béo', 'https://loremflickr.com/400/400/avocado'),
('Ổi', 8.9, 68, 3.3, 'Thu', 'C', 'Potassium', 81, 5.4, 'Ngọt', 'https://loremflickr.com/400/400/guava'),
('Chanh dây', 11, 97, 3.3, 'Hạ', 'C', 'Potassium', 73, 1.9, 'Chua', 'https://loremflickr.com/400/400/passionfruit'),
('Vải', 15, 66, 4, 'Hạ', 'C', 'Potassium', 82, 5.3, 'Ngọt', 'https://loremflickr.com/400/400/lychee'),
('Mâm xôi đen', 4.9, 43, 3.1, 'Hạ', 'C', 'Manganese', 86, 1.8, 'Ngọt', 'https://loremflickr.com/400/400/blackberry'),
('Quýt', 11, 53, 3.2, 'Đông', 'C', 'Potassium', 85, 1.7, 'Ngọt', 'https://loremflickr.com/400/400/tangerine'),
('Đào trơn', 11, 44, 3.5, 'Hạ', 'A', 'Potassium', 88, 3, 'Ngọt', 'https://loremflickr.com/400/400/nectarine'),
('Thanh long', 8, 50, 3.1, 'Hạ', 'C', 'Potassium', 77, 1.5, 'Ngọt', 'https://loremflickr.com/400/400/dragonfruit'),
('Oliu', 0.8, 115, 6.3, 'Quanh năm', 'E', 'Iron', 86, 3, 'Đắng', 'https://loremflickr.com/400/400/olive'),
('Dâu tằm', 8, 43, 3.6, 'Hạ', 'C', 'Potassium', 84, 1.7, 'Ngọt', 'https://loremflickr.com/400/400/mulberry'),
('Mít', 19, 95, 3.8, 'Hạ', 'A', 'Potassium', 74, 1.5, 'Ngọt', 'https://loremflickr.com/400/400/jackfruit'),
('Nam việt quất', 4, 46, 2.3, 'Thu', 'C', 'Potassium', 87, 4, 'Chua', 'https://loremflickr.com/400/400/cranberry'),
('Hồng', 13, 81, 5, 'Thu', 'A', 'Potassium', 81, 3.6, 'Ngọt', 'https://loremflickr.com/400/400/persimmon'),
('Chà là', 66, 282, 282, 'Quanh năm', 'K', 'Potassium', 21, 8, 'Ngọt', 'https://loremflickr.com/400/400/date'),
('Khế', 3.9, 31, 3.4, 'Hạ', 'C', 'Potassium', 91, 2.8, 'Ngọt', 'https://loremflickr.com/400/400/starfruit'),
('Tắc', 9, 71, 3.3, 'Đông', 'C', 'Potassium', 90, 1.7, 'Chua', 'https://loremflickr.com/400/400/kumquat');


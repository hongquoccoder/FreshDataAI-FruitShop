CREATE TABLE "Products" (
    "Id" SERIAL PRIMARY KEY,           -- Tự động tăng
    "Name" TEXT NOT NULL,              -- Tên trái cây
    "Price" NUMERIC NOT NULL,          -- Giá (Decimal)
    "ImageUrl" TEXT,                   -- Link ảnh
    "Sweetness" DOUBLE PRECISION,      -- Độ ngọt (Kiểu Double)
    "Sourness" DOUBLE PRECISION,       -- Độ chua (Kiểu Double)
    "Crunchiness" DOUBLE PRECISION     -- Độ giòn (Kiểu Double)
);

INSERT INTO "Products" ("Name", "Price", "Sweetness", "Sourness", "Crunchiness", "ImageUrl") VALUES
('Xoài Cát Hòa Lộc', 80000, 9, 2, 3, 'https://upload.wikimedia.org/wikipedia/commons/9/90/Hapus_Mango.jpg'),
('Táo Envy Mỹ', 150000, 8, 2, 9, 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/15/Red_Apple.jpg/600px-Red_Apple.jpg'),
('Chanh Vàng', 45000, 1, 9, 2, 'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e4/Lemon.jpg/600px-Lemon.jpg'),
('Chuối Laba', 30000, 9, 1, 2, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8a/Banana-Single.jpg/600px-Banana-Single.jpg'),
('Táo Xanh Granny Smith', 110000, 3, 8, 9, 'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c1/Granny_Smith_apples_%28white_background%29.jpg/600px-Granny_Smith_apples_%28white_background%29.jpg'),
('Ổi Nữ Hoàng', 25000, 4, 2, 8, 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/05/Guava_ID.jpg/600px-Guava_ID.jpg'),
('Sầu Riêng Ri6', 200000, 10, 0, 1, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/50/Durian_in_black_background.jpg/600px-Durian_in_black_background.jpg');

SELECT * FROM "Products";

-- Code mô phỏng thuật toán Backend sẽ chạy
SELECT "Id", "Name", "Sweetness", "Sourness", "Crunchiness",
       -- Tính khoảng cách (Càng bé càng giống)
       SQRT(
           POW("Sweetness" - (SELECT "Sweetness" FROM "Products" WHERE "Id" = 1), 2) +
           POW("Sourness" - (SELECT "Sourness" FROM "Products" WHERE "Id" = 1), 2) +
           POW("Crunchiness" - (SELECT "Crunchiness" FROM "Products" WHERE "Id" = 1), 2)
       ) as distance
FROM "Products"
WHERE "Id" != 1
ORDER BY distance ASC
LIMIT 3;
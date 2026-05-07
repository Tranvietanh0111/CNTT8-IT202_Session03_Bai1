/*'
trong câu lệnh update đã thiếu mệnh đề where để lọc các sản phẩm ngành electrics khiến tất cả các mặt hàng còn lại cũng bị giảm giá
*/
CREATE TABLE products (
    product_id int primary key,
    product_name varchar(100),
    category varchar(50),
    original_price decimal(18, 2)
);
INSERT INTO products (product_id, product_name, category, original_price)
VALUES (1, 'iPhone 15', 'Electronics', 20000000),
(2, 'Samsung Refrigerator', 'Electronics', 15000000),
(3, 'Water Spinach', 'Food', 10000),
(4, 'Filtered Fresh Milk 4', 'Food', 28000);

UPDATE products
SET original_price = original_price * 0.9
WHERE category = 'electronics';
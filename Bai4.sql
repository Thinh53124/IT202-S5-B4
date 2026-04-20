CREATE DATABASE bai4s5;
USE bai4s5;
-- DROP DATABASE bai4s5;

CREATE TABLE Orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    total_amount INT,
    status VARCHAR(50),
    reason VARCHAR(50)
);

INSERT INTO Orders (user_id, total_amount, status, reason) VALUES
(101, 200000, 'FAILED', 'KHACH_HUY'),
(102, 350000, 'FAILED', 'QUAN_DONG_CUA'),
(103, 150000, 'FAILED', 'KHONG_CO_TAI_XE'),
(104, 500000, 'FAILED', 'BOM_HANG'),
(105, 600000, 'SUCCESS', NULL),
(106, 450000, 'FAILED', 'KHACH_HUY'),
(107, 300000, 'FAILED', 'KHONG_CO_TAI_XE');

SELECT * FROM Orders
WHERE status = 'FAILED'

/*
Giải pháp 1: OR

So sánh từng giá trị riêng lẻ bằng nhiều điều kiện = nối với OR.
Dễ hiểu nhưng dài dòng, lặp lại nhiều, khó bảo trì khi số lượng điều kiện tăng.

Giải pháp 2: IN

Gom các giá trị vào một tập hợp và kiểm tra “có thuộc tập hay không”.
Ngắn gọn, dễ đọc, dễ mở rộng và thường được tối ưu tốt hơn.

Bảng so sánh:
OR:
- Độ clean: Dài, dễ rối khi có nhiều điều kiện, lặp lại cùng một cột nhiều lần
- Khả năng mở: Kém, thêm giá trị phải viết thêm điều kiện mới
- Hiệu năng: Có thể giảm khi số lượng OR lớn

IN:
- Độ clean: Ngắn gọn, dễ đọc, không lặp cột
- Khả năng mở: Tốt, chỉ cần thêm phần tử vào danh sách
- Hiệu năng: Thường tốt hơn, được SQL Engine tối ưu cho dạng tập hợp
*/
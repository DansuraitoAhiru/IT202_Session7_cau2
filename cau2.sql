-- code gốc
SELECT SUM(total_spent)
FROM (
	SELECT student_id, SUM(amount) as total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
);

-- Phân tích:
-- "Derived Table" (Bảng dẫn xuất) là bảng tạm thời từ 1 truy vấn con trong from, sau đó bảng này sẽ được dùng để truy vấn tiếp với các lệnh bên ngoài
-- Hệ thống cần làm gắt gao ở mệnh đề FROM vì thực chất nó trả về 1 bảng tạm thời mới mà bảng thì phải có tên mới lấy được dữ liệu
-- nếu ko đặt tên cho nó thì lúc muốn truy vấn tiếp trên nó thì hệ thống đâu biết phải lấy từ bảng nào

-- sửa
SELECT SUM(total_spent)
FROM (
	SELECT student_id, SUM(amount) as total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) as total_amount;
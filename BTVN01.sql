-- dấu = yêu cầu giá trị bên phải là 1 giá trị duy nhất
-- nhưng câu lệnh (SELECT price FROM Courses WHERE instructor_id = 5) lại trả về tập hợp các giá trị
-- nếu có hơn 1 giá trị thì không biết so sánh thế nào với 1 giá trị duy nhất -> gây ra lỗi "Subquery returns more than 1 row"
-- sửa đoạn code:
	SELECT title, price
	FROM Courses
	WHERE price IN (SELECT price FROM Courses WHERE instructor_id = 5);
-- thay dấu = bằng in tại vì in cho phép trả về nhiều giá trị nên dù ông A có chạy 1 hay 100 khóa học vẫn chạy bình thường

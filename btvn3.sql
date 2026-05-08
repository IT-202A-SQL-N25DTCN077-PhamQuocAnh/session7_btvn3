CREATE DATABASE payment_management_db;

USE payment_management_db;

CREATE TABLE students(
    student_id   INT PRIMARY KEY, 
    full_name  VARCHAR(100),  
    email  VARCHAR(100)      
);

CREATE TABLE payments (
    pay_id    INT PRIMARY KEY,
    student_id    INT,       
    created_at  DATE,        
    price  DECIMAL(18,2),
    FOREIGN KEY (student_id) references students(student_id)
);

SELECT student_id,  full_name, email FROM students s
WHERE NOT EXISTS (
	SELECT 1 
    FROM payments p
    WHERE p.student_id = s.student_id AND YEAR(p.created_at) = 2024
);

INSERT INTO students (student_id, full_name, email) VALUES
(1, 'Nguyễn Văn An',   'an.nguyen@email.com'),
(2, 'Trần Thị Bình',   'binh.tran@email.com'),
(3, 'Lê Văn Cường',    'cuong.le@email.com'),
(4, 'Phạm Thị Dung',   'dung.pham@email.com'),
(5, 'Hoàng Văn Em',    'em.hoang@email.com');

INSERT INTO payments (pay_id, student_id, created_at, price) VALUES
(101, 1, '2023-06-15',  500000),     -- An mua 1 khóa năm 2023
(102, 2, '2024-01-10', 1200000),     -- Bình mua năm 2024 ✅
(103, 2, '2024-03-20',  800000),     -- Bình mua thêm năm 2024 ✅
(104, 3, '2024-02-05', 2500000),     -- Cường mua năm 2024 ✅
(105, 3, '2024-07-18', 1500000),     -- Cường mua thêm năm 2024 ✅
(106, 4, '2022-11-30',  300000),     -- Dung mua năm 2022 (cũ)
(107, 5, '2023-09-01',  450000);     -- Em mua năm 2023

/*Giải thích cơ chế dừng sớm (short-circuit) của exists: trong 1 câu lệnh exists nếu đã tồn tại thì nhận luôn và lập tức dừng kiểm tra các giá trị ở sau, chỉ cần có 1 giá trị đúng điều kiện thôi, trong khi in phải quyét toàn bộ 
các danh danh sách giá trị rồi mới gửi lên mysql để kiểm tra, so về hiệu năng tất nhiên kiểm tra nếu thỏa thì dừng sẽ tối ưu hiệu năng hơn quét tất cả*/
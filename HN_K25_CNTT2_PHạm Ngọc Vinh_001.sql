DROP DATABASE IF EXISTS Library_managements;
CREATE DATABASE Library_managements;
USE Library_managements;

CREATE TABLE Books (
    book_id VARCHAR(5) PRIMARY KEY,
    title VARCHAR(150) NOT NULL UNIQUE,
    author VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price > 0),
    status VARCHAR(20) NOT NULL DEFAULT 'Available',
    published_year INT
);

CREATE TABLE Members (
    member_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL,
    membership_type VARCHAR(50) NOT NULL
);

CREATE TABLE Loans (
    loan_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id VARCHAR(5) NOT NULL,
    member_id VARCHAR(5) NOT NULL,
    loan_date DATE NOT NULL,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
);

CREATE TABLE Fines (
    fine_id INT PRIMARY KEY AUTO_INCREMENT,
    loan_id INT NOT NULL,
    fine_amount DECIMAL(10,2) NOT NULL,
    fine_reason VARCHAR(255) NOT NULL,
    FOREIGN KEY (loan_id) REFERENCES Loans(loan_id)
);
-- Books
INSERT INTO Books VALUES
('B01', 'Đất rừng phương Nam', 'Đoàn Giỏi', 'Tiểu thuyết', 120000.00, 'Available', 2020),
('B02', 'Lập trình Python', 'Nguyễn Anh', 'Công nghệ', 250000.00, 'Borrowed', 2022),
('B03', 'Kỹ thuật lập trình C', 'Lê Nam', 'Công nghệ', 180000.00, 'Available', 2021),
('B04', 'Số đỏ', 'Vũ Trọng Phụng', 'Tiểu thuyết', 85000.00, 'Borrowed', 2019),
('B05', 'Tư duy logic', 'Phạm Minh', 'Kỹ năng', 150000.00, 'Available', 2023);

-- Members
INSERT INTO Members VALUES
('M01', 'Trần Văn An', 'an.tv@gmail.com', '0912345678', 'Student'),
('M02', 'Nguyễn Thị Bình', 'binh.nt@gmail.com', '0987654321', 'Teacher'),
('M03', 'Nguyễn Minh Hiếu', 'hieu.nm@gmail.com', '0911223344', 'Student'),
('M04', 'Phạm Bảo Ngọc', 'ngoc.pb@gmail.com', '0922334455', 'Guest'),
('M05', 'Lê Hồng Anh', 'anh.lh@gmail.com', '0933445566', 'Student');

-- Loans
INSERT INTO Loans VALUES
(1, 'B02', 'M01', '2025-11-10', '2025-11-20'),
(2, 'B04', 'M03', '2025-11-12', NULL),
(3, 'B01', 'M02', '2025-11-15', '2025-11-25'),
(4, 'B02', 'M05', '2025-12-01', NULL),
(5, 'B03', 'M01', '2025-12-05', '2025-12-15'),
(6, 'B05', 'M03', '2025-12-10', NULL);

-- Fines
INSERT INTO Fines VALUES
(1, 1, 15000.00, 'Quá hạn 5 ngày'),
(2, 3, 5000.00, 'Làm rách trang sách'),
(3, 5, 20000.00, 'Quá hạn 7 ngày');
-- 1. Cập nhật membership_type của độc giả 'M01' thành 'Teacher'
UPDATE Members
SET membership_type = 'Teacher'
WHERE member_id = 'M01';

-- 2. Tăng giá sách (price) thêm 5% cho các sách thuộc thể loại 'Công nghệ'
UPDATE Books
SET price = price * 1.05
WHERE category = 'Công nghệ';

-- 3. Xóa các khoản phạt (Fines) có số tiền (fine_amount) nhỏ hơn 10,000
DELETE FROM Fines
WHERE fine_amount < 10000;

-- 4. Cập nhật status của tất cả các cuốn sách có năm xuất bản (published_year) < 2020 thành 'Lost'
UPDATE Books
SET status = 'Lost'
WHERE published_year < 2020;

-- 5. Cập nhật return_date thành ngày hiện tại cho các đơn mượn của độc giả 'M01' chưa trả
UPDATE Loans
SET return_date = CURRENT_DATE
WHERE Member_id = 'M01'
  AND return_date IS NULL;
-- 1. Liệt kê sách có giá từ 100,000 đến 500,000
SELECT * FROM Books
WHERE price BETWEEN 100000 AND 500000;

-- 2. Thông tin full_name, email của độc giả có họ 'Nguyễn'
SELECT full_name, email FROM Readers
WHERE full_name LIKE 'Nguyễn%';

-- 3. Danh sách sách title, author, sắp xếp theo price giảm dần
SELECT title, author FROM Books
ORDER BY price DESC;

-- 4. Lấy ra 3 cuốn sách mới nhất (dựa trên published_year)
SELECT * FROM Books
	ORDER BY published_year DESC
LIMIT 3;

-- 5. Thông tin mượn sách (Loans) diễn ra trong tháng 11/2025
SELECT * FROM Loans
WHERE loan_date BETWEEN '2025-11-01' AND '2025-11-30';

-- 6. Sách có title bắt đầu bằng 'L' hoặc kết thúc bằng 'n'
SELECT * FROM Books
WHERE title LIKE 'L%' OR title LIKE '%n';

-- 7. Đơn mượn có ngày mượn từ '2025-11-01' đến '2025-12-15'
SELECT * FROM Loans
WHERE loan_date BETWEEN '2025-11-01' AND '2025-12-15';

-- 8. Độc giả: member_id, full_name, phone, sắp xếp theo tên (A-Z)
SELECT member_id, full_name, phone FROM Readers
ORDER BY full_name ASC;
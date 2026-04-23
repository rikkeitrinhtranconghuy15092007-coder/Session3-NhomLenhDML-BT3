-- 1. Tạo bảng và dữ liệu mẫu (Để bạn chạy thử nghiệm)
CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50),
    LastPurchaseDate DATE,
    Status VARCHAR(20)
);

INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status) VALUES 
('Nguyễn Văn A', 'anv@gmail.com', 'Hà Nội', '2025-05-20', 'Active'), -- Tiềm năng
('Trần Thị B', 'btt@gmail.com', 'Hà Nội', '2026-02-10', 'Active'),   -- Mới mua (loại)
('Lê Văn C', NULL, 'Hà Nội', '2025-01-15', 'Active'),             -- Lỗi: NULL Email (loại)
('Phạm Minh D', 'dpm@gmail.com', 'Hà Nội', '2024-12-01', 'Locked'), -- Lỗi: Bị khóa (loại)
('Hoàng An E', 'eha@gmail.com', 'TP HCM', '2025-03-01', 'Active');  -- Sai thành phố (loại)

-- 2. CÂU LỆNH THỰC THI CHÍNH XÁC (Dùng cho báo cáo)
SELECT FullName, Email
FROM CUSTOMERS
WHERE City = 'Hà Nội'
  AND LastPurchaseDate <= '2026-04-01'
  AND Email IS NOT NULL
  AND Status = 'Active';
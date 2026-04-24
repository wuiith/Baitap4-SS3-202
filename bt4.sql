      
create database clean_order;
use clean_order;

drop table ORDERS;

CREATE TABLE ORDERS (
OrderID INT PRIMARY KEY AUTO_INCREMENT,
CustomerName VARCHAR(100),
OrderDate DATETIME,
TotalAmount DECIMAL(18, 2),
StatusOrder VARCHAR(20),
IsDeleted BOOLEAN DEFAULT FALSE
);

INSERT INTO ORDERS (CustomerName, Orderdate, TotalAmount, StatusOrder)
VALUE 
('Nguyễn Văn A', '2023-01-10', 50000, 'Completed'),
('Khách hàng vãng lai', '2023-02-15', 1200000, 'Canceled'),
('Trần Thị B', '2023-05-20', 300000, 'Canceled'),
('Lê Văn C', '2024-01-05', 850000, 'Completed');


-- CÁCH 1: Hard Delete: chọn xóa hết những dữ liệu có trạng thái Canceled, thay đổi luôn bảng chính


DELETE FROM ORDERS
WHERE StatusOrder = 'Canceled';

SET SQL_SAFE_UPDATES = 0;

-- CÁCH 2: Soft Delete : chỉ lấy ra những dữ liệu có trạng thái Canceled, giữ nguyên bảng gốc, không làm thay đổi bảng gốc.


UPDATE ORDERS
SET IsDeleted = TRUE
WHERE StatusOrder = 'Canceled';

SELECT * FROM ORDERS
WHERE IsDeleted = FALSE;




    

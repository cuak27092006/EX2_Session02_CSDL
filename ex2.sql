/*
email chx có ràng buộc not null nên khi khác hàng để email trông thif hệ thống sẽ báo lỗi 
age ko có ràng buộc check nên khi nhận tuổi có thể nhập số âm
*/ 
USE sesion02;
CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY,
    FullName VARCHAR(100),
    Email NVARCHAR(100),
    Age INT
);
ALTER TABLE CUSTOMERS
ADD CONSTRAINT chk_age CHECK (Age >= 0);
ALTER TABLE CUSTOMERS
MODIFY Email NVARCHAR(100) NOT NULL;
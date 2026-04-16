/* 
BTVN2:
- Trong dòng code trên có hai lỗi nghiêm trọng:
	+ Lỗi đầu tiên ở gía trị giao hàng nhanh, nhân viên quên một dấu ' ở cuối dẫn đến lỗi.
    + Lỗi thứ hai là khi sử dụng cú pháp INSERT INTO TABLE VALUES (...) mà không liệt kê danh sách cột, 
    hệ thống sẽ mặc định ta đang điền dữ liệu cho tất cả các cột theo thứ tự từ trái sang phải trong cấu trúc bảng.
	Tuy nhiên, câu lệnh có sẵn chỉ cung cấp một giá trị duy nhất là 'Viettel Post'. 
    -> Dẫn đến cột Phone bị NULL.
*/

CREATE DATABASE IF NOT EXISTS BTVN2;
USE BTVN2;

CREATE TABLE SHIPPERS (
	ShipperID INT PRIMARY KEY AUTO_INCREMENT,
	ShipperName VARCHAR(255),
	Phone VARCHAR(20)
);

INSERT INTO SHIPPERS (ShipperName, Phone)
VALUES 
	('Giao Hàng Nhanh', '0901234567'),
	('Viettel Post', '0123456789');



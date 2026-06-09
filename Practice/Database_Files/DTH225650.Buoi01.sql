--Buổi 1 Họ Tên: Huỳnh Quốc Huy MSSV: DTH225650
--Bài 1 Create Daytabase in interface
--Bài 2 Input data into database
--Bài 03 
--Bài 3.1
--Create Database
CREATE DATABASE QLNV ON
(
	name=QLNVd,
	filename = 'F:\QLNVd.mdf',
	size = 10,
	maxsize = 100,
	filegrowth = 5
)
log on
(
	name = QLNVl,
	filename = 'F:\QLNVl.ldf',
	size = 10,
	maxsize =100,
	filegrowth = 5
)
GO
-- USE DATABASE
USE QLNV
GO

--CREATE TABLE
CREATE TABLE PHONG
(
	MAPHONG Char(3) PRIMARY KEY, --Mã phòng ban
	TENPHONG Nvarchar(40) NOT NULL,  --Tên phòng ban 
	DIACHI Nvarchar(50), --Địa chỉ
	TEL char(10) --Số điện thoại
);
GO
CREATE TABLE DMNN
(	
	MANN Char(2) PRIMARY KEY, --Mã ngoại ngữ
    TENNN Nvarchar(20) --Tên ngoại ngữ
);
GO
CREATE TABLE NHANVIEN
(
	MANV Char(5) PRIMARY KEY, --Mã nhân viên
	HOTEN Nvarchar(40)NOT NULL, --Họ và tên
	GIOITINH Nvarchar(3)NOT NULL, --Giới tính
	NGAYSINH Date NOT NULL, --Ngày sinh
	LUONG Int NOT NULL, --Lương chính
	MAPHONG Char(3),--Mã phòng ban
	SDT Char(10) , --Số điện thoại
	NGAYBC Date, --Ngày biên chế
	FOREIGN KEY (MAPHONG) REFERENCES PHONG(MAPHONG),
);
GO

CREATE TABLE TDNN
(
	MANV Char(5) NOT NULL, -- Mã nhân viên
	MANN Char(2) NOT NULL, -- Mã ngoại ngữ
	TDO Char(1),
);
GO
--ADD CONSTRAINT FOR TDNN TABLE
ALTER TABLE TDNN ADD CONSTRAINT FK_TDNN_NHANVIEN FOREIGN KEY (MANV)
REFERENCES NHANVIEN (MANV) 
ALTER TABLE TDNN ADD CONSTRAINT FK_TDNN_DMNN FOREIGN KEY (MANN)
REFERENCES DMNN (MANN)
GO

--Bài 3.2
INSERT INTO NHANVIEN VALUES ('QT001', N'Huỳnh Quốc Huy','Nam','01-03-2004',150000,'QTA','0924202149',CAST(GETDATE() AS DATE))
INSERT INTO TDNN	 VALUES ('QT001','01','C') , ('QT001','04','A');
INSERT INTO NHANVIEN VALUES ('KD006', N'Lâm Tư Thụy',N'Nữ','01-03-2000',200000,'KDA','0924202148',CAST(GETDATE() AS DATE))
--Bài 3.3
SELECT S.HOTEN, D.TENPHONG, S.LUONG
FROM NHANVIEN S, PHONG D
WHERE S.MAPHONG = D.MAPHONG AND S.HOTEN = N'Huỳnh Quốc Huy'
GROUP BY S.HOTEN,D.TENPHONG,S.LUONG

--Bài 04
--1.Đưa ra thông tin của nhân viên có mã số KT001? 
SELECT * FROM NHANVIEN WHERE MANV = 'KT001'

--2.Hãy sửa họ tên nhân viên trên thành ký tự tiếng Việt (Unicode) 
ALTER TABLE NHANVIEN ALTER COLUMN HOTEN Nvarchar(50)

--3.Đưa ra danh sách các nhân viên nữ? 
SELECT * FROM NHANVIEN WHERE GIOITINH = N'Nữ'

--4.Tìm những nhân viên có họ ‘Nguyễn’? 
SELECT * FROM NHANVIEN WHERE HOTEN LIKE N'%Nguyễn%' 

--5.Đưa ra danh sách các nhân viên có tên chứa từ ‘Văn’ 
SELECT * FROM NHANVIEN WHERE HOTEN LIKE N'%Văn%'

--6.Đưa ra những nhân viên có tuổi dưới 30? (Đưa ra cả thông tin tuổi trong kết quả) 
SELECT * FROM NHANVIEN 
WHERE Year(GETDATE()) - Year(NGAYSINH)  < 30

--7.Đưa ra danh sách các nhân viên có tuổi nằm trong khoảng 25 đến 30 tuổi? (Đưa ra cả thông tin tuổi trong kết quả) 
SELECT * FROM NHANVIEN
WHERE Year(GETDATE()) - Year(NGAYSINH) between 25 and 30

--8.Đưa ra các mã nhân viên đã học các ngoại ngữ 01 ở trình độ C trở lên? 
SELECT * 
FROM TDNN 
WHERE MANN = '01' AND TDO = 'C'

--9.Đưa ra danh sách các nhân viên vào biên chế trước năm 2000? 
SELECT *
FROM NHANVIEN
WHERE Year(NGAYBC) < 2000

--10. Đưa ra danh sách các nhân viên đã vào biên chế hơn 10 năm? 
SELECT * 
FROM NHANVIEN
WHERE Year(GETDATE()) - Year(NGAYBC) >10

--11. Đưa ra danh sách các nhân viên năm nay đủ tuổi nghỉ hưu (Nam >=60 tuổi, Nữ >=55 tuổi)? 
--Query COST/TIME ít hơn
SELECT *
FROM NHANVIEN 
WHERE Year(GETDATE())- Year(NGAYSINH) >= 60 AND GIOITINH = 'Nam'
UNION ALL
SELECT *
FROM NHANVIEN 
WHERE Year(GETDATE())- Year(NGAYSINH) >= 55 AND GIOITINH = N'Nữ'
--Query COST/TIME nhiều hơn
SELECT *
FROM NHANVIEN 
WHERE Year(GETDATE())- Year(NGAYSINH) >= 60 AND GIOITINH = 'Nam' OR  Year(GETDATE())- Year(NGAYSINH) >= 55 AND GIOITINH = N'Nữ' 

--12. Cho biết thông tin (Mã phòng, tên phòng, điện thoại liên hệ) về các phòng ban? 
SELECT D.MAPHONG,D.TENPHONG,D.TEL --Tránh sử dụng SELECT * quét toàn bảng tốn nhiều Time and Cost
FROM PHONG D

--13. Đưa ra thông tin (họ tên, ngày sinh, ngày vào biên chế) về 2 nhân viên đầu tiên trong bảng nhân viên? 
SELECT TOP 2 E.HOTEN,E.NGAYSINH,E.NGAYBC
FROM NHANVIEN E

--14. Cho biết mã nhân viên, họ tên, ngày sinh, lương của các nhân viên có lương nằm trong khoảng từ 2000000 đồng đến 3000000 đồng? 
SELECT E.MANV,E.HOTEN,E.NGAYSINH,E.LUONG
FROM NHANVIEN E
WHERE E.LUONG between 2000000 and 3000000

--15. Đưa ra danh sách các nhân viên chưa có số điện thoại? 
SELECT *
FROM NHANVIEN 
WHERE SDT = ''

--16. Đưa ra danh sách các nhân viên sinh nhật trong tháng 3 
SELECT *
FROM NHANVIEN E
WHERE Month(E.NGAYSINH) LIKE 3

--17. Hãy đưa ra danh sách nhân viên theo theo chiều tăng dần của lương? 
SELECT * 
FROM NHANVIEN
ORDER BY LUONG ASC  --tăng dần
ORDER BY LUONG DESC --giảm dần

--18. Cho biết lương trung bình của phòng Kinh doanh? 
SELECT AVG(E.LUONG) AS N'Lương trung bình'
FROM NHANVIEN E,PHONG D
WHERE E.MAPHONG = D.MAPHONG

--19. Cho biết tổng số nhân viên và trung bình lương phòng Kinh doanh? 
SELECT COUNT(E.MANV) AS 'Tổng số nhân viên', AVG(E.LUONG) AS N'Lương trung bình'
FROM NHANVIEN E,PHONG D
WHERE E.MAPHONG = D.MAPHONG

--20. Cho biết tổng lương của mỗi phòng? 
SELECT SUM(E.LUONG) AS N'Lương phòng', D.TENPHONG
FROM NHANVIEN E, PHONG D
WHERE E.MAPHONG = D.MAPHONG
GROUP BY D.TENPHONG

--21. Cho biết các phòng có tổng lương lớn hơn 5000000? 
SELECT  D.TENPHONG, SUM(E.LUONG) AS N'Lương phòng'
FROM NHANVIEN E, PHONG D
WHERE E.MAPHONG = D.MAPHONG 
GROUP BY D.TENPHONG
HAVING SUM(E.LUONG) > 5000000

--22. Cho biết danh sách mã nhân viên, họ tên, mã phòng và tên phòng họ làm việc?
SELECT E.MANV,E.HOTEN,D.MAPHONG,D.TENPHONG
FROM PHONG D, NHANVIEN E
WHERE D.MAPHONG = E.MAPHONG

--23. Đưa ra danh sách tất cả các nhân viên cùng với thông tin về phòng ban của họ (kể cả các nhân viên chưa ở phòng nào)? 
SELECT E.MANV +' '+ E.HOTEN AS N'Nhân viên' ,D.*
FROM PHONG D, NHANVIEN E
WHERE D.MAPHONG = E.MAPHONG

--24. Đưa ra danh sách tất cả các phòng cùng với thông tin về các nhân viên của các phòng (kể cả các phòng chưa có nhân viên nào)? 
SELECT D.MAPHONG + ' ' + D.TENPHONG AS N'Phòng' ,E.*
FROM PHONG D, NHANVIEN E
WHERE D.MAPHONG = E.MAPHONG



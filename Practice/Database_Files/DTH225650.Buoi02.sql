--Buổi 2 Họ Tên: Huỳnh Quốc Huy MSSV: DTH225650
--Bài 1 Create database and Input data into this.
-- Bước 1: Kiểm tra và xóa CSDL cũ (nếu đã tồn tại) - tùy chọn
IF EXISTS (SELECT name FROM sys.databases WHERE name = N'QLSV')
BEGIN
    ALTER DATABASE QLSV SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE QLSV;
END
GO

-- Bước 2: Tạo cơ sở dữ liệu mới
CREATE DATABASE QLSV;
GO

USE QLSV

CREATE TABLE Khoa (
	MaKhoa char(4) NOT NULL PRIMARY KEY,
	TenKhoa nvarchar(30) NOT NULL,
	DiaChi nvarchar(50) NULL,
	DienThoai varchar(10)
);
CREATE TABLE SinhVien (
	MaSV char(8) NOT NULL PRIMARY KEY,
	HoTen nvarchar(30) NOT NULL,
	NgaySinh Datetime,
	MaKhoa char(4) REFERENCES Khoa (MaKhoa)
);
CREATE TABLE MonHoc (
	MaMon varchar(5) NOT NULL PRIMARY KEY,
	TenMon nvarchar(30) NOT NULL,
	SoTinChi SmallInt,
	TenGV nvarchar(30)
);
CREATE TABLE DangKyHoc (
	MaSV char (8),
	MaMon varchar(5),
	HocKy smallInt
);
INSERT INTO Khoa VALUES ('TOAN', N'Toán - Tin', N'Nhà C','37547325');
INSERT INTO Khoa VALUES ('CNTT', N'Công nghệ thông tin', N'Nhà C','37547100')
INSERT INTO Khoa (MaKhoa,TenKhoa,DiaChi) VALUES ('DIAL',N'Địa lý',N'Nhà A1')
INSERT INTO Khoa(MaKhoa,TenKhoa,DiaChi) VALUES ('HOAH', N'Hóa học',N'Nhà A2')

INSERT INTO SinhVien VALUES ('K6100001',N'Phạm Văn Bình', '1990-2-24','TOAN')
INSERT INTO SinhVien VALUES ('K6100002',N'Nguyễn Thị Hoài','1991-4-12','CNTT')
INSERT INTO SinhVien VALUES('K6100003',N'Trần Ngọc','1990-4-15','DIAL')
INSERT INTO SinhVien VALUES('K6100004',N'Nguyễn Tấn Dũng','1992-2-3','CNTT')
INSERT INTO SinhVien VALUES('K6100005',N'Trương Tấn Sang','1990-12-4','DIAL')
INSERT INTO SinhVien VALUES('K6100006',N'Nguyễn Sinh Hùng','1992-3-3','HOAH')

INSERT INTO Monhoc VALUES('GT1',N'Giải tích 1',2,N'Đỗ Đức Thái')
INSERT INTO Monhoc VALUES('DSTT',N'Đại số tuyến tính',3,N'Nguyễn Văn Trào')
INSERT INTO Monhoc VALUES('HH',N'Hình học Afin',2,N'Nguyễn Doãn Tuấn')
INSERT INTO Monhoc VALUES('XSTK',N'Xác suất thống kê',2,N'Đỗ Đức Thái')

INSERT INTO DangKyHoc VALUES('K6100001','GT1',1)
INSERT INTO DangKyHoc VALUES('K6100001','DSTT',2)
INSERT INTO DangKyHoc VALUES('K6100001','HH', 1)
INSERT INTO DangKyHoc VALUES('K6100002','DSTT',1)
INSERT INTO DangKyHoc VALUES('K6100002','XSTK',2)
INSERT INTO DangKyHoc VALUES('K6100002','GT1',1)
INSERT INTO DangKyHoc VALUES('K6100003','HH',1)
INSERT INTO DangKyHoc VALUES('K6100003','GT1',1)
INSERT INTO DangKyHoc VALUES('K6100003','XSTK', 2)
INSERT INTO DangKyHoc VALUES('K6100004','XSTK',3)
INSERT INTO DangKyHoc VALUES('K6100004','DSTT',3)
INSERT INTO DangKyHoc VALUES('K6100004','DSTT', 1)

SELECT * FROM Khoa
SELECT * FROM SinhVien
SELECT * FROM MonHoc
SELECT * FROM DangKyHoc

--Bài 2
--a) Hiển thị mã các môn đăng ký học bởi sinh viên Nguyễn Thị Hoài
SELECT D.MaMon
FROM DangKyHoc AS D
JOIN SinhVien AS S ON D.MaSV = S.MaSV
WHERE S.HoTen = N'Nguyễn Thị Hoài';


--b) Hiển thị danh sách các sinh viên đăng ký học môn Giải tích 1 trong học kỳ 1(trong danh sách cần chứa các thông tin: Mã sinh viên, Họ tên, Tên Khoa).
SELECT S.MaSV, S.HoTen, K.TenKhoa
FROM SinhVien S, DangKyHoc D, MonHoc M, Khoa K
WHERE D.MaSV = S.MaSV AND 
	  M.MaMon = D.MaMon AND 
	  K.MaKhoa = S.MaKhoa AND
	  M.TenMon LIKE N'Giải tích 1' AND
	  D.HocKy LIKE 1

--c) Hiển thị danh sách sinh viên sắp xếp theo tên khoa, mỗi khoa lại sắp xếp theo họ tên. Danh sách chứa các thông tin sau: mã sinh viên, họ tên sinh viên, ngày sinh,tên khoa.
SELECT 
    S.MaSV,
    S.HoTen,
    S.NgaySinh,
    K.TenKhoa
FROM SinhVien S
JOIN KHOA K ON S.MaKhoa = K.MaKhoa
ORDER BY 
    K.TenKhoa ASC,  
    S.HoTen ASC;    

--d) Hiển thị bảng thống kê sinh viên theo khoa. Bảng chứa thông tin Mã Khoa, Tên khoa, Số lượng sinh viên.
SELECT K.MaKhoa, K.TenKhoa, COUNT(S.MaSV) AS N'Số lượng sinh viên'
FROM SinhVien S, Khoa K 
WHERE S.MaKhoa = K.MaKhoa
GROUP BY K.MaKhoa,K.TenKhoa

--e) Hiển thị danh sách các thầy dạy trong từng kỳ. 
--Trong danh sách cần có các thông tin: Họ tên thầy, Tên môn, Học kỳ, Số lượng sinh viên.
SELECT M.TenGV, M.TenMon, D.HocKy, COUNT(S.MaSV) AS N'Số lượng sinh viên'
FROM MonHoc M, SinhVien S, DangKyHoc D
WHERE D.MaMon = M.MaMon AND S.MaSV = D.MaSV
GROUP BY M.TenGV,M.TenMon,D.HocKy

--f) Hiển thị danh sách sinh viên đăng ký nhiều môn học nhất
/*SELECT S.MaSV,S.HoTen, COUNT(M.MaMon) as N'Số lượng môn'
FROM SinhVien S, DangKyHoc D, MonHoc M
WHERE S.MaSV = D.MaSV AND D.MaMon = M.MaMon
GROUP BY S.MaSV,S.HoTen*/

SELECT s.MaSV, s.HoTen ,COUNT(m.MaMon) AS SoLuongMonHoc
FROM SinhVien s
JOIN DangKyHoc d ON s.MaSV = d.MaSV
JOIN MonHoc m ON m.MaMon = d.MaMon
GROUP BY s.MaSV, s.HoTen
HAVING COUNT(m.MaMon) = (SELECT MAX(SoLuong)
						 FROM (
								SELECT MaSV, COUNT(MaMon) AS SoLuong
								FROM DangKyHoc
								GROUP BY MaSV ) AS Temp );

--g) Hiển thị danh sách sinh viên đăng ký ít môn học nhất
SELECT s.MaSV, s.HoTen ,COUNT(m.MaMon) AS SoLuongMonHoc
FROM SinhVien s
JOIN DangKyHoc d ON s.MaSV = d.MaSV
JOIN MonHoc m ON m.MaMon = d.MaMon
GROUP BY s.MaSV, s.HoTen
HAVING COUNT(m.MaMon) = (SELECT MIN(SoLuong)
						 FROM (
								SELECT MaSV, COUNT(MaMon) AS SoLuong
								FROM DangKyHoc
								GROUP BY MaSV ) AS Temp );

--h) Các môn học mà có số lượng sinh viên đăng ký trong một kỳ nhỏ hơn 2 sẽ không tổ chức lớp học.
--Hãy hiển thị danh sách các môn học bị hủy (trong danh sách có Tên môn, Học kỳ, Số lượng SV đăng ký).
SELECT  M.TenMon, D.HocKy, COUNT(D.MaSV) AS N'Số lượng sinh viên'
FROM MonHoc M
LEFT JOIN DangKyHoc D ON M.MaMon = D.MaMon
GROUP BY M.TenMon, D.HocKy
HAVING COUNT(D.MaSV) < 2;

--i) Hãy viết một hàm tên là sldangkyhocphan với tham số là mã số sinh viên và trả về số lượng học phần mà sinh viên đó đã đăng ký.
--Sau đó thực hiện câu lệnh SQL gọi hàm này để đưa ra số lượng học phần mà sinh viên có tên “Phạm Văn Bình” đã đăng ký
CREATE FUNCTION dbo.sldangkyhocphan(@MaSV VARCHAR(20))
RETURNS INT
AS
BEGIN
    DECLARE @SoLuong INT;
    
    SELECT @SoLuong = COUNT(*) 
    FROM DangKyHoc
    WHERE MaSV = @MaSV;
    
    RETURN @SoLuong;
END;
SELECT S.HoTen, dbo.sldangkyhocphan(S.MaSV) AS SoLuongHocPhan
FROM SinhVien S
WHERE S.HoTen = N'Phạm Văn Bình';

--drop function dbo.sldangkyhocphan
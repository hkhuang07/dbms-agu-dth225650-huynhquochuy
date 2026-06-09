--Buổi 4 Họ Tên: Huỳnh Quốc Huy MSSV: DTH225650
--CREATE DATABASE
	CREATE DATABASE QLSV
	ON PRIMARY
		( NAME='QLSV_data',
		FILENAME=
		'c:\temp\QLSV.mdf',
		SIZE=4MB,
		MAXSIZE=10MB,
		FILEGROWTH=1MB)
	LOG ON
		( NAME='QLSV_log',
		FILENAME =
		'c:\temp\QLSV.ldf',
		SIZE=1MB,
		MAXSIZE=10MB,
		FILEGROWTH=1MB);
	GO
	USE QLSV;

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

	USE QLSV
	INSERT INTO Khoa VALUES ('TOAN', N'Toán - Tin', N'Nhà C','37547325');
	INSERT INTO Khoa VALUES ('CNTT', N'Công nghệ thông tin', N'Nhà C','37547100')
	INSERT INTO Khoa (MaKhoa,TenKhoa,DiaChi) VALUES ('DIAL',N'Địa lý',N'Nhà A1')
	INSERT INTO Khoa(MaKhoa,TenKhoa,DiaChi) VALUES ('HOAH', N'Hóa học',N'Nhà A2')3
	INSERT INTO SinhVien VALUES ('K6100001',N'Phạm Văn Bình', '1990-2-24','TOAN')
	INSERT INTO SinhVien VALUES ('K6100002',N'Nguyễn Thị Hoài','1991-4-
	12','CNTT')
	INSERT INTO SinhVien VALUES('K6100003',N'Trần Ngọc','1990-4-15','DIAL')
	INSERT INTO SinhVien VALUES('K6100004',N'Nguyễn Tấn Dũng','1992-2-3','CNTT')
	INSERT INTO SinhVien VALUES('K6100005',N'Trương Tấn Sang','1990-12-4','DIAL')
	INSERT INTO SinhVien VALUES('K6100006',N'Nguyễn Sinh Hùng','1992-3-3','HOAH')
	INSERT INTO Monhoc VALUES('GT1',N'Giải tích 1',2,N'Đỗ Đức Thái')
	INSERT INTO Monhoc VALUES('DSTT',N'Đại số tuyến tính',3,N'Nguyễn Văn Trào')
	INSERT INTO Monhoc VALUES('HH',N'Hình học Afin',2,N'Nguyễn Doãn Tuấn')
	INSERT INTO Monhoc VALUES('XSTK',N'Xác suất thống kê',2,N'Đỗ Đức Thái')
	INSERT INTO DangKyHoc VALUES('K6100001','GT1',1)
	INSERT INTO DangKyHoc VALUES('K6100001','GT1',2)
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
--Hãy viết các khung nhìn, thủ tục lưu trú, hàm sau:
--a) Thủ tục lưu trú tên DSMonhoc hiển thị mã các môn đăng ký học bởi sinh viên cho trước
	CREATE PROCEDURE DSMonhoc
		@HoTen NVARCHAR(30)
	AS
	BEGIN
		SET NOCOUNT ON;

		SELECT MH.MaMon, MH.TenMon, MH.SoTinChi, MH.TenGV
		FROM SinhVien SV
		INNER JOIN DangKyHoc DK ON SV.MaSV = DK.MaSV
		INNER JOIN MonHoc MH ON DK.MaMon = MH.MaMon
		WHERE SV.HoTen = @HoTen;
	END;
	--(ví dụ DSMonhoc N’Nguyễn Thị Hoài’ sẽ in ra các môn học đăng ký bởi ’Nguyễn Thị Hoài’)
		DSMonhoc N'Nguyễn Thị Hoài'
		DSMonhoc N'Trần Ngọc'

--b) Thủ tục DSSinhvien hiển thị danh sách các sinh viên đăng ký học môn cho trước trong một học kỳ nào đó 
	CREATE PROCEDURE DSSinhvien
		@TenMon NVARCHAR(30),
		@HocKy SMALLINT
	AS
	BEGIN
		SET NOCOUNT ON;

		SELECT SV.MaSV,SV.HoTen,K.TenKhoa
		FROM SinhVien SV
		INNER JOIN KHOA K ON SV.MaKhoa = K.MaKhoa
		INNER JOIN DangKyHoc DK ON DK.MaSV = SV.MaSV
		INNER JOIN MonHoc MH ON MH.MaMon = DK.MaMon
		WHERE MH.TenMon = @TenMon AND DK.HocKy = @HocKy;
	END;
	--(Ví dụ DSSinhvien N’Giải tích 1’ 1 sẽ in danh sách sinh viên đăng ký học môn ‘Giải tích 1’ trong học kỳ 1 (trong danh sách chứa các thông tin: Mã sinh viên, Họ tên, Tên Khoa).
		DSSinhvien N'Giải tích 1',1

--c) Tạo khung nhìn (bảng ảo) DSSinhvientheokhoa hiển thị danh sách sinh viên sắp xếp theo tên khoa, mỗi khoa lại sắp xếp theo họ tên. Danh sách chứa các thông tin sau: mã sinh viên, họ tên sinh viên, ngày sinh, tên khoa.
	CREATE VIEW DSSinhvientheokhoa 
	AS
	SELECT K.TenKhoa AS N'Khoa' ,SV.MaSV AS N'Mã sinh viên', SV.HoTen AS N'Họ tên', CONVERT(NVARCHAR,SV.NgaySinh,103) AS N'Ngày sinh'
	FROM SinhVien SV
	INNER JOIN Khoa K ON K.MaKhoa = SV.MaKhoa

	SELECT * FROM DSSinhvientheokhoa


--d) Hàm SoluongSV cho số lượng sinh viên của một khoa 
	CREATE FUNCTION SoluongSV(@TenKhoa NVARCHAR(30))
	RETURNS INT
	AS
	BEGIN
		DECLARE @Soluong INT;

		SELECT @Soluong = COUNT(SV.MaSV)
		FROM SinhVien SV
		INNER JOIN KHOA K ON K.MaKhoa = SV.MaKhoa
		WHERE K.TenKhoa = @TenKhoa;

		RETURN @Soluong;
	END;
	--Check function
		SELECT * FROM sys.objects WHERE type = 'FN' AND name = 'SoluongSV';
	--(Ví dụ print SoluongSV (N’Công nghệ thông tin’) cho số lượng SV khoa Công nghệ thông tin.
		SELECT dbo.SoluongSV(N'Công nghệ thông tin') AS [Số lượng sinh viên];

--e) Viết các hàm thay thế thủ tục trong câu a,b
	--a) HÀM lưu trú tên DSMonhoc hiển thị mã các môn đăng ký học bởi sinh viên cho trước
	CREATE FUNCTION fnc_DSMonhoc(@HoTen NVARCHAR(30))
	RETURNS TABLE
	AS
	RETURN
	(
		SELECT MH.MaMon,MH.TenMon,MH.SoTinChi,MH.TenGV
		FROM SinhVien SV 
		INNER JOIN DangKyHoc DK ON DK.MaSV = SV.MaSV
		INNER JOIN MonHoc MH ON MH.MaMon = DK.MaMon
		WHERE SV.HoTen = @HoTen
	);
	--Test
	SELECT * FROM dbo.fnc_DSMonhoc(N'Nguyễn Thị Hoài');

	--b) HÀM DSSinhvien hiển thị danh sách các sinh viên đăng ký học môn cho trước trong một học kỳ nào đó
	CREATE FUNCTION fnc_DSSinhvien(@TenMon NVARCHAR(30), @HocKy SMALLINT)
	RETURNS TABLE
	AS
	RETURN
	(
		SELECT  SV.MaSV, SV.HoTen, SV.NgaySinh, K.TenKhoa
		FROM SinhVien SV
		INNER JOIN Khoa K ON K.MaKhoa = SV.MaKhoa
		INNER JOIN DangKyHoc DK ON DK.MaSV = SV.MaSV
		INNER JOIN MonHoc MH ON MH.MaMon =DK.MaMon
		WHERE MH.TenMon = @TenMon AND DK.HocKy = @HocKy
	);
	--Test
	SELECT * FROM dbo.fnc_DSSinhvien(N'Giải tích 1',1);

--f) Hiển thị danh sách sinh viên đăng ký nhiều môn học nhất
	SELECT SV.MaSV,SV.HoTen,COUNT(DK.MaMon) AS SoMonDangKy
	FROM SinhVien SV
	INNER JOIN DangKyHoc DK ON DK.MaSV = SV.MaSV
	GROUP BY SV.MaSV, SV.HoTen
	HAVING COUNT(DK.MaMon) = (
								SELECT MAX(MonCount)
								FROM (
									SELECT COUNT(DK.MaMon) AS MonCount
									FROM DangKyHoc DK
									GROUP BY DK.MaSV
								) AS SubQuery
							 )

--g) Hiển thị danh sách sinh viên đăng ký ít môn học nhất
	SELECT SV.MaSV,SV.HoTen,COUNT(DK.MaMon) AS SoMonDangKy
	FROM SinhVien SV
	INNER JOIN DangKyHoc DK ON DK.MaSV = SV.MaSV
	GROUP BY SV.MaSV, SV.HoTen
	HAVING COUNT(DK.MaMon) = (
								SELECT MIN(MonCount)
								FROM (
									SELECT COUNT(DK.MaMon) AS MonCount
									FROM DangKyHoc DK
									GROUP BY DK.MaSV
								) AS SubQuery
							 )
--h) Tạo mới login, cấp quyền truy cập đên QLSV cho login mới này
	--Tạo mới Login dth225650
	CREATE LOGIN dth225650  
	WITH PASSWORD = 'dth225650';
	--Tạo mới user huynhquochuy
	CREATE USER huynhquochuy FOR LOGIN dth225650;
	--Cấp quyền truy cập đến QLSV cho login mới này
	ALTER ROLE db_datareader ADD MEMBER huynhquochuy;
	ALTER ROLE db_datawriter ADD MEMBER huynhquochuy;
	--Cấp quyền truy cập cao hơn nếu cần thiết
	ALTER ROLE db_owner ADD MEMBER huynhquochuy;

--i) Cấp quyền select cho login mới tạo trên bảng ảo của câu c
	--Kiểm tra bảng ảo (view) đã được tạo chưa
	SELECT * FROM DSSinhvientheokhoa 
	--Cấp quyền SELECT cho Login mới trên View
	GRANT SELECT ON DSSinhvientheokhoa TO huynhquochuy;

--j) Cấp quyền thực hiên trên thủ tục câu a,b cho login mới tạo4
	--Kiểm tra thủ tục
	DSMonhoc N'Nguyễn Thị Hoài'
	DSSinhvien N'Giải tích 1',1
	--Cấp quyền EXCUTE cho Login mới trên procedure
	GRANT EXECUTE ON DSMonhoc TO huynhquochuy;
	GRANT EXECUTE ON DSSinhvien TO huynhquochuy;

--k) Login với loginid mới tạo và kiểm tra xem nó có thể thực hiện các lệnh nào trên CSDL QLSV
	--Log out và Login vào với Login mới Login: dth225650
									  -- Password: dth225650
	--Test các lệnh xem kết quả thực thi
	SELECT * FROM DSSinhvientheokhoa 
	DSMonhoc N'Nguyễn Thị Hoài'
	DSSinhvien N'Giải tích 1',1
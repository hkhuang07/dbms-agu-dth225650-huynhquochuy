--Buổi 3 Họ Tên: Huỳnh Quốc Huy MSSV: DTH225650
--Bài 1 
--I. Create View
--1. Tạo khung nhìn có tên NV_TRE để đưa ra danh sách các nhân viên có độ tuổi trong dưới 35. Sau đó dựa trên khung nhìn thực hiện các công việc sau:
	CREATE VIEW NV_TRE AS
	SELECT S.MANV,S.HOTEN,S.GIOITINH,S.NGAYSINH,S.LUONG,S.MAPHONG,S.SDT,S.NGAYBC
	FROM NHANVIEN S
	WHERE DATEDIFF(YEAR,S.NGAYSINH,GETDATE())<35;
	GO

	SELECT * FROM NV_TRE

--Đưa ra danh sách các nhân viên có độ tuổi từ 25 đến 30.
	SELECT S.MANV,S.HOTEN,S.GIOITINH,S.NGAYSINH,S.LUONG,S.MAPHONG,S.SDT,S.NGAYBC 
	FROM NV_TRE S
	WHERE DATEDIFF(YEAR,S.NGAYSINH,GETDATE()) BETWEEN 25 AND 30

-- Thực hiện câu lệnh Insert, Update, Delete trên view NV_TRE.
	--Insert
	INSERT INTO NV_TRE(MANV,HOTEN,GIOITINH,NGAYSINH,LUONG,MAPHONG,SDT,NGAYBC) 
	VALUES('KT011',N'Trần Tịch',N'Nam','03-01-1999',300000,'KTA','0924202147',CAST(GETDATE() AS DATE))
	--Update 
	UPDATE NV_TRE
	SET LUONG = 250000
	WHERE MANV ='KT011'
	--Delete
	DELETE FROM NV_TRE WHERE MANV = 'KT011'
-- Xóa view NV_TRE sau đó tạo lại view này với mệnh đề With check option 
	DROP VIEW NV_TRE
	GO

	CREATE VIEW NV_TRE AS
	SELECT S.MANV,S.HOTEN,S.GIOITINH,S.NGAYSINH,S.LUONG,S.MAPHONG,S.SDT,S.NGAYBC
	FROM NHANVIEN S
	WHERE DATEDIFF(YEAR,S.NGAYSINH,GETDATE())<35
	WITH CHECK OPTION ;
	GO
--Thực hiện các câu lệnh Insert, Update, Delete trên view này.
	--Insert
	INSERT INTO NV_TRE  --Vi phạm do tuổi >35
	VALUES('KT011',N'Trần Tịch',N'Nam','03-01-1998',300000,'KTA','0924202147',CAST(GETDATE() AS DATE))
	INSERT INTO NV_TRE  -- Insert thành công do phù hợp điều kiện
	VALUES('KT011',N'Trần Tịch',N'Nam','03-01-1999',300000,'KTA','0924202147',CAST(GETDATE() AS DATE))
	--Update 
	UPDATE NV_TRE
	SET NGAYSINH = '04-01-1980'	-- Vi phạm do tuổi cập nhập lại > 35 
	WHERE MANV = 'KT011'
	--Delete 
	DELETE FROM NV_TRE WHERE MANV = 'KT011' -- Xóa nhân viên từ view NV_TRE đến bảng NHANVIEN 
	SELECT * FROM NV_TRE
	SELECT * FROM NHANVIEN

--2. Tạo khung nhìn tên DSTA đưa ra danh sách các nhân viên học tiếng ANH 
--(mã nhân viên, họ tên, ngày sinh, giới tính, tên phòng, trình độ. Sau đó dựa vào khung nhìn nàyđể thực hiện:
	CREATE VIEW DSTA AS
	SELECT N.MANV,N.HOTEN,N.GIOITINH,N.NGAYSINH,P.TENPHONG,TD.TDO
	FROM NHANVIEN N
	JOIN TDNN TD ON N.MANV = TD.MANV
	JOIN DMNN NN ON TD.MANN = NN.MANN
	JOIN PHONG P ON N.MAPHONG = P.MAPHONG
	WHERE NN.TENNN = N'Anh';

	SELECT * FROM DSTA
	-- Đưa ra danh sách các nhân viên có trình độ tiếng Anh từ loại C trở lên.
	SELECT * FROM DSTA 
	WHERE TDO >= 'C'
	GO

-- Tạo khung nhìn có tên TAKD đưa ra danh sách các nhân viên phòng Kinh Doanh học tiếng Anh.
	CREATE VIEW TAKD AS
	SELECT * FROM DSTA WHERE TENPHONG=N'Kinh Doanh'

	SELECT * FROM TAKD
	-- Thực hiện thử một câu lệnh Insert, Delete, Update vào khung nhìn
		--Insert		
		INSERT INTO DSTA (MANV,HOTEN,NGAYSINH,GIOITINH,TENPHONG,TDO)
		VALUES('KD007',N'Vũ Trường Ưu',N'Nam','03-01-1999',N'Kinh Doanh','C')
		--Update
		UPDATE TAKD
		SET GIOITINH =N'Nữ'
		WHERE MANV = 'KD005'
		--Delete
		DELETE FROM TAKD WHERE MANV = 'KD003'
--II. Thu tuc (Store Procedure)
--Chú ý: Trong SP có thể dùng lệnh Return <biểu thức> để trả ra giá trị của thủ tục
--Tên CSDL QLNV hãy tạo các SP sau:
--1. Tạo thủ tục có tham số đưa vào là MaNV, HoTen, NgaySinh, GioTinh, Luong, MaPhong, SDT, NgayBc. 
--Trước khi chèn một bản ghi mới vào bảng NHAN_VIEN với danh sách giá trị là giá trị của các biến phải kiểm tra xem MaPhong đã tồn tại bên bảng PHONG chưa, nếu chưa trả ra 0.
	CREATE PROCEDURE SP_ThemNhanVien
		@MaNV CHAR(5),
		@HoTen NVARCHAR(40),
		@NgaySinh DATE,
		@GioiTinh NVARCHAR(3),
		@Luong INT,
		@MaPhong CHAR(3),
		@SDT CHAR(10),
		@NgayBC DATE
	AS
		BEGIN
			--Check MAPHONG is already exist 
			IF NOT EXISTS (SELECT 1 FROM PHONG WHERE MAPHONG = @MaPhong)
			BEGIN
				RETURN 0; --MAPHONG is not exists
			END

			--Insert Staff if MAPHONG is alreadt exists
			INSERT INTO NHANVIEN(MANV, HOTEN,NGAYSINH,GIOITINH,LUONG,MAPHONG,NGAYBC)
			VALUES(@MaNV,@HoTen,@NgaySinh,@GioiTinh,@Luong,@MaPhong,@NgayBC);
			RETURN 1; --Insert succeccfully
		END;
	GO

--2. Sửa thủ tục ở câu một kiểm tra xem thêm MaNV được chèn vào có trùng với MaNV nào đó có trong bảng không. 
	CREATE PROCEDURE SP_ThemNhanVien_V2
		@MaNV CHAR(5),
		@HoTen NVARCHAR(40),
		@NgaySinh DATE,
		@GioiTinh NVARCHAR(3),
		@Luong INT,
		@MaPhong CHAR(3),
		@SDT CHAR(10),
		@NgayBC DATE
	AS
		BEGIN
			--Check MANHANVIEN is already exists
			IF EXISTS (SELECT 1 FROM NHANVIEN WHERE MANV = @MaNV)
			BEGIN
				RETURN 0; --MANV is exists --Nếu MaNV đã tồn tại trả ra 0, 

			END
			--Check MAPHONG is already exists
			IF NOT EXISTS (SELECT 1 FROM PHONG WHERE MAPHONG=@MaPhong)
			BEGIN
				RETURN 1;--MAPHONG is not exists --nếu MaPhong chưa tồn tại trả ra 1.
			END
			--Ngược lại cho phép chèn bản ghi.
			--Insert Staff if MAPHONG is alreadt exists
			INSERT INTO NHANVIEN(MANV, HOTEN,NGAYSINH,GIOITINH,LUONG,MAPHONG,NGAYBC)
			VALUES(@MaNV,@HoTen,@NgaySinh,@GioiTinh,@Luong,@MaPhong,@NgayBC);
			RETURN 2; --Insert succeccfully 
		END;
	GO
 
--3. Tạo SP cập nhật trường SDT cho các nhân viên (thủ tục có hai tham số đầu vào gồm mã nhân viên, số điện thoại). Nếu không tìm thấy bản ghi cần cập nhật trả ra giá trị 0.
CREATE PROCEDURE SP_CapNhapSDT
	@MaNV CHAR(5),
	@SDT CHAR(10)
AS
	BEGIN
		--Check Staff is already exists
		IF NOT  EXISTS (SELECT * FROM NHANVIEN WHERE MANV = @MaNV)
		BEGIN 
			RETURN 0; --There is not found Staff
		END
		--Ngược lại, cho phép cập nhật.
		--Update Phonenumber 
		UPDATE NHANVIEN
		SET SDT = @SDT
		WHERE MANV = @MaNV;

		RETURN 1; --Update successfully
	END;
GO

--4. Tạo thủ tục có2
--Đầu vào: Tuoi1, Tuoi2
--Đầu ra: tổng số nhân viên trong cơ quan có độ tuổi trong khoảng Tuoi1 và Tuoi2.
	CREATE PROCEDURE SP_DemNhanVienTheoTuoi
		@Tuoi1 INT,
		@Tuoi2 INT,
		@TongSoNhanVien INT OUTPUT
	AS
	BEGIN
		--Tính tổng số nhân viên có độ tuổi trong khoảng Tuoi1 - Tuoi2
		SELECT @TongSoNhanVien = COUNT(*)
		FROM NHANVIEN
		WHERE DATEDIFF(YEAR,NGAYSINH,GETDATE()) BETWEEN @Tuoi1 AND @Tuoi2;
	END;
	GO
--Gọi thủ tục này và lấy kết quả
	DECLARE @SoLuong INT;
	EXEC SP_DemNhanVienTheoTuoi 25,30, @SoLuong OUTPUT;
	PRINT @SoLuong;

--5. Tạo thủ tục có
--Đầu vào: TenNN
--Đầu ra: tổng số lượng nhân viên đã học ngoại ngữ này.
	CREATE PROCEDURE SP_DemNhanVienHocNgoaiNgu
		@TenNN NVARCHAR(20),
		@TongSoLuong INT OUTPUT
	AS
	BEGIN
    -- Đếm số nhân viên học ngoại ngữ cụ thể
    SELECT @TongSoLuong = COUNT(DISTINCT TDNN.MANV)
    FROM TDNN
    JOIN DMNN ON TDNN.MANN = DMNN.MANN
    WHERE DMNN.TENNN = @TenNN;
	END;
	GO
	
DECLARE @SoLuong INT;
EXEC SP_DemNhanVienHocNgoaiNgu N'Anh',@SoLuong OUTPUT;
PRINT @SoLuong;

	---------------------BONUS-------------------------
	CREATE PROCEDURE SP_DemNhanVienHocNgoaiNguNhat
		@TongSoLuong INT OUTPUT
	AS
	BEGIN
	--Đếm số nhân viên học ngoại ngữ cụ thể
	SELECT @TongSoLuong = COUNT(DISTINCT TDNN.MANV)
	FROM TDNN
	JOIN DMNN ON TDNN.MANN = DMNN.MANN
	WHERE DMNN.TENNN=N'Nhật';
	END;
	GO
	DROP PROCEDURE SP_DemNhanVienHocNgoaiNguNhat

DECLARE @SoLuong INT;
EXEC SP_DemNhanVienHocNgoaiNguNhat @SoLuong OUTPUT;
PRINT @SoLuong;


--III. Ràng buộc
--Trên CSDL QLNV của bài thực hành quản lý nhân viên thêm các ràng buộc sau:
--1. Tên phòng trong bảng PHONG là duy nhất.
ALTER TABLE PHONG 
ADD CONSTRAINT UQ_TENPHONG UNIQUE (TENPHONG)

--2. Tên ngoại ngữ trong bảng DM ngoại ngữ là duy nhất
ALTER TABLE DMNN
ADD CONSTRAINT UQ_TENNGOAINGU UNIQUE (TENNN)
--3. Trường lương trong bảng nhân viên luôn>=0 và nhận giá trị mặc định là 0.
ALTER TABLE NHANVIEN
ADD CONSTRAINT CK_LUONG CHECK (LUONG >= 0)
ALTER TABLE NHANVIEN
ADD CONSTRAINT DF_LUONG DEFAULT 0 FOR LUONG;

--4. Trường MAPHONG trong bảng NHAN_VIEN tham chiếu đến MAPHONG trong bảng PHONG và cho phép cập nhật và xoá tham chiếu.
ALTER TABLE NHANVIEN
DROP CONSTRAINT FK_NHANVIEN_PHONG;

--Do khi tạo Database có cài đặt MAPHONG trong bảng NHANVIEN là NOT NULL nên sử dụng đoạn lệnh này
ALTER TABLE NHANVIEN ALTER COLUMN MAPHONG CHAR(3) ;

ALTER TABLE NHANVIEN
ADD CONSTRAINT FK_NHANVIEN_PHONG
FOREIGN KEY (MAPHONG) REFERENCES PHONG(MAPHONG)
ON UPDATE CASCADE
ON DELETE SET NULL

--5. Trường MANV, MANN trong bảng TDNN lần lượt tham chiếu đến các trường MANV trong bảng NHAN_VIEN và MANN trong bảng DMNN. Các tham chiếu này cho phép cập nhật và xoá tự động.
ALTER TABLE TDNN
DROP CONSTRAINT FK_TDNN_NHANVIEN, FK_TDNN_DMNN

ALTER TABLE TDNN
ADD CONSTRAINT FK_TDNN_NHANVIEN
FOREIGN KEY (MANV) REFERENCES NHANVIEN(MANV)
ON UPDATE CASCADE
ON DELETE CASCADE;

ALTER TABLE TDNN
ADD CONSTRAINT FK_TDNN_DMNN
FOREIGN KEY (MANN) REFERENCES DMNN(MANN)
ON UPDATE CASCADE
ON DELETE CASCADE;

--6. Trường TDO trong bảng TDNN chỉ nhận một trong các giá trị A, B, C, D, E, F và mặc định nhận giá trị A.
ALTER TABLE TDNN
ADD CONSTRAINT CK_TDO CHECK (TDO IN ('A','B','C','D','E','F'));

ALTER TABLE TDNN
ADD CONSTRAINT DF_TDO DEFAULT 'A' FOR TDO;
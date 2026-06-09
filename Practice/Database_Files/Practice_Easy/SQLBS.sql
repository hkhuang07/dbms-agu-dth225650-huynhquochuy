--Câu 1
USE QLBSach

CREATE TABLE ChamCongNV(
	[MaNV] [char](4) NOT NULL,
	[HoLot] [nvarchar](25) NULL,
	[TenNV] [nvarchar](10) NULL,
	[Phai] [nvarchar](3) NULL,
	[NgaySinh] [smalldatetime] NULL,
	[DiaChi] [nvarchar](40) NULL,
	[CongViec] [nvarchar](20) NULL,
	primary key (Manv)
)

--Câu 3
Alter table ChamCongNV add NgayCong int
Alter table ChamCongNV add DonGiaGiaCong int
--Câu 4
Alter table ChamCongNV drop column HoLot
Alter table ChamCongNV drop column TenNV
Alter table ChamCongNV drop column Phai
Alter table ChamCongNV drop column NgaySinh
Alter table ChamCongNV drop column DiaChi
--Câu 5
Alter table HOADON add NGAYLAPHD char(10)
--Câu 6
Alter table HOADON alter Column NGAYLAPHD datetime
--Câu7
rename table ChamCongNV rename to Bangluong;
--Câu 8
delete from NHANVIEN  
delete from HOADON







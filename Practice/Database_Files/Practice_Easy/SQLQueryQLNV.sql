--Tao CSDL QLNV
CREATE DATABASE QLNV on
(
	name = QLNVdata,
	filename = 'F:\Study\DATABASE\QLNV\QLNVd.mdf',
	size = 10,
	maxsize = 100,
	filegrowth = 5
)
log on
(
	name = QLNVlog,
	filename = 'F:\Study\DATABASE\QLNV\QLNVl.ldf',
	size = 10,
	maxsize = 100,
	filegrowth = 5
)
-- Su dung CSDL
use QLNV
--Tao Bang
--Bang Nhan Vien
Create table NHANVIEN
(
	Manv char(5) check(manv like '[A-Z][A-Z][0-9][0-9][0-9]'),
	--2 ki tu chu 3 ki tu so
	Hotlot char(8) not null,
	Ten nvarchar(32) not null,
	Luong float, check(luong >0),
	Phai char(3),
	Macv char(3),
	Mapb char(2),
	Maql char(5),
	Primary Key (Manv)
)
--Bang Cong Viec
Create table CONGVIEC
(
	Macv char(3),
	Tencv nvarchar(16) unique not null,
	primary key (Macv)
)
--Bang Phong
Create table PHONG
(
	Maphg char(2),
	Tenphg char(16) unique not null,
	Primary key (Maphg)
)
--Thiet Lap Khoa Ngoai
Alter table NHANVIEN Add constraint FK_NHANVIEN_CONGVIEC Foreign Key (Macv) References CONGVIEC (Macv)
Alter table NHANVIEN Add Constraint FK_NHANVIEN_PHONG Foreign Key (Mapb) References PHONG (Maphg)
--Nhap Du Lieu Vao Bang
--Nhap du lieu bang PHONG
Select * From PHONG
Insert Into PHONG values ('01',N'Giam Doc') 
Insert Into PHONG values ('02',N'Pho Giam Doc')
Insert Into PHONG values ('03',N'Thu Ky')
Insert Into PHONG values ('04',N'IT')
Insert Into PHONG values ('05',N'TEST')
--Nhap du lieu vao bang CONGVIEC
Select * From CONGVIEC
Insert Into CONGVIEC values ('D01',N'Lap Trinh N1')
Insert Into CONGVIEC values ('D02',N'Lap Trinh N2')
Insert Into CONGVIEC values ('T01',N'Kiem Thu')
Insert Into CONGVIEC values ('S01',N'Thu Ngan')
--Nhap du lieu bang NHANVIEN
Select * From NHANVIEN
Insert Into NHANVIEN values ('QL001','Huang',N'Guo Hui',21.1,'Nam','D01','01','QL001')











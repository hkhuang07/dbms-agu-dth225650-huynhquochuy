CREATE DATABASE QLHH on
(
	name = QLHHdata,
	filename = 'F:\Study\DATABASE\QLHH\QLHHd.mdf',
	size =10,
	maxsize = 50,
	filegrowth = 5
)
log on
(
	name = QLHHlog,
	filename = 'F:\Study\DATABASE\QLHH\QLHHl.ldf',
	size = 10,
	maxsize =50,
	filegrowth =5
)
use QLHH

Create Table KH
(
	Makh char(4) check(Makh like '[A-Z][A-Z][0-9][0-9]'),
	Phai tinyint check(Phai = 0 or Phai = 1),
	Loaikh nvarchar(6) check(Loaikh = N'Đại lý' or Loaikh = N'Sỉ' or Loaikh = N'Lẻ'),
	Primary key (Makh)
)
Create Table NCC
(
	Mancc char(4) check(Mancc like '[A-Z][A-Z][A-Z][A-Z]'),
	Tenncc nvarchar(32) unique not null,
	Diachi nvarchar(64),
	Dthoai char(16)
	Primary key(Mancc)
)
Create Table HH
(
	Mahh char(5) check(Mahh like '[A-Z][A-Z][0-9][0-9][0-9]'),
	Tenhh nvarchar(32) unique not null,
	Donvitinh varchar(8),
	Dongia int,
	Mancc char(4),
	Primary key (Mahh)
)
Create Table HD
(
	Mahd  char(8) not null,
	Makh char(4),
	Ngaymua Date,
	Primary key (Mahd)
)
Create Table CTHD
(
	Mahd char(8) not null, 
	Mahh char(5),
	Soluong int check(Soluong >=1),
	Primary key (Mahd,Mahh)
)
Alter table HH add constraint fk_HH_NCC foreign key (Mancc) References NCC (Mancc)
Alter table HD add constraint fk_HD_KH foreign key (Makh) References KH (MaKh)
Alter table CTHD add constraint fk_CTHD_HH foreign key (Mahh) References HH (Mahh)
Alter table CTHD add constraint fk_CTHD_HD1 foreign key (Mahd) References HD (Mahd)

Select * from KH
Insert into KH values ('KH01',1,N'Đại lý')
Insert into KH values ('KH02',1,N'Sỉ')
Insert into KH values ('KH03',1,N'Lẻ')


Select * from NCC
Insert into NCC values ('TPLX',N'TP Long Xuyên',N'HIGHLANDS COFFEE','0924202149')
Insert into NCC values ('TPCL',N'TP Cao Lãnh',N'HIGHLANDS COFFEE 1040','0924202148')
Insert into NCC values ('TPCT',N'TP Cần Thơ',N'HIGHLANDS COFFEE 1041','0924202149')

Select * from HH
Insert into HH values ('SR001',N'Sua Rich NDC','dong',460000,'TPLX')
Insert into HH values ('SD001',N'Sua Dac','dong',380000,'TPLX')
Insert into HH values ('ST001',N'Sua Tuoi','dong',360000,'TPLX')
Insert into HH values ('DT001',N'Duong Tinh','dong',300000,'TPCT')


update HH 
set Donvitinh = 'dong'
where  donvitinh='đồng'

delete from  HH
where Mahh='DT001'

Select * from HD
Insert into HD values ('HDHH0001','KH01','10/23/2023')
Insert into HD values ('HDHH0002','KH02','10/24/2023')
Insert into HD values ('HDHH0003','KH03','10/25/2023')

Select * from CTHD
Insert into CTHD values ('HDHH0001','SR001',30)
Insert into CTHD values ('HDHH0002','SD001',40)
Insert into CTHD values ('HDHH0003','ST001',20)

sp_pkeys CTHD





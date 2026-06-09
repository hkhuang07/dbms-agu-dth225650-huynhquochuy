--TAO CO SO DU LIEU:
CREATE DATABASE	QLSV on
(
	name = QLSVdata,
	filename = 'F:\Study\DATABASE\QLSV\QLSVd.mdf',
	size = 10,
	maxsize = 100,
	filegrowth = 5
) 
log on
(
	name = QLSVlogdata,
	filename = 'F:\Study\DATABASE\QLSV\QLSVlog.ldf',
	size = 10,
	maxsize =100,
	filegrowth = 5
)
-- DUNG CSDL QLSV
use QLSV
--Tao bang
--Svien
CREATE TABLE SVIEN
(
	masv char(4) check(masv like '[A-Z][0-9][0-9][0-9]'), --gom mot chu ba so
	ten nvarchar(25) not null, --khong duoc rong
	nam tinyint,
	kha varchar(10) not null default ('CNTT'),
	primary key(masv),
)
--Dkien
CREATE TABLE DKIEN
(
	mamh char(6),
	mamhtruoc char(6),
	primary key (mamh, mamhtruoc)
)
--KETQUA
CREATE TABLE KETQUA
(
	masv char(4),
	mahp char(6),
	diem decimal(3,1) check(diem>=0 and diem <= 10),
	primary key (masv, mahp)
)
--HOCPHAN
CREATE TABLE HOCPHAN
(
	mahp char(6),
	mamh char(6),
	hocky tinyint,
	namhoc char(9),
	GV char(10)
	primary key (mahp)
)
--MHOC
CREATE TABLE MHOC 
(
	mamh char(6) check(mamh like '[A-Z][A-Z][A-Z][0-9][0-9][0-9]'),
	tenmh nvarchar(30) unique not null, --duy nhat va khong duoc rong
	sotinchi tinyint check(sotinchi >=1 and sotinchi <=10),
	khoa varchar(10)
	primary key (mamh)
)
--Khoa Ngoai
--HOCPHAN(mamh) -> MHOC(Mamh)
AlTER TABLE HOCPHAN ADD CONSTRAINT FK_HOCPHAN_MHOC FOREIGN KEY (mamh) 
REFERENCES MHOC(mamh) 
--KETQUA(mahp) -> HOCPHAN(mahp)
alTER TABLE KETQUA ADD CONSTRAINT FK_KETQUA_HOCPHAN FOREIGN KEY (mahp)
REFERENCES HOCPHAN(mahp)
--KETQUA(masv) -> SVIEN(masv)
alTER TABLE KETQUA ADD CONSTRAINT FK_KETQUA_SVIEN FOREIGN KEY (masv)
REFERENCES SVIEN(masv)
--DKIEN(mamh)->MHOC(mamh)
alTER TABLE DKIEN ADD CONSTRAINT FK_DKIEN_MHOC FOREIGN KEY (mamh)
REFERENCES MHOC(mamh)
--DKIEN(mamhtruoc) -> MHOC(mamh)
alTER TABLE DKIEN ADD CONSTRAINT FK_DKIEN_MHOCTRUOC FOREIGN KEY (mamhtruoc)
REFERENCES MHOC(mamh)

--Nhap Du Lieu SVien, DKien, HOCPHAN, KETQUA...
--SVIEN
insert into SVIEN values ('S001',N'Nguyễn Hồng Sơn',1,'SP')
insert into SVIEN (masv,ten,nam) values ('C011', N'Ngô Thanh Hà',1)
select *from SVIEN
--MHOC
select *from MHOC
insert into MHOC values ('CON104', N'Mạng Máy Tính',2,'CNTT')
insert into MHOC values ('COS111', N'Toán Rời Rạc',2,'CNTT') 
insert into	MHOC values ('COS301', N'Lập Trình Căn Bản',3,'CNTT')
insert into MHOC values ('COS312', N'Cấu Trúc Dữ Liệu',3,'CNTT')
insert into MHOC values ('ENG101', N'Anh Văn 1', 4, 'SP')
insert into MHOC values ('ENG102', N'Anh Văn 2', 4, 'SP')
--DKIEN
select *from DKIEN
insert into DKIEN values ('COS312','COS111')
insert into DKIEN values ('COS312','COS301')
insert into DKIEN values ('ENG102','ENG101')
--HOCPHAN
select *from HOCPHAN
insert into HOCPHAN values (1,'COS301',1,'2022-2023','Duy')
insert into HOCPHAN values (2,'ENG101',1,'2022-2023','Trang')
insert into HOCPHAN values (3,'ENG102',2,'2022-2023','Nam')
insert into HOCPHAN values (4,'COS111',1,'2023-2024','Duy')
insert into HOCPHAN values (5,'COS301',1,'2023-2024','Lộc')
insert into HOCPHAN values (6,'ENG102',1,'2023-2024','Thúy')
insert into HOCPHAN values (7,'COS104',1,'2024-2024','Huy')
--KETQUA
select *from KETQUA
insert into KETQUA values ('C010',1,9.0)
insert into KETQUA values ('C010',2,7.5)
insert into ketqua values ('C010',3,6.0)
insert into ketqua values ('C011',1,8.0)
insert into ketqua values ('C011',4,9.0)
insert into ketqua values ('C011',6,7.5)
insert into ketqua values ('S001',2,5.5)
insert into ketqua values ('S001',6,7.5)





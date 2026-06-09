--TẠO CƠ SỞ DỮ LIỆU
Create Database QLDT on
(
	name = QLDTdata,
	filename = 'F:\QLDTd.mdf',
	size = 10,
	maxsize = 100,
	filegrowth = 5
)
log on
(
	name = QLDTlog,
	filename = 'F:\QLDTl.ldf',
	size = 10,
	maxsize =100,
	filegrowth = 5
)
use QLDT

--TẠO BẢNG
Create Table GIAOVIEN
(
	Magv char(6) unique check(Magv like '[0-9][0-9][.][0-9][0-9][0-9]'),
	Hoten nvarchar(64),
	Phai char(3) check(Phai = 'F' or Phai ='M') default ('F'),
	Ngaysinh date,
	Email varchar(32) unique check(Email like '%@%' and Email not like '% %'),
	Sdt varchar(10) unique,
	Mabm char(2) check(Mabm like '[A-z][A-z]'),
	Primary key (Magv)
)
Create Table BOMON
(
	Mabm char(2) check(Mabm like '[A-z][A-z]'),
	Tenbm nvarchar(32) unique not null,
	Makh char(6),
	primary key (Mabm)
)
Create Table KHOA 
(
	Makh char(6) unique ,
	TenKhoa nvarchar(32),
	MaTrKhoa char(6), 
	NgNhChuc date,
	primary key (Makh)
)
Create Table DETAI
(
	Madt char(6) unique not null check(Madt like '[A-Z][A-Z][.][0-9][0-9][0-9]'),
	Tendt nvarchar(64),
	Kinhphi int check (Kinhphi <= 50),
	Ngaybd	Date,
	Ngaykt	Date,
	SLThanhVien int,
	LoaiDt nvarchar(10) check(LoaiDt in (N'Cấp tỉnh',N'Cấp trường',N'Cấp khoa')),
	TTrang nvarchar(14) check(TTrang in (N'đang thực hiện',N'gia hạn thêm',N'đã nghiệm thu')),
	primary key (Madt)
) 
Create Table PHCONG
(
	Stt int identity (1,1) not null ,
	Magv char(6),
	Madt char(6),
	ChuNhiemDt char(1),
	primary key (Stt)
)
--TAO KHOA NGOAI
Alter table GIAOVIEN add constraint FK_GIAOVIEN_BOMON foreign key (Mabm) References BOMON (Mabm)
Alter table BOMON add constraint FK_BOMON_KHOA foreign key (Makh) References KHOA (Makh)
Alter table PHCONG add constraint FK_PHCONG_GIAOVIEN foreign key (Magv) References GIAOVIEN (Magv)
Alter table PHCONG add constraint FK_PHCONG_DETAI foreign key (Madt) References DETAI (Madt)
Alter table KHOA add constraint FK_KHOA_GIAOVIEN foreign key (MaTrKhoa) References GIAOVIEN (Magv)
--CÂU 1: 
--NHAP DU LIEU
--BẢNG ĐỀ TÀI(Nhập 1)
Select * from DETAI
Insert into DETAI values ('DA.001',N'Mô Hình Kinh Tế Lượng',2,'10/27/2023','11/30/2023',5,N'Cấp trường',N'đang thực hiện')
Insert into DETAI values ('SP.001',N'Kịch Hồi Trống Cổ Thành',2,'10/26/2023','11/30/2023',5,N'Cấp trường',N'đang thực hiện')
Insert into DETAI values ('SP.002',N'Hợp Chất Kháng Từ',3,'10/26/2023','11/30/2023',5,N'Cấp khoa',N'đã nghiệm thu')
Insert into DETAI values ('DA.002',N'Nhân Bản Gà',5,'10/30/2023','11/30/2023',5,N'Cấp tỉnh',N'đang thực hiện')
Insert into DETAI values ('SP.003',N'Robot AI',10,'10/26/2023','11/30/2023',6,N'Cấp tỉnh',N'gia hạn thêm')
--BẢNG GIÁO VIÊN ( Mabm = null ) (Nhập 2)
Select * from GIAOVIEN
Insert into GIAOVIEN values ('01.001',N'Lê Công Chính','M','1/5/1985','lecongchinh@teacher.com','0934216311',null)
Insert into GIAOVIEN values ('01.002',N'Nguyễn Hữu Trí','M','1/6/1985','nguyenhuutri@teacher.com','0363485127',null)
Insert into GIAOVIEN values ('01.003',N'Dạ Nguyệt','F','12/16/1985','danguyet@teacher.com','0805011090',null)
Insert into GIAOVIEN values ('01.004',N'Hoàng Châu','F','3/8/1985','hoangchau@teacher.com','0000000004',null)
Insert into GIAOVIEN values ('01.005',N'Hồ Thu Lệ','F','10/20/1985','hothule@teacher.com','0869645233',null)
--BẢNG PHÂN CÔNG(Nhập 3)
Select * from PHCONG
Insert into PHCONG values('01.001','SP.003',1)
Insert into PHCONG values('01.002','DA.002',' ')
Insert into PHCONG values('01.003','SP.001',1)
Insert into PHCONG values('01.004','DA.001',1)
Insert into PHCONG values('01.005','SP.002',1)
--BẢNG KHOA(Nhập 4)
Select * from KHOA
Insert into KHOA values ('CNSH01',N'Công Nghệ Sinh Học','01.005','04/01/2018')
Insert into KHOA values ('CNTT01',N'Công Nghệ Thông Tin','01.001','03/01/2018')
Insert into KHOA values ('KHYD01',N'Y','01.002','12/01/2018')
Insert into KHOA values ('KTTC01',N'Kinh Tế','01.004','10/01/2018')
Insert into KHOA values ('NGQT01',N'Ngoại Ngữ','01.003','06/01/2018')
--BẢNG BỘ MÔN(Nhập 5)
Select * from BOMON
Insert into BOMON values ('TW',N'Trung Văn HSK1','NGQT01')
Insert into BOMON values ('KT',N'Kinh Tế Lượng','KTTC01')
Insert into BOMON values ('HH',N'Hóa Học Đại Cương','CNSH01')
Insert into BOMON values ('DS',N'Cấu Trúc Dữ Liệu','CNTT01')
Insert into BOMON values ('YH',N'Y Học Đại Cương','KHYD01')
--Cập nhật Mã bộ môn vào giá trị null
Select * from GIAOVIEN
update GIAOVIEN set Mabm = 'DS' where Magv ='01.001'
update GIAOVIEN set Mabm = 'YH' where Magv ='01.002'
update GIAOVIEN set Mabm = 'TW' where Magv ='01.003'
update GIAOVIEN set Mabm = 'KT' where Magv ='01.004'
update GIAOVIEN set Mabm = 'HH' where Magv ='01.005'
--CÂU 2
update KHOA set NgNhChuc = '09/01/2018' where NgNhChuc ='10/01/2018'
update BOMON set Tenbm = N'Data Structure' where Mabm='DS'
update GIAOVIEN set Sdt='0367456812' where Magv ='01.004'
update DETAI set Tendt= N'Thuốc Tăng Trưởng Ngô SH7.0' where Madt='DA.002'
update PHCONG set ChuNhiemDt=1 where ChuNhiemDt = ''
--CÂU 3 

--CÂU 4
--Tạo User42 Bằng Lệnh
Create login user42 with password = '422';
Create user user42 for login user42
--Cấp Quyền Thêm, Xóa, Sửa
use QLDT
go
Grant SELECT, INSERT, DELETE, UPDATE on DETAI to user42
--Xóa Tài Khoản Người Dùng
Drop user user42
Drop login user42
--CÂU 5
	--Test Kiểm Chứng: 
	Select * From GIAOVIEN
	Insert into GIAOVIEN values ('01.006',N'Thẩm Trang','F','12/25/1985','thamtrang@teacher.com','0957458125','HH')
	update GIAOVIEN set Ngaysinh = N'12/25/1990' where Magv ='01.006'
	delete from GIAOVIEN where Magv = '01.006'

	Select * From DETAI
	Insert into DETAI values ('SP.004',N'Thuốc Kháng Rầy SH4.0',3,'10/29/2023','11/30/2023',5,N'Cấp tỉnh',N'đang thực hiện')
	update DETAI set Tendt = N'Thuốc Kháng Thán Thư SH4.0' where Madt ='SP.004'
	delete from DETAI where Madt='SP.004'



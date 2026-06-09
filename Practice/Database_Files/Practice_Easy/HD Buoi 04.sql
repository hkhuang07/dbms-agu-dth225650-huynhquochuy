--BUOI05
use QLDeAn
--1.	Tìm các nhân viên làm việc ở phòng số 4 
Select *  
from NHANVIEN n
where n.PHG=4

--2.	Tìm các nhân viên có mức lương trên 3000 
select * 
from NHANVIEN n
where n.LUONG>3000

--3.	Tìm các nhân viên có mức lương trên 2500 ở phòng 4 hoặc các nhân viên có mức lương trên 3000 ở phòng 5 
select *
from NHANVIEN n
where n.LUONG>2500 and n.PHG=4 or n.LUONG>3000 and n.PHG=5

--4.	Cho biết họ tên đầy đủ của các nhân viên ở TP HCM 
select n.HONV +' '+ n.TENLOT +' '+ n.TENNV as 'Họ và Tên',n.DCHI
from NHANVIEN n
where n.DCHI like '%HCM%'

--5.	Cho biết họ tên đầy đủ của các nhân viên có họ bắt đầu bằng ký tự ‘N’ 
select n.HONV + n.TENLOT + n.TENNV as 'HO N'
from NHANVIEN n
where n.HONV like 'N%'

--6.	Cho biết ngày sinh và địa chỉ của nhân viên Dinh Ba Tien.
select n.NGSINH,n.DCHI
from NHANVIEN n
where n.HONV ='Dinh' and  n.TENLOT ='Ba' and n.TENNV = 'Tien'

--7.	Cho biết các nhân viên có năm sinh trong khoảng 1960 đến 1965
select *
from NHANVIEN n
where year(NGSINH) between 1960 and 1965

--8.	Cho biết các nhân viên và năm sinh của nhân viên
select n.HONV +' '+ n.TENLOT +' '+ n.TENNV as 'Họ Và Tên',Year(NGSINH) as 'Năm Sinh'
from NHANVIEN n

--9.	Cho biết các nhân viên và tuổi của nhân viên
select n.HONV +' '+ n.TENLOT +' '+ n.TENNV as 'Họ Và Tên',Year(getdate())-Year(NGSINH) as 'Tuổi'
from NHANVIEN n

--10.	Với mỗi phòng ban, cho biết tên phòng ban và địa điểm phòng 
select PHONGBAN.TENPHG,DIADIEM_PHG.DIADIEM
from PHONGBAN,DIADIEM_PHG
where PHONGBAN.MAPHG=DIADIEM_PHG.MAPHG
--11.	Tìm tên những người trưởng phòng của từng phòng ban 
select HONV+ ' ' +TENLOT+ ' ' +TENNV as 'Họ Và Tên Trưởng Phòng'
from PHONGBAN,NHANVIEN
where PHONGBAN.TRPHG=NHANVIEN.MANV

--12.	Tìm tên và địa chỉ của tất cả các nhân viên của phòng ‘Nghien cuu’. 
select TENNV,DCHI
from PHONGBAN,NHANVIEN
where PHONGBAN.MAPHG=NHANVIEN.PHG and TENPHG like 'Nghien cuu'
select * from PHONGBAN

--13.	Với mỗi đề án ở Ha Noi, cho biết tên đề án, tên phòng ban, họ tên và ngày nhận chức của trưởng phòng của phòng ban chủ trì đề án đó. 
select p.TENPHG, n.HONV+' '+n.TENLOT+' '+n.TENNV as 'Họ và Tên',p.NG_NHANCHUC, d.TENDA
from PHONGBAN p, NHANVIEN n, DEAN d
where p.TRPHG=n.MANV and p.MAPHG=d.PHONG and d.DDIEM_DA like 'Ha Noi'

select*
from phongban
select*
from DEAN

--14.	Tìm tên những nữ nhân viên và tên người thân của họ 
select n.TENNV, t.TENTN
from NHANVIEN n, THANNHAN t
where n.MANV=t.MA_NVIEN and n.PHAI like 'Nu'

select * from NHANVIEN
select * from THANNHAN

--15.	Với mỗi nhân viên, cho biết họ tên nv và họ tên người quản lý trực tiếp của nhân viên đó 
	select nv.HONV+ ' ' +nv.TENLOT+ ' ' +nv.TENNV as 'Họ Và Tên nv',ql.HONV+ ' ' +ql.TENLOT+ ' ' +ql.TENNV as 'Họ Và Tên Quản Lí'
	from NHANVIEN nv,NHANVIEN ql
	where nv.MA_NQL=ql.MANV
--16.	Với mỗi nhân viên, cho biết họ tên của nhân viên đó, họ tên người trưởng phòng và họ tên người quản lý trực tiếp của nhân viên đó. 
	select nv.HONV+ ' ' +nv.TENLOT+ ' ' +nv.TENNV as 'Họ Và Tên nv',ql.HONV+ ' ' +ql.TENLOT+ ' ' +ql.TENNV as 'Họ Và Tên Quản Lí',
	tp.HONV+ ' ' +tp.TENLOT+ ' ' +tp.TENNV as 'Họ Và Tên Trưởng Phòng'
	from NHANVIEN nv,NHANVIEN ql,NHANVIEN tp,PHONGBAN pb
	where nv.MA_NQL = ql.MANV and tp.manv = pb.TRPHG and nv.phg = tp.phg

--17.	Tên những nhân viên phòng số 5 có tham gia vào đề án ‘San pham X’ và nhân viên này do ‘Nguyen Thanh Tung’ quản lý trực tiếp. 
	select nv.HONV , nv.TENLOT,nv.TENNV
	from NHANVIEN nv, NHANVIEN ql,DEAN da
	where nv.MA_NQL= ql.MANV and nv.PHG = da.PHONG and nv.PHG = 5 and ql.HONV = N'Nguyễn' and ql.TENLOT=N'Thanh' and ql.TENNV=N'Tùng' and
	da.TENDA like N'Sản Phẩm X'

--18.	Cho biết tên các đề án mà nhân viên Dinh Ba Tien đã tham gia.
	select DEAN.TENDA
	from NHANVIEN,PHANCONG,DEAN
	where NHANVIEN.MANV = PHANCONG.MA_NVIEN and PHANCONG.MADA= DEAN.MADA and HONV = N'Đinh' and TENLOT=N'Bá' and TENNV=N'Tiến'
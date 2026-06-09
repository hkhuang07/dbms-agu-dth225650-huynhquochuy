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
	where nv.MA_NQL=ql.MANV and tp.MANV=pb.TRPHG and nv.PHG=pb.MAPHG

--17.	Tên những nhân viên phòng số 5 có tham gia vào đề án ‘San pham X’ và nhân viên này do ‘Nguyen Thanh Tung’ quản lý trực tiếp. 
	select nv.HONV , nv.TENLOT,nv.TENNV
	from NHANVIEN nv, NHANVIEN ql,DEAN da
	where nv.MA_NQL=ql.MANV and da.PHONG=nv.PHG and nv.PHG=da.PHONG and ql.HONV = 'Nguyen' and ql.TENLOT='Thanh' and ql.TENNV='Tung' and da.TENDA like 'San pham x'

--18.	Cho biết tên các đề án mà nhân viên Dinh Ba Tien đã tham gia.
	select DEAN.TENDA
	from NHANVIEN,PHANCONG,DEAN
	where NHANVIEN.MANV = PHANCONG.MA_NVIEN and PHANCONG.SODA= DEAN.MADA and HONV = N'Đinh' and TENLOT=N'Bá' and TENNV=N'Tiến'
--19. Cho biết số lượng đề án của công ty
	select count(*)
	from DEAN

--20 Cho biết số lượng đề án do phòng 'Nghien Cuu' chủ trì
	select count(*) as N'Số Đề Án Phòng Nghiên Cứu Chủ Trì'
	from DEAN a, PHONGBAN p
	where a.PHONG=p.MAPHG and p.TENPHG = 'Nghien Cuu'

--21 Cho biết lương trung bình của các nữ nhân viên
	select AVG(n.LUONG) as N'Lương Trung Bình Các Nhân Viên Nữ'
	from NHANVIEN n
	where n.PHAI='Nu'

--22 Cho biết số thân nhân của nhân viên 'Dinh Ba Tien'
	select count(*) as N'Số Thân Nhân Của Đinh Bá Tiến'
	from NHANVIEN n, THANNHAN t
	where n.MANV=t.MA_NVIEN and n.HONV='Dinh' and n.TENLOT = 'Ba' and n.TENNV = 'Tien'
	select * from THANNHAN
	select * from NHANVIEN

--23 Với mỗi đề án, liệt kê tên đề án và tổng số giờ làm việc của các nhân viên tham gia.
	select d.TENDA,sum(p.THOIGIAN) as N'Tổng Giờ Làm'
	from DEAN d, PHANCONG p
	where d.MADA=p.SODA
	group by d.TENDA

--24. Với mỗi đề án, cho biết có bao nhiêu nhân viên tham gia đề án đó
	select SODA, count(*)
	from PHANCONG, DEAN
	where PHANCONG.SODA=DEAN.MADA
	group by SODA

--25. Với mỗi nhân viên, cho biết họ và tên nhân viên và số lượng thân nhân
--của nhân viên đó.
	select HONV +' '+ TENLOT +' '+TENNV as N'Họ và Tên', count(*) as N'Số Lượng Thân Nhân' 
	from NHANVIEN, THANNHAN
	where NHANVIEN.MANV=THANNHAN.MA_NVIEN
	group by HONV,TENLOT,TENNV

--26. Với mỗi nhân viên, cho biết họ tên của nhân viên và số lượng đề án mà
--nhân viên đó đã tham gia.
	select HONV +' '+ TENLOT +' '+TENNV as N'Họ và Tên',count(*) as N'Số Đề Án Tham Gia'
	from PHONGBAN,NHANVIEN,DEAN
	where PHONGBAN.TRPHG=NHANVIEN.MANV and PHONGBAN.MAPHG=DEAN.PHONG
	group by HONV,TENLOT,TENNV 

--27. Với mỗi nhân viên, cho biết số lượng nhân viên mà nhân viên đó quản
--lý trực tiếp.
	select MA_NQL,count(*)
	from NHANVIEN
	where MA_NQL is not null
	group by MA_NQL
	
--28. Với mỗi phòng ban, liệt kê tên phòng ban và lương trung bình của
--những nhân viên làm việc cho phòng ban đó.
	select TENPHG, avg(LUONG) as N'Lương Trung Bình'
	from PHONGBAN,NHANVIEN
	where PHONGBAN.MAPHG=NHANVIEN.PHG
	group by TENPHG

--29. Với các phòng ban có mức lương trung bình trên 30,000, liệt kê tên
--phòng ban và số lượng nhân viên của phòng ban đó.
	select TENPHG, count(*) as N'Số lượng nhân viên'
	from PHONGBAN,NHANVIEN
	where PHONGBAN.MAPHG=NHANVIEN.PHG
	group by TENPHG
	having  avg(LUONG) < 30000

--30. Với mỗi phòng ban, cho biết tên phòng ban và số lượng đề án mà
--phòng ban đó chủ trì
	select TENPHG, count(*) as N'Số lượng đề án' 
	from PHONGBAN,DEAN
	where PHONGBAN.MAPHG = DEAN.PHONG
	group by TENPHG 
	
	select * from PHONGBAN
	select * from DEAN

--31. Với mỗi phòng ban, cho biết tên phòng ban, họ tên người trưởng
--phòng và số lượng đề án mà phòng ban đó chủ trì
	select TENPHG, HONV +' '+ TENLOT +' '+TENNV as N'Họ và Tên Trưởng Phòng', count(*) as N'Số đề án chủ trì'
	from PHONGBAN, DEAN, NHANVIEN
	where PHONGBAN.MAPHG=DEAN.PHONG and NHANVIEN.MANV=PHONGBAN.TRPHG
	group by TENPHG,HONV,TENLOT,TENNV
	
--32. Với mỗi phòng ban có mức lương trung bình lớn hơn 40,000, cho biết
--tên phòng ban và số lượng đề án mà phòng ban đó chủ trì.
 	select p.TENPHG, count(distinct d.MADA) as ltb
	from NHANVIEN n, PHONGBAN p,DEAN d
	where p.MAPHG = n.PHG and p.MAPHG=d.PHONG
	group by p.TENPHG
	having AVG(n.LUONG)>3500

--33. Cho biết số đề án diễn ra tại từng địa điểm
	select d.DDIEM_DA,Count(d.MADA) as slda
	from DEAN d
	Group by d.DDIEM_DA

--34. Với mỗi đề án, cho biết tên đề án và số lượng công việc của đề án
--này.
	
--35. Với mỗi công việc trong đề án có mã đề án là 30, cho biết số lượng
--nhân viên được phân công .
go
	select CONGVIEC.TEN_CONG_VIEC,count(*) as 'Số lượng nv phân công'
	from CONGVIEC,PHANCONG
	where CONGVIEC.MADA = PHANCONG.MADA and CONGVIEC.MADA = 30
	group by CONGVIEC.TEN_CONG_VIEC
go
--36. Với mỗi công việc trong đề án có mã đề án là 'Dao Tao', cho biết số
--lượng nhân viên được phân công.
go
	select CONGVIEC.TEN_CONG_VIEC,count(*) as 'Số lượng nv phân công'
	from CONGVIEC,PHANCONG,DEAN
	where CONGVIEC.MADA = PHANCONG.MADA and CONGVIEC.MADA = DEAN.MADA and DEAN.TENDA like N'%Đào Tạo'
	group by CONGVIEC.TEN_CONG_VIEC
go

--37:
	Select HONV +' '+ TENLOT +' '+TENNV 
	from NHANVIEN n,PHONGBAN p
	where p.TRPHG=n.MANV and n.MANV not in (Select t.MA_NVIEN
											from THANNHAN t)
						

--38
	select HONV +' '+ TENLOT +' '+TENNV 
	from NHANVIEN n
	where n.LUONG > (select AVG(n.luong)
					from NHANVIEN n,PHONGBAN p
					where n.PHG=p.MAPHG and p.TENPHG='Nghien Cuu')

--39
	Select p.TENPHG, HONV +' '+ TENLOT +' '+TENNV 
	from PHONGBAN p, NHANVIEN n
	where p.TRPHG = n.MANV and p.MAPHG in ( Select nv.PHG
											From NHANVIEN nv
											Group by nv.PHG	
											having count(*) >= all( Select count (*) as Slnv_Moi_Phong
																	From NHANVIEN n
																	Group by n.PHG))

--40
	select
	from DEAN d, PHONGBAN p
	where d.MADA not in (Select p.SODA		
						from  PHANCONG p
						where p.MA_NVIEN='123456789')
--41
	select HONV +' '+ TENLOT +' '+TENNV, count(*)
	from NHANVIEN n, PHANCONG p, DEAN d
	where n.MANV=p.MA_NVIEN and p.SODA= d.MADA and d.PHONG=4
	group by n.HONV, n.TENLOT,n.TENNV
	having count(*) =(select count(*)
						from DEAN d
						where d.PHONG=4)

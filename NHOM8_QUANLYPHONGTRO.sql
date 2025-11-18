CREATE DATABASE QUANLYPHONGTRO;
USE QUANLYPHONGTRO;
GO
-- Quý
CREATE TABLE dichvuphong (
    id_dich_vu INT PRIMARY KEY,
    ten_dich_vu NVARCHAR(255),
    mo_ta_dv NVARCHAR(255),
    gia_dich_vu DECIMAL(10,2),
    tinh_trang NVARCHAR(50)
);
-- Trung
CREATE TABLE phong (
    id_phong INT PRIMARY KEY,
    ten NVARCHAR(255),
    mo_ta NVARCHAR(255),
    gia DECIMAL(10,2),
    id_dich_vu INT,
    loai_phong NVARCHAR(50),
    tinh_trang INT,
    FOREIGN KEY (id_dich_vu) REFERENCES dichvuphong(id_dich_vu)
);
-- Phong
CREATE TABLE nguoithue (
    id_nguoi_thue INT PRIMARY KEY,
    ten_nguoi_thue NVARCHAR(255),
    so_cmnd NVARCHAR(20),
    ngay_sinh DATE,
    so_dien_thoai NVARCHAR(15),
    email NVARCHAR(255),
    gioi_tinh NVARCHAR(10),
    dia_chi NVARCHAR(255)
);
-- Đạt
CREATE TABLE hopdongthue (
    id_hop_dong INT PRIMARY KEY,
    id_phong INT,
    id_nguoi_thue INT,
	trang_thai NVARCHAR(255),
    ngay_bat_dau DATE,
    ngay_ket_thuc DATE,
    tien_coc DECIMAL(10,2),
    tien_thue_hang_thang DECIMAL(10,2),
    FOREIGN KEY (id_phong) REFERENCES phong(id_phong),
    FOREIGN KEY (id_nguoi_thue) REFERENCES nguoithue(id_nguoi_thue)
);

-- Hoàng
CREATE TABLE hoadondichvu (
    id_hoa_don INT PRIMARY KEY,
    id_hop_dong INT,
    id_dich_vu INT,
    ngay_phat_sinh DATE,
	dien INT,
	nuoc INT,
    thanh_tien DECIMAL(10,2),
    ngay_thu DATE,
    phuong_thuc_thanh_toan NVARCHAR(50),
    FOREIGN KEY (id_hop_dong) REFERENCES hopdongthue(id_hop_dong),
    FOREIGN KEY (id_dich_vu) REFERENCES dichvuphong(id_dich_vu)
);
-- Quý
CREATE TABLE quanly (
    id INT PRIMARY KEY,
    ten_dang_nhap NVARCHAR(255),
    mat_khau NVARCHAR(255)
);





Go
-- Chèn dữ liệu cho bảng dichvuphong
INSERT INTO dichvuphong (id_dich_vu, ten_dich_vu, mo_ta_dv, gia_dich_vu, tinh_trang) VALUES
(1, N'Cơ bản', N'Dịch vụ cơ bản', 3000, N'Hoạt động'),
(2, N'Trung cấp', N'Dịch vụ trung cấp', 10000, N'Hoạt động'),
(3, N'Cao cấp', N'Dịch vụ cao cấp', 20000, N'Hoạt động');

-- Chèn dữ liệu cho bảng phong
INSERT INTO phong (id_phong, ten, mo_ta, gia, id_dich_vu, loai_phong, tinh_trang) VALUES
(1, N'Phòng 101', N'Phòng đơn với đầy đủ tiện nghi', 5000000, 1, N'Đơn', 0),
(2, N'Phòng 102', N'Phòng đôi thoáng mát', 7000000, 2, N'Đôi', 1),
(3, N'Phòng 201', N'Phòng ba người, view đẹp', 9000000, 3, N'Ba người', 0);

-- Chèn dữ liệu cho bảng nguoithue
INSERT INTO nguoithue (id_nguoi_thue, ten_nguoi_thue, so_cmnd, ngay_sinh, so_dien_thoai, email, gioi_tinh, dia_chi) VALUES
(1, N'Nguyễn Văn A', N'0123456789', '1990-01-01', N'0909123456', N'nguyenvana@gmail.com', N'Nam', N'Hà Nội'),
(2, N'Trần Thị B', N'0987654321', '1992-02-02', N'0909234567', N'tranthib@gmail.com', N'Nữ', N'Hồ Chí Minh'),
(3, N'Lê Văn C', N'1234567890', '1994-03-03', N'0909345678', N'levanc@gmail.com', N'Nam', N'Đà Nẵng');

-- Chèn dữ liệu cho bảng hopdongthue
INSERT INTO hopdongthue (id_hop_dong, id_phong, id_nguoi_thue, trang_thai ,ngay_bat_dau, ngay_ket_thuc, tien_coc, tien_thue_hang_thang) VALUES
(1, 2, 1,N'Đang thuê',  '2023-01-01', '2023-12-31',10000000, 7000000),
(2, 1, 2, N'Đã huỷ','2023-02-01', '2023-12-31', 5000000, 5000000),
(3, 3, 3, N'Đang thuê','2023-03-01', '2023-12-31', 15000000, 9000000);

-- Chèn dữ liệu cho bảng hoadondichvu
INSERT INTO hoadondichvu (id_hoa_don, id_hop_dong, id_dich_vu, ngay_phat_sinh, dien,nuoc, thanh_tien, ngay_thu, phuong_thuc_thanh_toan) VALUES
(1, 1, 1, '2023-01-15', 100,100, 300000, '2023-01-20', N'Tiền mặt'),
(2, 2, 2, '2023-02-15', 50,75, 50000, '2023-02-20', N'Chuyển khoản'),
(3, 3, 3, '2023-03-15', 70,25, 140000, '2023-03-20', N'Tiền mặt');

-- Chèn dữ liệu cho bảng quanly
INSERT INTO quanly (id, ten_dang_nhap, mat_khau) VALUES
(1, N'quanly1', N'mkquanly1'),
(2, N'quanly2', N'mkquanly2'),
(3, N'quanly3', N'mkquanly3');

Go
-- Dịch vụ phòng View
CREATE VIEW DichVuPhong_View AS
SELECT 
    phong.id_phong,
    phong.ten AS ten_phong,
    phong.loai_phong,
    phong.gia AS gia_phong,
	dichvuphong.ten_dich_vu AS ten_dich_vu,
	dichvuphong.mo_ta_dv AS mo_ta_dich_vu,
    phong.mo_ta AS mo_ta_phong,
    phong.tinh_trang AS tinh_trang_phong
FROM phong
JOIN dichvuphong ON phong.id_dich_vu = dichvuphong.id_dich_vu;

select * from dichvuphong
select * from phong
select * from DichVuPhong_View


INSERT INTO dichvuphong (id_dich_vu, ten_dich_vu, mo_ta_dv, gia_dich_vu, tinh_trang) 
	VALUES (4, N'Cao cấp', N'wifi, gửi xe, rác, dọn vệ sinh, thang máy, máy giặt', 170000, N'Hoạt động')

INSERT INTO phong (id_phong, ten, mo_ta, gia, id_dich_vu, loai_phong, tinh_trang) VALUES
(4, N'Phòng 401', N'Phòng bốn người ở rộng rãi, nội thất mới', 15000000, 1, N'Bốn người', 0),
(5, N'Phòng 402', N'Thích hợp hộ gia đình muốn tiết kiệm', 20000000, 2, N'Năm người', 1)

update dichvuphong 
	set ten_dich_vu = N'Cơ bản', mo_ta_dv = N'wifi, gửi xe, rác', gia_dich_vu = 100000, tinh_trang = N'Hoạt động'
	where id_dich_vu = 1

update dichvuphong 
	set ten_dich_vu = N'Trung cấp 1', mo_ta_dv = N'wifi, gửi xe, rác, dọn vệ sinh, thang máy', gia_dich_vu = 140000, tinh_trang = N'Hoạt động'
	where id_dich_vu = 2

update dichvuphong 
	set ten_dich_vu = N'Trung cấp 2', mo_ta_dv = N'wifi, gửi xe, rác, dọn vệ sinh, máy giặt', gia_dich_vu = 140000, tinh_trang = N'Hoạt động'
	where id_dich_vu = 3


-- Thông tin hợp đồng View
Create VIEW ThongTinHopDong AS
SELECT hd.id_hop_dong,
       hd.id_phong,
       p.ten AS ten_phong,
       p.mo_ta AS mo_ta_phong,
       p.gia AS gia_phong,
	   dv.id_dich_vu,
       dv.ten_dich_vu,
       dv.mo_ta_dv,
       dv.gia_dich_vu,
	   dv.tinh_trang,
       hd.id_nguoi_thue,
       nt.ten_nguoi_thue,
       nt.so_cmnd,
       nt.ngay_sinh,
       nt.so_dien_thoai,
       nt.email,
       nt.gioi_tinh,
       nt.dia_chi,
       hd.trang_thai,
       hd.ngay_bat_dau,
       hd.ngay_ket_thuc,
       hd.tien_coc,
       hd.tien_thue_hang_thang
FROM hopdongthue hd
JOIN phong p ON hd.id_phong = p.id_phong
JOIN nguoithue nt ON hd.id_nguoi_thue = nt.id_nguoi_thue
LEFT JOIN dichvuphong dv ON p.id_dich_vu = dv.id_dich_vu;



-- Hoá đơn View
create VIEW Thongtinhoadon AS
SELECT 
    hd.id_hoa_don,
    nt.ten_nguoi_thue,
    nt.so_dien_thoai,
    nt.email,
    p.ten,
    p.mo_ta,
    dv.ten_dich_vu,
    dv.mo_ta_dv,
    hd.ngay_phat_sinh,
	hd.ngay_thu,
    hd.dien,
    hd.nuoc,
    hd.thanh_tien,
    hd.phuong_thuc_thanh_toan,
	hd.id_dich_vu,
	hd.id_hop_dong
FROM 
    hoadondichvu hd
JOIN 
    hopdongthue hdt ON hd.id_hop_dong = hdt.id_hop_dong
JOIN 
    nguoithue nt ON hdt.id_nguoi_thue = nt.id_nguoi_thue
JOIN 
    phong p ON hdt.id_phong = p.id_phong
JOIN 
    dichvuphong dv ON hd.id_dich_vu = dv.id_dich_vu;

	select * from thongtinhoadon
	select * from thongtinhoadon where ten_nguoi_thue like '%'
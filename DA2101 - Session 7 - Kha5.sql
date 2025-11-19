create database don_hang;
use don_hang;
create table donhang(
	donhang_id int primary key,
    khach_hang_id int,
    danh_muc varchar(100),
    tong_tien int,
    ngay_dat date,
    trang_thai varchar(50)
);
insert into donhang values 
	(1, 101, 'Dien tu', 15000000, '2023-01-15', 'Hoan thanh'),
	(2, 102, 'Thoi trang', 2500000, '2023-01-20', 'Hoan thanh'),
	(3, 101, 'Dien tu', 8000000, '2023-02-10', 'Hoan thanh'),
	(4, 103, 'Gia dung', 5000000, '2023-02-12', 'Da huy'),
	(5, 102, 'Thoi trang', 3000000, '2023-03-05', 'Hoan thanh'),
	(6, 101, 'Gia dung', 4500000, '2023-03-08', 'Hoan thanh'),
	(7, 104, 'Dien tu', 22000000, '2023-04-18', 'Hoan thanh'),
	(8, 103, 'Thoi trang', 1800000, '2023-04-22', 'Hoan thanh'),
	(9, 102, 'Dien tu', 12000000, '2022-12-10', 'Hoan thanh');

-- Thống kê tổng số tiền chi tiêu cho mỗi khách hàng. Hiển thị id_khach_hang và tổng số tiền của họ, đặt tên cột tổng tiền là tong_chi_tieu. Sắp xếp kết quả theo tổng chi tiêu giảm dần.
select khach_hang_id, 
	SUM(tong_tien) as tong_chi_tieu
	from donhang
group by khach_hang_id;

-- Đếm số lượng đơn hàng theo từng danh mục sản phẩm. Hiển thị danh_muc và số lượng đơn hàng tương ứng, đặt tên cột số lượng là so_luong_don.
select danh_muc, 
	count(*) as so_luong_don
    from donhang
	group by danh_muc;

-- Tìm những khách hàng đã đặt nhiều hơn 1 đơn hàng. Chỉ hiển thị id_khach_hang của những khách hàng này. (Sử dụng GROUP BY và HAVING)
select khach_hang_id from donhang
    group by khach_hang_id
    having count(*) > 1;

-- Liệt kê các danh mục có tổng doanh thu (chỉ tính các đơn 'Hoan thanh') lớn hơn 10,000,000. Hiển thị danh_muc và tong_doanh_thu. (Kết hợp WHERE, GROUP BY, HAVING)
select danh_muc, SUM(tong_tien) as tong_doanh_thu
	from donhang
	where trang_thai = 'hoan thanh'
    group by danh_muc
    having tong_doanh_thu > 10000000;

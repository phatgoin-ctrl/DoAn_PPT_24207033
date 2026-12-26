# Đồ án Thực hành Phương pháp tính

Đề tài: Xây dựng ứng dụng giải các bài toán Phương pháp tính trên MATLAB App Designer.

## Thông tin đồ án

- Môn học: Thực hành phương pháp tính
- Lớp: 24DTV_DKD3
- Giảng viên môn: Thầy Huỳnh Quốc Thịnh, Thầy Lê Việt Dũng
- Sinh viên thực hiện: Phạm Minh Phát
- MSSV: 24207033
- Trường: Đại học Khoa học Tự nhiên, ĐHQG-HCM (HCMUS)
- Hình thức thực hiện: Cá nhân (100%)

## Cấu trúc thư mục

```
DoAn_PPT_24207033/
├── functions/
│   ├── taoHam.m
│   ├── chuoiDaThuc.m
│   ├── chiadoi.m
│   ├── lapdon.m
│   ├── newton_tieptuyen.m
│   ├── noisuy_lagrange.m
│   ├── noisuy_newton.m
│   ├── hoiquy_tuyentinh.m
│   ├── hoiquy_hammu.m
│   ├── hoiquy_mue.m
│   ├── hoiquy_logarit.m
│   ├── daoham_tien.m
│   ├── daoham_lui.m
│   ├── daoham_trungtam.m
│   ├── tichphan_hinhthang.m
│   ├── tichphan_simpson13.m
│   └── tichphan_simpson38.m
├── DoAn_PPT.mlapp
├── App_PPT.m
├── test_all.m
└── README.md
```

## Các nhóm bài toán hỗ trợ

1. Tìm nghiệm phương trình phi tuyến: Chia đôi, Lặp đơn, Newton (tiếp tuyến).
2. Nội suy đa thức: Nội suy Lagrange, Nội suy Newton (bảng tỷ sai phân).
3. Hồi quy dữ liệu: Tuyến tính, Hàm mũ (`a*x^b`), Mũ cơ số e (`a*e^(b*x)`), Logarit (`a + b*ln(x)`).
4. Đạo hàm số: Xấp xỉ tiến, Xấp xỉ lùi, Xấp xỉ trung tâm với bậc sai số `O(h)` và `O(h^2)` (hỗ trợ cả hàm số và bảng dữ liệu).
5. Tích phân số: Hình thang, Simpson 1/3, Simpson 3/8 (hỗ trợ cả hàm số và bảng dữ liệu).

## Hướng dẫn chạy

Mở MATLAB và chuyển thư mục làm việc (`Current Folder`) về thư mục gốc `DoAn_PPT_24207033`.

### 1. Chạy giao diện ứng dụng

Cách 1 - Chạy file App Designer `DoAn_PPT.mlapp` (mở trực tiếp file `DoAn_PPT.mlapp` trong App Designer và nhấn **Run**, hoặc gõ trong Command Window):

```matlab
DoAn_PPT
```

Cách 2 - Chạy trực tiếp file mã nguồn giao diện `App_PPT.m`:

```matlab
App_PPT
```

### 2. Chạy kiểm thử toàn bộ hàm thuật toán

Chạy trong Command Window của MATLAB:

```matlab
test_all
```

Hoặc chạy tự động qua dòng lệnh terminal:

```powershell
matlab -batch "test_all"
```

Nếu muốn gọi riêng từng hàm trong `functions/`:

```matlab
addpath('functions');
f = taoHam('x^4 + 2*x^3 - x - 1');
[nghiem, soLanLap, bangBuocLap] = chiadoi(f, 0, 1, 0.02);
```

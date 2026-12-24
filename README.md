# Do An Phuong Phap Tinh

De tai: Xay dung bo ham thuat toan va ung dung MATLAB cho cac bai toan Phuong phap tinh.

## Thong tin sinh vien

- Ho va ten: Pham Minh Phat
- MSSV: 24207033
- Truong: Dai hoc Khoa hoc Tu nhien, DHQG-HCM (HCMUS)
- Hinh thuc thuc hien: Ca nhan (100%)

## Cau truc thu muc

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
├── test_all.m
└── README.md
```

## Huong dan chay

Mo MATLAB tai thu muc goc cua du an va chay file kiem tra toan bo thuat toan:

```matlab
test_all
```

Hoac chay tu dong qua dong lenh terminal:

```powershell
matlab -batch "test_all"
```

Neu muon goi rieng tung ham trong Command Window, them thu muc `functions` vao duong dan MATLAB:

```matlab
addpath('functions');
f = taoHam('x^4 + 2*x^3 - x - 1');
[nghiem, soLanLap] = chiadoi(f, 0, 1, 0.02);
```

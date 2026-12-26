clc;
clear;
addpath('functions');

fprintf('Bat dau kiem tra cac ham thuat toan...\n\n');

% 1. Chia doi
f1 = taoHam('x^4 + 2*x^3 - x - 1');
[r_cd, it_cd] = chiadoi(f1, 0, 1, 0.02);
fprintf('1. Chia doi: nghiem = %.6f (so lan lap = %d)\n', r_cd, it_cd);
assert(abs(r_cd - 0.8671875) < 1e-4, 'Loi ket qua chia doi');

% 2. Lap don
g2 = taoHam('2 - 0.13*log(x)');
[r_ld, it_ld] = lapdon(g2, 1, 2, 1e-4);
fprintf('2. Lap don: nghiem = %.6f (so lan lap = %d)\n', r_ld, it_ld);
assert(abs(r_ld - 1.9155) < 1e-3, 'Loi ket qua lap don');

% 3. Newton - tiep tuyen
f3 = taoHam('x^4 - 3*x^2 + 75*x - 10000');
[r_nt, it_nt] = newton_tieptuyen(f3, -11, -10, 1e-3);
fprintf('3. Newton tiep tuyen: nghiem = %.6f (so lan lap = %d)\n\n', r_nt, it_nt);
assert(abs(r_nt - (-10.261)) < 1e-3, 'Loi ket qua Newton');

% 4. Noi suy Lagrange va Newton
x_ns = [-2 -1 1 2];
y_ns = [-6 0 0 6];
[coef_lag, y_lag] = noisuy_lagrange(x_ns, y_ns, 1.5);
[coef_new, y_new] = noisuy_newton(x_ns', y_ns', 1.5);
str_lag = chuoiDaThuc(coef_lag);
str_new = chuoiDaThuc(coef_new);
fprintf('4. Noi suy Lagrange: P(x) = %s, P(1.5) = %.4f\n', str_lag, y_lag);
fprintf('   Noi suy Newton:   P(x) = %s, P(1.5) = %.4f\n\n', str_new, y_new);
assert(strcmp(str_lag, 'x^3 - x') && strcmp(str_new, 'x^3 - x'), 'Loi chuoi da thuc noi suy');
assert(abs(y_lag - 1.875) < 1e-9 && abs(y_new - 1.875) < 1e-9, 'Loi gia tri noi suy');

% 5. Hoi quy tuyen tinh
x_hq1 = [6 7 11 15 17 21 23 29 29 37 39];
y_hq1 = [29 21 29 14 21 15 7 7 13 0 3];
[a1, b1, ~, eq1] = hoiquy_tuyentinh(x_hq1, y_hq1);
fprintf('5. Hoi quy tuyen tinh: a = %.5f, b = %.4f (%s)\n', a1, b1, eq1);
assert(abs(a1 - (-0.78055)) < 1e-4 && abs(b1 - 31.0589) < 1e-3, 'Loi hoi quy tuyen tinh');

% 6. Hoi quy ham mu
x_hq2 = [1 2 3 4];
y_hq2 = [3 12 27 48];
[a2, b2, yp2, eq2] = hoiquy_hammu(x_hq2, y_hq2, 5);
fprintf('6. Hoi quy ham mu: a = %.4f, b = %.4f, y(5) = %.4f (%s)\n', a2, b2, yp2, eq2);
assert(abs(a2 - 3) < 1e-9 && abs(b2 - 2) < 1e-9 && abs(yp2 - 75) < 1e-9, 'Loi hoi quy ham mu');

% 7. Hoi quy mu e
x_hq3 = [1 2 3 4];
y_hq3 = 2 * exp(0.5 * x_hq3);
[a3, b3, ~, eq3] = hoiquy_mue(x_hq3, y_hq3);
fprintf('7. Hoi quy mu e: a = %.4f, b = %.4f (%s)\n', a3, b3, eq3);
assert(abs(a3 - 2) < 1e-9 && abs(b3 - 0.5) < 1e-9, 'Loi hoi quy mu e');

% 8. Hoi quy logarit
x_hq4 = [1 2 3 4];
y_hq4 = 1.5 + 2 * log(x_hq4);
[a4, b4, ~, eq4] = hoiquy_logarit(x_hq4, y_hq4);
fprintf('8. Hoi quy logarit: a = %.4f, b = %.4f (%s)\n\n', a4, b4, eq4);
assert(abs(a4 - 1.5) < 1e-9 && abs(b4 - 2) < 1e-9, 'Loi hoi quy logarit');

% 9. Dao ham (ca 2 che do func va data)
f_dh = taoHam('-0.1*x^4 - 0.15*x^3 - 0.5*x^2 - 0.25*x + 1.2');
x_dh = 0:0.25:1;
y_dh = f_dh(x_dh);

dy_tien_f = daoham_tien('func', [], [], f_dh, 0.5, 0.25, 'Oh2');
dy_tien_d = daoham_tien('data', x_dh, y_dh, [], 0.5, [], 'Oh2');
dy_lui_f  = daoham_lui('func', [], [], f_dh, 0.5, 0.25, 'Oh2');
dy_lui_d  = daoham_lui('data', x_dh, y_dh, [], 0.5, [], 'Oh2');
dy_tt_f   = daoham_trungtam('func', [], [], f_dh, 0.5, 0.25, 'Oh2');
dy_tt_d   = daoham_trungtam('data', x_dh, y_dh, [], 0.5, [], 'Oh2');

dy_tien_oh_f = daoham_tien('func', [], [], f_dh, 0.5, 0.25, 'Oh');
dy_tien_oh_d = daoham_tien('data', x_dh, y_dh, [], 0.5, [], 'Oh');
dy_lui_oh_f  = daoham_lui('func', [], [], f_dh, 0.5, 0.25, 'Oh');
dy_lui_oh_d  = daoham_lui('data', x_dh, y_dh, [], 0.5, [], 'Oh');

fprintf('9. Dao ham tai x0 = 0.5, h = 0.25:\n');
fprintf('   Tien O(h^2) (func / data):      %.4f / %.4f\n', dy_tien_f, dy_tien_d);
fprintf('   Lui O(h^2) (func / data):       %.4f / %.4f\n', dy_lui_f, dy_lui_d);
fprintf('   Trung tam O(h^2) (func / data): %.4f / %.4f\n', dy_tt_f, dy_tt_d);
fprintf('   Tien O(h) (func / data):        %.4f / %.4f\n', dy_tien_oh_f, dy_tien_oh_d);
fprintf('   Lui O(h) (func / data):         %.4f / %.4f\n\n', dy_lui_oh_f, dy_lui_oh_d);
assert(abs(dy_tien_f - (-0.859375)) < 1e-6 && abs(dy_tien_d - (-0.859375)) < 1e-6, 'Loi dao ham tien Oh2');
assert(abs(dy_lui_f - (-0.878125)) < 1e-6 && abs(dy_lui_d - (-0.878125)) < 1e-6, 'Loi dao ham lui Oh2');
assert(abs(dy_tt_f - (-0.934375)) < 1e-6 && abs(dy_tt_d - (-0.934375)) < 1e-6, 'Loi dao ham trung tam');
assert(abs(dy_tien_oh_f - (-1.1546875)) < 1e-6 && abs(dy_tien_oh_d - (-1.1546875)) < 1e-6, 'Loi dao ham tien Oh');
assert(abs(dy_lui_oh_f - (-0.7140625)) < 1e-6 && abs(dy_lui_oh_d - (-0.7140625)) < 1e-6, 'Loi dao ham lui Oh');

% 10. Tich phan (ca 2 che do func va data)
f_tp1 = taoHam('1/x');
x_tp1 = linspace(1, 5, 5);
y_tp1 = f_tp1(x_tp1);
I_ht_f = tichphan_hinhthang('func', [], [], f_tp1, 1, 5, 4);
I_ht_d = tichphan_hinhthang('data', x_tp1, y_tp1, [], [], [], []);

x_uneq = [0, 1, 3, 3.5];
y_uneq = 2 * x_uneq + 1;
I_ht_uneq = tichphan_hinhthang('data', x_uneq, y_uneq, [], [], [], []);

f_tp2 = taoHam('1/(1 + x^2)');
x_tp2 = linspace(1, 5, 5);
y_tp2 = f_tp2(x_tp2);
I_s13_f = tichphan_simpson13('func', [], [], f_tp2, 1, 5, 4);
I_s13_d = tichphan_simpson13('data', x_tp2, y_tp2, [], [], [], []);

x_tp3 = linspace(1, 5, 7);
y_tp3 = f_tp2(x_tp3);
I_s38_f = tichphan_simpson38('func', [], [], f_tp2, 1, 5, 6);
I_s38_d = tichphan_simpson38('data', x_tp3, y_tp3, [], [], [], []);
I_exact = atan(5) - pi / 4;

fprintf('10. Tich phan:\n');
fprintf('    Hinh thang 1/x [1,5] (N=4) func / data:  %.4f / %.4f\n', I_ht_f, I_ht_d);
fprintf('    Hinh thang buoc khong deu (2x+1 [0,3.5]): %.4f\n', I_ht_uneq);
fprintf('    Simpson 1/3 1/(1+x^2) (N=4) func / data: %.4f / %.4f\n', I_s13_f, I_s13_d);
fprintf('    Simpson 3/8 1/(1+x^2) (N=6) func / data: %.4f / %.4f (chinh xac = %.4f)\n\n', I_s38_f, I_s38_d, I_exact);
assert(abs(I_ht_f - 1.6833333) < 1e-5 && abs(I_ht_d - I_ht_f) < 1e-12, 'Loi tich phan hinh thang');
assert(abs(I_ht_uneq - 15.75) < 1e-12, 'Loi tich phan hinh thang buoc khong deu');
assert(abs(I_s13_f - 0.5912519) < 1e-5 && abs(I_s13_d - I_s13_f) < 1e-12, 'Loi tich phan Simpson 1/3');
assert(abs(I_s38_f - I_exact) < 5e-3 && abs(I_s38_d - I_s38_f) < 1e-12, 'Loi tich phan Simpson 3/8');

% 11. Kiem tra taoHam voi ln(x) va cac ca bat loi co ban
f_ln = taoHam('2*ln(x) + 1');
val_ln = f_ln([1, exp(1)]);
assert(max(abs(val_ln - [1, 3])) < 1e-12, 'Loi chuyen ln(x) trong taoHam');

err1 = false;
try
    chiadoi(f1, 0, 1, NaN);
catch
    err1 = true;
end
assert(err1, 'Chua bat loi es = NaN');

err2 = false;
try
    tichphan_simpson13('func', [], [], f_tp2, 1, 5, 3);
catch
    err2 = true;
end
assert(err2, 'Chua bat loi N le o Simpson 1/3');

err3 = false;
try
    tichphan_hinhthang('func', [], [], f_tp1, 0, 4, 4);
catch
    err3 = true;
end
assert(err3, 'Chua bat loi chia 0 trong tich phan');

fprintf('11. Kiem tra ln(x) va bat loi (es=NaN, N le, chia 0): OK\n\n');
fprintf('Tat ca cac test deu PASS thanh cong.\n');

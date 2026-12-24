function [a, b, y_pred, eqStr] = hoiquy_tuyentinh(x, y, x_val)
    x = x(:);
    y = y(:);
    if length(x) ~= length(y) || length(x) < 2
        error('Du lieu x va y phai cung do dai va co it nhat 2 diem');
    end

    n = length(x);
    sx = sum(x);
    sy = sum(y);
    sxx = sum(x.^2);
    sxy = sum(x .* y);

    denom = n * sxx - sx^2;
    if abs(denom) < 1e-12
        error('Cac gia tri x khong duoc trung nhau tat ca');
    end

    a = (n * sxy - sx * sy) / denom;
    b = (sy - a * sx) / n;

    if nargin >= 3 && ~isempty(x_val)
        y_pred = a .* x_val + b;
    else
        y_pred = [];
    end

    if b >= 0
        eqStr = sprintf('y = %.6g*x + %.6g', a, b);
    else
        eqStr = sprintf('y = %.6g*x - %.6g', a, abs(b));
    end
end

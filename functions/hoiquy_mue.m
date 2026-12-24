function [a, b, y_pred, eqStr] = hoiquy_mue(x, y, x_val)
    x = x(:);
    y = y(:);
    if length(x) ~= length(y) || length(x) < 2
        error('Du lieu x va y phai cung do dai va co it nhat 2 diem');
    end
    if any(y <= 0)
        error('Du lieu y phai lon hon 0 cho hoi quy mu e');
    end

    % Tuyen tinh hoa ln(y) = ln(a) + b*x
    Y = log(y);
    n = length(x);
    sx = sum(x);
    sy = sum(Y);
    sxx = sum(x.^2);
    sxy = sum(x .* Y);

    denom = n * sxx - sx^2;
    if abs(denom) < 1e-12
        error('Cac gia tri x khong duoc trung nhau tat ca');
    end

    b = (n * sxy - sx * sy) / denom;
    a = exp((sy - b * sx) / n);

    if nargin >= 3 && ~isempty(x_val)
        y_pred = a .* exp(b .* x_val);
    else
        y_pred = [];
    end

    eqStr = sprintf('y = %.6g*exp(%.6g*x)', a, b);
end

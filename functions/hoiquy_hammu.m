function [a, b, y_pred, eqStr] = hoiquy_hammu(x, y, x_val)
    x = x(:);
    y = y(:);
    if length(x) ~= length(y) || length(x) < 2
        error('Du lieu x va y phai cung do dai va co it nhat 2 diem');
    end
    if any(x <= 0) || any(y <= 0)
        error('Du lieu x va y phai lon hon 0 cho hoi quy ham mu');
    end

    % Tuyen tinh hoa ln(y) = ln(a) + b*ln(x)
    X = log(x);
    Y = log(y);
    n = length(X);
    sx = sum(X);
    sy = sum(Y);
    sxx = sum(X.^2);
    sxy = sum(X .* Y);

    denom = n * sxx - sx^2;
    if abs(denom) < 1e-12
        error('Cac gia tri x khong duoc trung nhau tat ca');
    end

    b = (n * sxy - sx * sy) / denom;
    a = exp((sy - b * sx) / n);

    if nargin >= 3 && ~isempty(x_val)
        if any(x_val <= 0)
            error('Gia tri x du doan phai lon hon 0');
        end
        y_pred = a .* (x_val .^ b);
    else
        y_pred = [];
    end

    eqStr = sprintf('y = %.6g*x^(%.6g)', a, b);
end

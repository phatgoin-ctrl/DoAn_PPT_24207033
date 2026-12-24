function [a, b, y_pred, eqStr] = hoiquy_logarit(x, y, x_val)
    x = x(:);
    y = y(:);
    if length(x) ~= length(y) || length(x) < 2
        error('Du lieu x va y phai cung do dai va co it nhat 2 diem');
    end
    if any(x <= 0)
        error('Du lieu x phai lon hon 0 cho hoi quy logarit');
    end

    % Tuyen tinh hoa theo X = ln(x): y = a + b*X
    X = log(x);
    n = length(X);
    sx = sum(X);
    sy = sum(y);
    sxx = sum(X.^2);
    sxy = sum(X .* y);

    denom = n * sxx - sx^2;
    if abs(denom) < 1e-12
        error('Cac gia tri x khong duoc trung nhau tat ca');
    end

    b = (n * sxy - sx * sy) / denom;
    a = (sy - b * sx) / n;

    if nargin >= 3 && ~isempty(x_val)
        if any(x_val <= 0)
            error('Gia tri x du doan phai lon hon 0');
        end
        y_pred = a + b .* log(x_val);
    else
        y_pred = [];
    end

    if b >= 0
        eqStr = sprintf('y = %.6g + %.6g*ln(x)', a, b);
    else
        eqStr = sprintf('y = %.6g - %.6g*ln(x)', a, abs(b));
    end
end

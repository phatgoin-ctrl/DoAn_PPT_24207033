function [coef, y_val] = noisuy_lagrange(x, y, x_val)
    x = x(:);
    y = y(:);
    if length(x) ~= length(y) || length(x) < 2
        error('Du lieu x va y phai cung do dai va co it nhat 2 diem');
    end
    if length(unique(x)) ~= length(x)
        error('Cac moc noi suy x khong duoc trung nhau');
    end

    n = length(x);
    coef = zeros(1, n);

    for i = 1:n
        Li = 1;
        denom = 1;
        for k = 1:n
            if k ~= i
                Li = conv(Li, [1, -x(k)]);
                denom = denom * (x(i) - x(k));
            end
        end
        coef = coef + (y(i) / denom) * Li;
    end

    if nargin >= 3 && ~isempty(x_val)
        y_val = polyval(coef, x_val);
    else
        y_val = [];
    end
end

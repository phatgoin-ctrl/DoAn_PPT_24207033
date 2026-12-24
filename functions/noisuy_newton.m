function [coef, y_val] = noisuy_newton(x, y, x_val)
    x = x(:);
    y = y(:);
    if length(x) ~= length(y) || length(x) < 2
        error('Du lieu x va y phai cung do dai va co it nhat 2 diem');
    end
    if length(unique(x)) ~= length(x)
        error('Cac moc noi suy x khong duoc trung nhau');
    end

    n = length(x);
    dd = zeros(n, n);
    dd(:, 1) = y;

    % Tinh bang ty sai phan
    for j = 2:n
        for i = 1:(n - j + 1)
            dd(i, j) = (dd(i + 1, j - 1) - dd(i, j - 1)) / (x(i + j - 1) - x(i));
        end
    end

    coef = zeros(1, n);
    basis = 1;
    for j = 1:n
        coef(n - j + 1 : n) = coef(n - j + 1 : n) + dd(1, j) * basis;
        if j < n
            basis = conv(basis, [1, -x(j)]);
        end
    end

    if nargin >= 3 && ~isempty(x_val)
        y_val = polyval(coef, x_val);
    else
        y_val = [];
    end
end

function I = tichphan_hinhthang(mode, x_data, y_data, fx, a, b, N)
    mode = lower(strtrim(char(mode)));

    if strcmp(mode, 'data')
        x = x_data(:);
        y = y_data(:);
        if length(x) ~= length(y) || length(x) < 2
            error('Du lieu x_data va y_data phai cung do dai va co it nhat 2 diem');
        end
        if any(~isfinite(x)) || any(~isfinite(y)) || ~isreal(x) || ~isreal(y)
            error('Du lieu x_data va y_data phai la so thuc huu han');
        end
        dx = diff(x);
        if any(dx <= 0)
            error('Mang x_data phai tang dan');
        end
        % Tong dien tich tung hinh thang (ho tro buoc khong deu)
        I = sum(dx .* (y(1:end-1) + y(2:end)) / 2);

    elseif strcmp(mode, 'func')
        if ischar(fx) || isstring(fx)
            fx = taoHam(fx);
        end
        if ~isscalar(a) || ~isscalar(b) || ~isfinite(a) || ~isfinite(b) || ~isreal(a) || ~isreal(b) || a >= b
            error('Can tich phan khong hop le, can a < b');
        end
        if isempty(N) || ~isscalar(N) || ~isfinite(N) || ~isreal(N) || N < 1 || floor(N) ~= N
            error('So doan N phai la so nguyen duong');
        end

        h = (b - a) / N;
        x = linspace(a, b, N + 1);
        y = fx(x);
        if isscalar(y)
            y = repmat(y, size(x));
        end
        if any(~isfinite(y)) || ~isreal(y)
            error('Gia tri ham tren doan tich phan khong xac dinh');
        end
        I = (h / 2) * (y(1) + 2 * sum(y(2:end-1)) + y(end));
    else
        error('Che do mode phai la data hoac func');
    end

    if ~isfinite(I) || ~isreal(I)
        error('Ket qua tich phan khong xac dinh');
    end
end

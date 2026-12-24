function I = tichphan_hinhthang(mode, x_data, y_data, fx, a, b, N)
    mode = lower(strtrim(char(mode)));

    if strcmp(mode, 'data')
        x = x_data(:);
        y = y_data(:);
        if length(x) ~= length(y) || length(x) < 2
            error('Du lieu x_data va y_data phai cung do dai va co it nhat 2 diem');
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
        if a >= b
            error('Can tich phan khong hop le, can a < b');
        end
        if isempty(N) || N < 1 || floor(N) ~= N
            error('So doan N phai la so nguyen duong');
        end

        h = (b - a) / N;
        x = linspace(a, b, N + 1);
        y = fx(x);
        if isscalar(y)
            y = repmat(y, size(x));
        end
        I = (h / 2) * (y(1) + 2 * sum(y(2:end-1)) + y(end));
    else
        error('Che do mode phai la data hoac func');
    end
end

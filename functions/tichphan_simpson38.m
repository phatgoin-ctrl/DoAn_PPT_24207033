function I = tichphan_simpson38(mode, x_data, y_data, fx, a, b, N)
    mode = lower(strtrim(char(mode)));

    if strcmp(mode, 'data')
        x = x_data(:);
        y = y_data(:);
        if length(x) ~= length(y) || length(x) < 4
            error('Du lieu x_data va y_data can it nhat 4 diem');
        end
        if any(~isfinite(x)) || any(~isfinite(y)) || ~isreal(x) || ~isreal(y)
            error('Du lieu x_data va y_data phai la so thuc huu han');
        end
        nSeg = length(x) - 1;
        if mod(nSeg, 3) ~= 0
            error('So doan N phai chia het cho 3');
        end
        dx = diff(x);
        h = dx(1);
        if h <= 0 || any(abs(dx - h) > 1e-9)
            error('Mang x_data phai tang dan va cach deu');
        end

        % He so Simpson 3/8 tong quat: 1, 3, 3, 2, 3, 3, ..., 1
        I = (3 * h / 8) * (y(1) + 3 * sum(y(2:3:end-1)) + 3 * sum(y(3:3:end-1)) + 2 * sum(y(4:3:end-3)) + y(end));

    elseif strcmp(mode, 'func')
        if ischar(fx) || isstring(fx)
            fx = taoHam(fx);
        end
        if ~isscalar(a) || ~isscalar(b) || ~isfinite(a) || ~isfinite(b) || ~isreal(a) || ~isreal(b) || a >= b
            error('Can tich phan khong hop le, can a < b');
        end
        if isempty(N) || ~isscalar(N) || ~isfinite(N) || ~isreal(N) || N < 3 || floor(N) ~= N || mod(N, 3) ~= 0
            error('So doan N phai chia het cho 3');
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
        I = (3 * h / 8) * (y(1) + 3 * sum(y(2:3:end-1)) + 3 * sum(y(3:3:end-1)) + 2 * sum(y(4:3:end-3)) + y(end));
    else
        error('Che do mode phai la data hoac func');
    end

    if ~isfinite(I) || ~isreal(I)
        error('Ket qua tich phan khong xac dinh');
    end
end

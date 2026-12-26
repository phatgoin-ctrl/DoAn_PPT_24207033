function I = tichphan_simpson13(mode, x_data, y_data, fx, a, b, N)
    mode = lower(strtrim(char(mode)));

    if strcmp(mode, 'data')
        x = x_data(:);
        y = y_data(:);
        if length(x) ~= length(y) || length(x) < 3
            error('Du lieu x_data va y_data can it nhat 3 diem');
        end
        if any(~isfinite(x)) || any(~isfinite(y)) || ~isreal(x) || ~isreal(y)
            error('Du lieu x_data va y_data phai la so thuc huu han');
        end
        nSeg = length(x) - 1;
        if mod(nSeg, 2) ~= 0
            error('So doan N phai chan');
        end
        dx = diff(x);
        h = dx(1);
        if h <= 0 || any(abs(dx - h) > 1e-9)
            error('Mang x_data phai tang dan va cach deu');
        end

        % He so Simpson 1/3: 1, 4, 2, 4, ..., 4, 1
        I = (h / 3) * (y(1) + 4 * sum(y(2:2:end-1)) + 2 * sum(y(3:2:end-2)) + y(end));

    elseif strcmp(mode, 'func')
        if ischar(fx) || isstring(fx)
            fx = taoHam(fx);
        end
        if ~isscalar(a) || ~isscalar(b) || ~isfinite(a) || ~isfinite(b) || ~isreal(a) || ~isreal(b) || a >= b
            error('Can tich phan khong hop le, can a < b');
        end
        if isempty(N) || ~isscalar(N) || ~isfinite(N) || ~isreal(N) || N < 2 || floor(N) ~= N || mod(N, 2) ~= 0
            error('So doan N phai chan');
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
        I = (h / 3) * (y(1) + 4 * sum(y(2:2:end-1)) + 2 * sum(y(3:2:end-2)) + y(end));
    else
        error('Che do mode phai la data hoac func');
    end

    if ~isfinite(I) || ~isreal(I)
        error('Ket qua tich phan khong xac dinh');
    end
end

function dy = daoham_trungtam(mode, x_data, y_data, fx, x0, h, order)
    if nargin < 7 || isempty(order)
        order = 'Oh2';
    end
    mode = lower(strtrim(char(mode)));
    order = strtrim(char(order));

    if ~strcmpi(order, 'Oh') && ~strcmpi(order, 'Oh2')
        error('Bac sai so phai la Oh hoac Oh2');
    end

    if ~isscalar(x0) || ~isfinite(x0) || ~isreal(x0)
        error('Gia tri x0 khong hop le');
    end

    if strcmp(mode, 'data')
        x_data = x_data(:);
        y_data = y_data(:);
        if length(x_data) ~= length(y_data) || length(x_data) < 3
            error('Du lieu x_data va y_data can it nhat 3 diem');
        end
        if any(~isfinite(x_data)) || any(~isfinite(y_data)) || ~isreal(x_data) || ~isreal(y_data)
            error('Du lieu x_data va y_data phai la so thuc huu han');
        end

        dx = diff(x_data);
        h_val = dx(1);
        if h_val <= 0 || any(abs(dx - h_val) > 1e-9)
            error('Mang x_data phai tang dan va cach deu');
        end

        idx = find(abs(x_data - x0) < 1e-9, 1);
        if isempty(idx)
            error('Khong tim thay x0 trong x_data');
        end
        if idx - 1 < 1 || idx + 1 > length(x_data)
            error('Khong du diem hai ben x0');
        end

        % Sai phan trung tam luon dung cong thuc O(h^2)
        dy = (y_data(idx + 1) - y_data(idx - 1)) / (2 * h_val);

    elseif strcmp(mode, 'func')
        if ischar(fx) || isstring(fx)
            fx = taoHam(fx);
        end
        if isempty(h) || ~isscalar(h) || ~isfinite(h) || ~isreal(h) || h <= 0
            error('Buoc h phai lon hon 0');
        end

        vals = [fx(x0 - h), fx(x0 + h)];
        if any(~isfinite(vals)) || ~isreal(vals)
            error('Gia tri ham khong xac dinh');
        end
        dy = (vals(2) - vals(1)) / (2 * h);
    else
        error('Che do mode phai la data hoac func');
    end

    if ~isfinite(dy) || ~isreal(dy)
        error('Ket qua dao ham khong xac dinh');
    end
end

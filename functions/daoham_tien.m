function dy = daoham_tien(mode, x_data, y_data, fx, x0, h, order)
    if nargin < 7 || isempty(order)
        order = 'Oh';
    end
    mode = lower(strtrim(char(mode)));
    order = strtrim(char(order));

    if strcmp(mode, 'data')
        x_data = x_data(:);
        y_data = y_data(:);
        if length(x_data) ~= length(y_data) || length(x_data) < 2
            error('Du lieu x_data va y_data khong hop le');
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

        if strcmpi(order, 'Oh')
            if idx + 1 > length(x_data)
                error('Khong du diem ben phai x0');
            end
            dy = (y_data(idx + 1) - y_data(idx)) / h_val;
        elseif strcmpi(order, 'Oh2')
            if idx + 2 > length(x_data)
                error('Khong du diem ben phai x0 cho bac Oh2');
            end
            % Sai phan tien 3 diem O(h^2)
            dy = (-y_data(idx + 2) + 4 * y_data(idx + 1) - 3 * y_data(idx)) / (2 * h_val);
        else
            error('Bac sai so phai la Oh hoac Oh2');
        end

    elseif strcmp(mode, 'func')
        if ischar(fx) || isstring(fx)
            fx = taoHam(fx);
        end
        if isempty(h) || h <= 0
            error('Buoc h phai lon hon 0');
        end

        if strcmpi(order, 'Oh')
            dy = (fx(x0 + h) - fx(x0)) / h;
        elseif strcmpi(order, 'Oh2')
            dy = (-fx(x0 + 2 * h) + 4 * fx(x0 + h) - 3 * fx(x0)) / (2 * h);
        else
            error('Bac sai so phai la Oh hoac Oh2');
        end
    else
        error('Che do mode phai la data hoac func');
    end
end

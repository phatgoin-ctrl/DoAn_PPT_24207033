function [root, iter] = lapdon(gx, a, b, es)
    if ischar(gx) || isstring(gx)
        gx = taoHam(gx);
    end
    if a >= b
        error('Khoang [a, b] khong hop le, can a < b');
    end
    if es <= 0
        error('Sai so es phai lon hon 0');
    end

    maxIter = 1000;
    x_old = (a + b) / 2;

    for iter = 1:maxIter
        x_new = gx(x_old);
        if ~isfinite(x_new) || ~isreal(x_new)
            error('Ham lap phan ky hoac khong xac dinh');
        end
        if abs(x_new - x_old) < es
            root = x_new;
            return;
        end
        x_old = x_new;
    end

    error('Phuong phap lap don phan ky, vuot qua so lan lap toi da');
end

function [root, iter, history] = lapdon(gx, a, b, es)
    if ischar(gx) || isstring(gx)
        gx = taoHam(gx);
    end
    if ~isscalar(a) || ~isscalar(b) || ~isfinite(a) || ~isfinite(b) || ~isreal(a) || ~isreal(b) || a >= b
        error('Khoang [a, b] khong hop le, can a < b');
    end
    if ~isscalar(es) || ~isfinite(es) || ~isreal(es) || es <= 0
        error('Sai so es phai lon hon 0');
    end

    maxIter = 1000;
    x_old = (a + b) / 2;
    history = zeros(maxIter, 4);

    for iter = 1:maxIter
        x_new = gx(x_old);
        if ~isfinite(x_new) || ~isreal(x_new)
            error('Ham lap phan ky hoac khong xac dinh');
        end
        err = abs(x_new - x_old);
        history(iter, :) = [iter, x_old, x_new, err];
        if err < es
            history = history(1:iter, :);
            root = x_new;
            return;
        end
        x_old = x_new;
    end

    error('Phuong phap lap don phan ky, vuot qua so lan lap toi da');
end

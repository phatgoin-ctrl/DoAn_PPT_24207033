function [root, iter, history] = chiadoi(fx, a, b, es)
    if ischar(fx) || isstring(fx)
        fx = taoHam(fx);
    end
    if ~isscalar(a) || ~isscalar(b) || ~isfinite(a) || ~isfinite(b) || ~isreal(a) || ~isreal(b) || a >= b
        error('Khoang phan ly khong hop le, can a < b');
    end
    if ~isscalar(es) || ~isfinite(es) || ~isreal(es) || es <= 0
        error('Sai so es phai lon hon 0');
    end

    fa = fx(a);
    fb = fx(b);
    if ~isfinite(fa) || ~isfinite(fb) || ~isreal(fa) || ~isreal(fb)
        error('Gia tri ham tai dau mut khong xac dinh');
    end
    if fa * fb > 0
        error('f(a) va f(b) phai trai dau');
    end
    if fa == 0
        root = a;
        iter = 0;
        history = [];
        return;
    end
    if fb == 0
        root = b;
        iter = 0;
        history = [];
        return;
    end

    maxIter = 1000;
    if abs(b - a) <= es
        root = (a + b) / 2;
        iter = 0;
        history = [];
        return;
    end

    history = zeros(maxIter, 6);
    for iter = 1:maxIter
        a_cur = a;
        b_cur = b;
        c = (a + b) / 2;
        fc = fx(c);
        if ~isfinite(fc) || ~isreal(fc)
            error('Gia tri ham khong xac dinh trong qua trinh lap');
        end
        if fc == 0
            history(iter, :) = [iter, a_cur, b_cur, c, fc, 0];
            history = history(1:iter, :);
            root = c;
            return;
        end

        if fa * fc < 0
            b = c;
        else
            a = c;
            fa = fc;
        end

        history(iter, :) = [iter, a_cur, b_cur, c, fc, abs(b - a)];

        if abs(b - a) <= es
            history = history(1:iter, :);
            root = (a + b) / 2;
            return;
        end
    end

    error('Vuot qua so lan lap toi da');
end

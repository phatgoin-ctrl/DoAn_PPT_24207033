function [root, iter] = chiadoi(fx, a, b, es)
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
        return;
    end
    if fb == 0
        root = b;
        iter = 0;
        return;
    end

    maxIter = 1000;
    if abs(b - a) <= es
        root = (a + b) / 2;
        iter = 0;
        return;
    end

    for iter = 1:maxIter
        c = (a + b) / 2;
        fc = fx(c);
        if ~isfinite(fc) || ~isreal(fc)
            error('Gia tri ham khong xac dinh trong qua trinh lap');
        end
        if fc == 0
            root = c;
            return;
        end

        if fa * fc < 0
            b = c;
        else
            a = c;
            fa = fc;
        end

        if abs(b - a) <= es
            root = (a + b) / 2;
            return;
        end
    end

    error('Vuot qua so lan lap toi da');
end

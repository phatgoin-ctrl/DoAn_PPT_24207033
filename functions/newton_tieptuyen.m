function [root, iter, history] = newton_tieptuyen(fx, a, b, es)
    if ischar(fx) || isstring(fx)
        fx = taoHam(fx);
    end
    if ~isscalar(a) || ~isscalar(b) || ~isfinite(a) || ~isfinite(b) || ~isreal(a) || ~isreal(b) || a >= b
        error('Khoang [a, b] khong hop le, can a < b');
    end
    if ~isscalar(es) || ~isfinite(es) || ~isreal(es) || es <= 0
        error('Sai so es phai lon hon 0');
    end

    h = 1e-6;
    h2 = 1e-4;
    maxIter = 1000;

    fa = fx(a);
    fb = fx(b);
    if ~isfinite(fa) || ~isfinite(fb) || ~isreal(fa) || ~isreal(fb)
        error('Gia tri ham tai dau mut khong xac dinh');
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

    % Chon x0 thoa dieu kien Fourier f(x0)*f''(x0) > 0 bang sai phan trung tam
    d2fa = (fx(a + h2) - 2 * fa + fx(a - h2)) / (h2^2);
    d2fb = (fx(b + h2) - 2 * fb + fx(b - h2)) / (h2^2);

    if isfinite(fa * d2fa) && isreal(fa * d2fa) && (fa * d2fa > 0)
        x_old = a;
    elseif isfinite(fb * d2fb) && isreal(fb * d2fb) && (fb * d2fb > 0)
        x_old = b;
    else
        x_old = (a + b) / 2;
    end

    history = zeros(maxIter, 6);
    for iter = 1:maxIter
        f_val = fx(x_old);
        df = (fx(x_old + h) - fx(x_old - h)) / (2 * h);

        if ~isfinite(f_val) || ~isfinite(df) || ~isreal(f_val) || ~isreal(df)
            error('Gia tri ham hoac dao ham khong xac dinh');
        end
        if abs(df) < 1e-12
            error('Dao ham gan bang 0, khong the tiep tuc');
        end

        x_new = x_old - f_val / df;
        if ~isfinite(x_new) || ~isreal(x_new)
            error('Phuong phap Newton phan ky');
        end

        err = abs(x_new - x_old);
        history(iter, :) = [iter, x_old, f_val, df, x_new, err];

        if err < es
            history = history(1:iter, :);
            root = x_new;
            return;
        end
        x_old = x_new;
    end

    error('Phuong phap Newton phan ky, vuot qua so lan lap toi da');
end

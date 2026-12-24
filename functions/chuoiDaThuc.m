function str = chuoiDaThuc(coef)
    if isempty(coef) || ~isnumeric(coef)
        error('Vector he so khong hop le');
    end

    coef = coef(:).';
    n = length(coef);
    str = '';

    for i = 1:n
        c = coef(i);
        if abs(c) < 1e-10
            continue;
        end

        deg = n - i;
        ac = abs(c);
        if abs(ac - round(ac)) < 1e-10
            ac = round(ac);
        end

        if isempty(str)
            if c < 0
                signStr = '-';
            else
                signStr = '';
            end
        else
            if c < 0
                signStr = ' - ';
            else
                signStr = ' + ';
            end
        end

        if deg == 0
            term = num2str(ac, '%.6g');
        elseif deg == 1
            if abs(ac - 1) < 1e-10
                term = 'x';
            else
                term = [num2str(ac, '%.6g') '*x'];
            end
        else
            if abs(ac - 1) < 1e-10
                term = sprintf('x^%d', deg);
            else
                term = sprintf('%s*x^%d', num2str(ac, '%.6g'), deg);
            end
        end

        str = [str signStr term];
    end

    if isempty(str)
        str = '0';
    end
end

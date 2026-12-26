function f = taoHam(exprStr)
    if isstring(exprStr)
        exprStr = char(exprStr);
    end
    if ~ischar(exprStr) || isempty(strtrim(exprStr))
        error('Bieu thuc ham khong duoc rong');
    end

    s = strtrim(exprStr);
    if strncmp(s, '@(x)', 4)
        s = strtrim(s(5:end));
    end
    if isempty(s)
        error('Bieu thuc ham khong duoc rong');
    end

    % Chuyen ln(...) thanh log(...) va vector hoa toan tu
    s = regexprep(s, '\<ln(?=\s*\()', 'log');
    s = strrep(s, '.^', '^');
    s = strrep(s, '.*', '*');
    s = strrep(s, './', '/');
    s = strrep(s, '^', '.^');
    s = strrep(s, '*', '.*');
    s = strrep(s, '/', './');

    try
        f = str2func(['@(x) ' s]);
        f([1.1, 2.3]);
    catch
        error('Bieu thuc ham khong hop le');
    end
end

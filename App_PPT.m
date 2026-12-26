classdef App_PPT < matlab.apps.AppBase

    properties (Access = public)
        UIFigure            matlab.ui.Figure
        MainGrid            matlab.ui.container.GridLayout
        TabGroup            matlab.ui.container.TabGroup

        % Tab 1: Nghiem
        TabNghiem           matlab.ui.container.Tab
        DropNghiemPP        matlab.ui.control.DropDown
        LblNghiemHam        matlab.ui.control.Label
        EdtNghiemHam        matlab.ui.control.EditField
        LblNghiemGoiY       matlab.ui.control.Label
        EdtNghiemA          matlab.ui.control.EditField
        EdtNghiemB          matlab.ui.control.EditField
        EdtNghiemEs         matlab.ui.control.EditField
        BtnNghiemTinh       matlab.ui.control.Button
        BtnNghiemXoa        matlab.ui.control.Button
        BtnNghiemMau        matlab.ui.control.Button
        EdtNghiemKq         matlab.ui.control.EditField
        EdtNghiemLap        matlab.ui.control.EditField
        AxNghiem            matlab.ui.control.UIAxes
        TblNghiem           matlab.ui.control.Table

        % Tab 2: Noi suy
        TabNoiSuy           matlab.ui.container.Tab
        EdtNoiSuyX          matlab.ui.control.EditField
        EdtNoiSuyY          matlab.ui.control.EditField
        DropNoiSuyPP        matlab.ui.control.DropDown
        EdtNoiSuyXVal       matlab.ui.control.EditField
        BtnNoiSuyTinh       matlab.ui.control.Button
        BtnNoiSuyXoa        matlab.ui.control.Button
        BtnNoiSuyMau        matlab.ui.control.Button
        TxtNoiSuyDaThuc     matlab.ui.control.TextArea
        EdtNoiSuyKq         matlab.ui.control.EditField
        AxNoiSuy            matlab.ui.control.UIAxes

        % Tab 3: Hoi quy
        TabHoiQuy           matlab.ui.container.Tab
        EdtHoiQuyX          matlab.ui.control.EditField
        EdtHoiQuyY          matlab.ui.control.EditField
        DropHoiQuyPP        matlab.ui.control.DropDown
        EdtHoiQuyXVal       matlab.ui.control.EditField
        BtnHoiQuyTinh       matlab.ui.control.Button
        BtnHoiQuyXoa        matlab.ui.control.Button
        BtnHoiQuyMau        matlab.ui.control.Button
        EdtHoiQuyPT         matlab.ui.control.EditField
        EdtHoiQuyKq         matlab.ui.control.EditField
        AxHoiQuy            matlab.ui.control.UIAxes

        % Tab 4: Dao ham
        TabDaoHam           matlab.ui.container.Tab
        DropDaoHamMode      matlab.ui.control.DropDown
        EdtDaoHamX          matlab.ui.control.EditField
        EdtDaoHamY          matlab.ui.control.EditField
        EdtDaoHamHam        matlab.ui.control.EditField
        EdtDaoHamH          matlab.ui.control.EditField
        EdtDaoHamX0         matlab.ui.control.EditField
        DropDaoHamBac       matlab.ui.control.DropDown
        DropDaoHamPP        matlab.ui.control.DropDown
        LblDaoHamChuThich   matlab.ui.control.Label
        BtnDaoHamTinh       matlab.ui.control.Button
        BtnDaoHamXoa        matlab.ui.control.Button
        BtnDaoHamMau        matlab.ui.control.Button
        EdtDaoHamKq         matlab.ui.control.EditField
        TxtDaoHamTomTat     matlab.ui.control.TextArea

        % Tab 5: Tich phan
        TabTichPhan         matlab.ui.container.Tab
        DropTichPhanMode    matlab.ui.control.DropDown
        EdtTichPhanX        matlab.ui.control.EditField
        EdtTichPhanY        matlab.ui.control.EditField
        EdtTichPhanHam      matlab.ui.control.EditField
        EdtTichPhanA        matlab.ui.control.EditField
        EdtTichPhanB        matlab.ui.control.EditField
        EdtTichPhanN        matlab.ui.control.EditField
        DropTichPhanPP      matlab.ui.control.DropDown
        BtnTichPhanTinh     matlab.ui.control.Button
        BtnTichPhanXoa      matlab.ui.control.Button
        BtnTichPhanMau      matlab.ui.control.Button
        EdtTichPhanKq       matlab.ui.control.EditField
        AxTichPhan          matlab.ui.control.UIAxes

        % Tab 6: Gioi thieu nhom
        TabGioiThieu        matlab.ui.container.Tab
        TblThongTin         matlab.ui.control.Table
        TblNhomBaiToan      matlab.ui.control.Table
    end

    properties (Access = private)
        OwnsFigure = true
    end

    methods (Access = private)

        function v = parseVector(~, str)
            if isstring(str)
                str = char(str);
            end
            s = strtrim(str);
            if isempty(s)
                error('Du lieu mang khong duoc de trong');
            end
            if s(1) == '[' && s(end) == ']'
                s = strtrim(s(2:end-1));
            elseif any(s == '[') || any(s == ']')
                error('Dau ngoac vuong khong hop le');
            end
            if isempty(s)
                error('Du lieu mang khong duoc de trong');
            end
            tokens = regexp(s, '[\s,;]+', 'split');
            tokens = tokens(~cellfun(@isempty, tokens));
            v = str2double(tokens);
            if isempty(v) || any(isnan(v)) || any(~isfinite(v)) || ~isreal(v)
                error('Du lieu mang chua gia tri so khong hop le');
            end
        end

        function val = parseScalar(~, str, tenO)
            if isstring(str)
                str = char(str);
            end
            s = strtrim(str);
            if isempty(s)
                error(['Vui long nhap ' tenO]);
            end
            val = str2double(s);
            if ~isscalar(val) || isnan(val) || ~isfinite(val) || ~isreal(val)
                error(['Gia tri ' tenO ' khong hop le']);
            end
        end

        function cols = getNghiemColumns(~, pp)
            if strcmp(pp, 'Chia đôi')
                cols = {'Lần lặp', 'a', 'b', 'c', 'f(c)', 'abs(b - a)'};
            elseif strcmp(pp, 'Lặp')
                cols = {'Lần lặp', 'x_k', 'x_(k+1)', 'abs(x_(k+1) - x_k)'};
            else
                cols = {'Lần lặp', 'x_k', 'f(x_k)', 'f''(x_k)', 'x_(k+1)', 'abs(x_(k+1) - x_k)'};
            end
        end

        function onNghiemPPChanged(app)
            pp = app.DropNghiemPP.Value;
            if strcmp(pp, 'Lặp')
                app.LblNghiemHam.Text = 'Nhập g(x) (từ x = g(x)):';
                app.LblNghiemGoiY.Text = 'Mẫu Lặp: g(x) = 2 - 0.13*ln(x), [1, 2], es = 1e-4';
            elseif strcmp(pp, 'Chia đôi')
                app.LblNghiemHam.Text = 'Nhập phương trình f(x) = 0:';
                app.LblNghiemGoiY.Text = 'Mẫu Chia đôi: f(x) = x^4 + 2*x^3 - x - 1, [0, 1], es = 0.02';
            else
                app.LblNghiemHam.Text = 'Nhập phương trình f(x) = 0:';
                app.LblNghiemGoiY.Text = 'Mẫu Newton: f(x) = x^4 - 3*x^2 + 75*x - 10000, [-11, -10], es = 1e-3';
            end
            if isempty(app.TblNghiem.Data)
                cols = app.getNghiemColumns(pp);
                app.TblNghiem.ColumnName = cols;
                app.TblNghiem.Data = cell(0, length(cols));
            end
        end

        function onNghiemMau(app)
            pp = app.DropNghiemPP.Value;
            if strcmp(pp, 'Chia đôi')
                app.EdtNghiemHam.Value = 'x^4 + 2*x^3 - x - 1';
                app.EdtNghiemA.Value = '0';
                app.EdtNghiemB.Value = '1';
                app.EdtNghiemEs.Value = '0.02';
            elseif strcmp(pp, 'Lặp')
                app.EdtNghiemHam.Value = '2 - 0.13*ln(x)';
                app.EdtNghiemA.Value = '1';
                app.EdtNghiemB.Value = '2';
                app.EdtNghiemEs.Value = '1e-4';
            else
                app.EdtNghiemHam.Value = 'x^4 - 3*x^2 + 75*x - 10000';
                app.EdtNghiemA.Value = '-11';
                app.EdtNghiemB.Value = '-10';
                app.EdtNghiemEs.Value = '1e-3';
            end
            app.onNghiemPPChanged();
            app.EdtNghiemKq.Value = '';
            app.EdtNghiemLap.Value = '';
            cla(app.AxNghiem);
            legend(app.AxNghiem, 'off');
            cols = app.getNghiemColumns(pp);
            app.TblNghiem.ColumnName = cols;
            app.TblNghiem.Data = cell(0, length(cols));
        end

        function onNghiemXoa(app)
            app.EdtNghiemHam.Value = '';
            app.EdtNghiemA.Value = '';
            app.EdtNghiemB.Value = '';
            app.EdtNghiemEs.Value = '';
            app.EdtNghiemKq.Value = '';
            app.EdtNghiemLap.Value = '';
            cla(app.AxNghiem);
            legend(app.AxNghiem, 'off');
            cols = app.getNghiemColumns(app.DropNghiemPP.Value);
            app.TblNghiem.ColumnName = cols;
            app.TblNghiem.Data = cell(0, length(cols));
        end

        function onNghiemTinh(app)
            try
                pp = app.DropNghiemPP.Value;
                fn = taoHam(app.EdtNghiemHam.Value);
                a = app.parseScalar(app.EdtNghiemA.Value, 'can a');
                b = app.parseScalar(app.EdtNghiemB.Value, 'can b');
                es = app.parseScalar(app.EdtNghiemEs.Value, 'sai so es');

                if strcmp(pp, 'Chia đôi')
                    [root, iter, history] = chiadoi(fn, a, b, es);
                elseif strcmp(pp, 'Lặp')
                    [root, iter, history] = lapdon(fn, a, b, es);
                else
                    [root, iter, history] = newton_tieptuyen(fn, a, b, es);
                end

                app.EdtNghiemKq.Value = sprintf('%.6f', root);
                app.EdtNghiemLap.Value = sprintf('%d', iter);

                cols = app.getNghiemColumns(pp);
                app.TblNghiem.ColumnName = cols;
                if isempty(history)
                    app.TblNghiem.Data = cell(0, length(cols));
                else
                    [nRows, nCols] = size(history);
                    tbl = cell(nRows, nCols);
                    for r = 1:nRows
                        tbl{r, 1} = sprintf('%d', round(history(r, 1)));
                        for c = 2:nCols
                            tbl{r, c} = sprintf('%.6f', history(r, c));
                        end
                    end
                    app.TblNghiem.Data = tbl;
                end

                ax = app.AxNghiem;
                cla(ax);
                legend(ax, 'off');
                hold(ax, 'on');
                xLow = min([a, b, root]);
                xHigh = max([a, b, root]);
                xx = linspace(xLow, xHigh, 300);
                yy = fn(xx);
                if isscalar(yy)
                    yy = repmat(yy, size(xx));
                end
                yy(imag(yy) ~= 0) = NaN;
                yy = real(yy);

                if strcmp(pp, 'Lặp')
                    plot(ax, xx, yy, '-', 'Color', [0.12 0.42 0.78], 'LineWidth', 1.6);
                    plot(ax, xx, xx, 'k--', 'LineWidth', 1.2);
                    plot(ax, root, root, 'ro', 'MarkerSize', 7, 'MarkerFaceColor', [0.85 0.2 0.2]);
                    ylabel(ax, 'y');
                    title(ax, 'Đồ thị lặp đơn y = g(x) và y = x');
                    legend(ax, {'y = g(x)', 'y = x', 'Nghiệm'}, 'Location', 'best');
                else
                    plot(ax, xx, yy, '-', 'Color', [0.12 0.42 0.78], 'LineWidth', 1.6);
                    plot(ax, [xx(1), xx(end)], [0, 0], 'k--', 'LineWidth', 1.2);
                    plot(ax, root, fn(root), 'ro', 'MarkerSize', 7, 'MarkerFaceColor', [0.85 0.2 0.2]);
                    ylabel(ax, 'f(x)');
                    title(ax, ['Đồ thị hàm số f(x) - ' pp]);
                    legend(ax, {'f(x)', 'y = 0', 'Nghiệm'}, 'Location', 'best');
                end
                xlabel(ax, 'x');
                grid(ax, 'on');
                hold(ax, 'off');
            catch ME
                uialert(app.UIFigure, ME.message, 'Thông báo lỗi');
            end
        end

        function onNoiSuyMau(app)
            app.EdtNoiSuyX.Value = '-2 -1 1 2';
            app.EdtNoiSuyY.Value = '-6 0 0 6';
            app.EdtNoiSuyXVal.Value = '1.5';
            app.TxtNoiSuyDaThuc.Value = {''};
            app.EdtNoiSuyKq.Value = '';
            cla(app.AxNoiSuy);
            legend(app.AxNoiSuy, 'off');
        end

        function onNoiSuyXoa(app)
            app.EdtNoiSuyX.Value = '';
            app.EdtNoiSuyY.Value = '';
            app.EdtNoiSuyXVal.Value = '';
            app.TxtNoiSuyDaThuc.Value = {''};
            app.EdtNoiSuyKq.Value = '';
            cla(app.AxNoiSuy);
            legend(app.AxNoiSuy, 'off');
        end

        function onNoiSuyTinh(app)
            try
                x = app.parseVector(app.EdtNoiSuyX.Value);
                y = app.parseVector(app.EdtNoiSuyY.Value);
                pp = app.DropNoiSuyPP.Value;
                sXVal = strtrim(app.EdtNoiSuyXVal.Value);
                hasXVal = ~isempty(sXVal);

                if hasXVal
                    x_val = app.parseScalar(sXVal, 'gia tri can noi suy x');
                else
                    x_val = [];
                end

                if strcmp(pp, 'Nội suy Newton')
                    [coef, y_val] = noisuy_newton(x, y, x_val);
                else
                    [coef, y_val] = noisuy_lagrange(x, y, x_val);
                end

                app.TxtNoiSuyDaThuc.Value = {chuoiDaThuc(coef)};
                if hasXVal
                    app.EdtNoiSuyKq.Value = sprintf('%.6f', y_val);
                else
                    app.EdtNoiSuyKq.Value = '';
                end

                ax = app.AxNoiSuy;
                cla(ax);
                legend(ax, 'off');
                hold(ax, 'on');
                if hasXVal
                    xLow = min([x(:); x_val]);
                    xHigh = max([x(:); x_val]);
                else
                    xLow = min(x);
                    xHigh = max(x);
                end
                pad = max(0.05 * (xHigh - xLow), 0.1);
                xx = linspace(xLow - pad, xHigh + pad, 300);
                yy = polyval(coef, xx);

                plot(ax, xx, yy, '-', 'Color', [0.12 0.42 0.78], 'LineWidth', 1.6);
                plot(ax, x, y, 'bo', 'MarkerSize', 6, 'MarkerFaceColor', [0.16 0.45 0.78]);
                if hasXVal
                    plot(ax, x_val, y_val, 'rs', 'MarkerSize', 8, 'MarkerFaceColor', [0.85 0.2 0.2]);
                    legend(ax, {'Đa thức P(x)', 'Dữ liệu thực', 'Điểm nội suy'}, 'Location', 'best');
                else
                    legend(ax, {'Đa thức P(x)', 'Dữ liệu thực'}, 'Location', 'best');
                end
                xlabel(ax, 'x');
                ylabel(ax, 'y');
                title(ax, ['Đồ thị ' pp]);
                grid(ax, 'on');
                hold(ax, 'off');
            catch ME
                uialert(app.UIFigure, ME.message, 'Thông báo lỗi');
            end
        end

        function onHoiQuyMau(app)
            pp = app.DropHoiQuyPP.Value;
            if strcmp(pp, 'Tuyến tính (a*x + b)')
                app.EdtHoiQuyX.Value = '6 7 11 15 17 21 23 29 29 37 39';
                app.EdtHoiQuyY.Value = '29 21 29 14 21 15 7 7 13 0 3';
                app.EdtHoiQuyXVal.Value = '20';
            elseif strcmp(pp, 'Hàm mũ (a*x^b)')
                app.EdtHoiQuyX.Value = '1 2 3 4';
                app.EdtHoiQuyY.Value = '3 12 27 48';
                app.EdtHoiQuyXVal.Value = '5';
            elseif strcmp(pp, 'Mũ e (a*e^(b*x))')
                app.EdtHoiQuyX.Value = '1 2 3 4';
                app.EdtHoiQuyY.Value = '3.297443 5.436564 8.963378 14.778112';
                app.EdtHoiQuyXVal.Value = '2.5';
            else
                app.EdtHoiQuyX.Value = '1 2 3 4';
                app.EdtHoiQuyY.Value = '1.5 2.886294 3.697225 4.272589';
                app.EdtHoiQuyXVal.Value = '2.5';
            end
            app.EdtHoiQuyPT.Value = '';
            app.EdtHoiQuyKq.Value = '';
            cla(app.AxHoiQuy);
            legend(app.AxHoiQuy, 'off');
        end

        function onHoiQuyXoa(app)
            app.EdtHoiQuyX.Value = '';
            app.EdtHoiQuyY.Value = '';
            app.EdtHoiQuyXVal.Value = '';
            app.EdtHoiQuyPT.Value = '';
            app.EdtHoiQuyKq.Value = '';
            cla(app.AxHoiQuy);
            legend(app.AxHoiQuy, 'off');
        end

        function onHoiQuyTinh(app)
            try
                x = app.parseVector(app.EdtHoiQuyX.Value);
                y = app.parseVector(app.EdtHoiQuyY.Value);
                pp = app.DropHoiQuyPP.Value;
                sXVal = strtrim(app.EdtHoiQuyXVal.Value);
                hasXVal = ~isempty(sXVal);

                if hasXVal
                    x_val = app.parseScalar(sXVal, 'gia tri can du doan x');
                else
                    x_val = [];
                end

                if strcmp(pp, 'Tuyến tính (a*x + b)')
                    [a, b, y_pred, eqStr] = hoiquy_tuyentinh(x, y, x_val);
                    evalCurve = @(t) a .* t + b;
                    needPosX = false;
                elseif strcmp(pp, 'Hàm mũ (a*x^b)')
                    [a, b, y_pred, eqStr] = hoiquy_hammu(x, y, x_val);
                    evalCurve = @(t) a .* (t .^ b);
                    needPosX = true;
                elseif strcmp(pp, 'Mũ e (a*e^(b*x))')
                    [a, b, y_pred, eqStr] = hoiquy_mue(x, y, x_val);
                    evalCurve = @(t) a .* exp(b .* t);
                    needPosX = false;
                else
                    [a, b, y_pred, eqStr] = hoiquy_logarit(x, y, x_val);
                    evalCurve = @(t) a + b .* log(t);
                    needPosX = true;
                end

                app.EdtHoiQuyPT.Value = eqStr;
                if hasXVal
                    app.EdtHoiQuyKq.Value = sprintf('%.6f', y_pred);
                else
                    app.EdtHoiQuyKq.Value = '';
                end

                ax = app.AxHoiQuy;
                cla(ax);
                legend(ax, 'off');
                hold(ax, 'on');
                if hasXVal
                    xLow = min([x(:); x_val]);
                    xHigh = max([x(:); x_val]);
                else
                    xLow = min(x);
                    xHigh = max(x);
                end
                pad = max(0.05 * (xHigh - xLow), 0.1);
                if needPosX
                    xStart = max(xLow - pad, min(xLow * 0.5, 1e-3));
                else
                    xStart = xLow - pad;
                end
                xx = linspace(xStart, xHigh + pad, 300);
                yy = evalCurve(xx);

                if yy(end) >= yy(1)
                    legLoc = 'northwest';
                else
                    legLoc = 'northeast';
                end

                plot(ax, xx, yy, '-', 'Color', [0.12 0.42 0.78], 'LineWidth', 1.6);
                plot(ax, x, y, 'bo', 'MarkerSize', 6, 'MarkerFaceColor', [0.16 0.45 0.78]);
                if hasXVal
                    plot(ax, x_val, y_pred, 'rs', 'MarkerSize', 8, 'MarkerFaceColor', [0.85 0.2 0.2]);
                    legend(ax, {'Đường hồi quy', 'Dữ liệu thực', 'Điểm dự đoán'}, 'Location', legLoc);
                else
                    legend(ax, {'Đường hồi quy', 'Dữ liệu thực'}, 'Location', legLoc);
                end
                xlabel(ax, 'x');
                ylabel(ax, 'y');
                title(ax, ['Đồ thị hồi quy: ' pp], 'Interpreter', 'none');
                grid(ax, 'on');
                hold(ax, 'off');
            catch ME
                uialert(app.UIFigure, ME.message, 'Thông báo lỗi');
            end
        end

        function onDaoHamModeChanged(app)
            isFunc = strcmp(app.DropDaoHamMode.Value, 'Hàm số');
            if isFunc
                app.EdtDaoHamHam.Enable = 'on';
                app.EdtDaoHamH.Enable = 'on';
                app.EdtDaoHamX.Enable = 'off';
                app.EdtDaoHamY.Enable = 'off';
            else
                app.EdtDaoHamHam.Enable = 'off';
                app.EdtDaoHamH.Enable = 'off';
                app.EdtDaoHamX.Enable = 'on';
                app.EdtDaoHamY.Enable = 'on';
            end
        end

        function onDaoHamPPChanged(app)
            if strcmp(app.DropDaoHamPP.Value, 'Xấp xỉ trung tâm')
                app.DropDaoHamBac.Value = 'O(h^2)';
                app.DropDaoHamBac.Enable = 'off';
                app.LblDaoHamChuThich.Text = 'Xấp xỉ trung tâm sử dụng công thức O(h^2)';
            else
                app.DropDaoHamBac.Enable = 'on';
                app.LblDaoHamChuThich.Text = '';
            end
        end

        function onDaoHamMau(app)
            app.EdtDaoHamX.Value = '0 0.25 0.5 0.75 1';
            app.EdtDaoHamY.Value = '1.2 1.103515625 0.925 0.636328125 0.2';
            app.EdtDaoHamHam.Value = '-0.1*x^4 - 0.15*x^3 - 0.5*x^2 - 0.25*x + 1.2';
            app.EdtDaoHamH.Value = '0.25';
            app.EdtDaoHamX0.Value = '0.5';
            app.DropDaoHamBac.Value = 'O(h^2)';
            app.onDaoHamModeChanged();
            app.onDaoHamPPChanged();
            app.EdtDaoHamKq.Value = '';
            app.TxtDaoHamTomTat.Value = {'Nhấn nút Tính để xem kết quả và tóm tắt thông số.'};
        end

        function onDaoHamXoa(app)
            app.EdtDaoHamX.Value = '';
            app.EdtDaoHamY.Value = '';
            app.EdtDaoHamHam.Value = '';
            app.EdtDaoHamH.Value = '';
            app.EdtDaoHamX0.Value = '';
            app.EdtDaoHamKq.Value = '';
            app.TxtDaoHamTomTat.Value = {''};
        end

        function onDaoHamTinh(app)
            try
                cheDo = app.DropDaoHamMode.Value;
                pp = app.DropDaoHamPP.Value;
                bacUI = app.DropDaoHamBac.Value;
                if strcmp(bacUI, 'O(h)')
                    order = 'Oh';
                else
                    order = 'Oh2';
                end
                x0 = app.parseScalar(app.EdtDaoHamX0.Value, 'gia tri x0');

                if strcmp(cheDo, 'Hàm số')
                    mode = 'func';
                    fx = taoHam(app.EdtDaoHamHam.Value);
                    h = app.parseScalar(app.EdtDaoHamH.Value, 'buoc h');
                    x_data = [];
                    y_data = [];
                    hUsed = h;
                else
                    mode = 'data';
                    x_data = app.parseVector(app.EdtDaoHamX.Value);
                    y_data = app.parseVector(app.EdtDaoHamY.Value);
                    fx = [];
                    h = [];
                    if length(x_data) >= 2
                        hUsed = x_data(2) - x_data(1);
                    else
                        hUsed = NaN;
                    end
                end

                if strcmp(pp, 'Xấp xỉ tiến')
                    dy = daoham_tien(mode, x_data, y_data, fx, x0, h, order);
                    if strcmp(order, 'Oh')
                        congThuc = '(f(x0 + h) - f(x0)) / h';
                    else
                        congThuc = '(-f(x0 + 2h) + 4*f(x0 + h) - 3*f(x0)) / (2*h)';
                    end
                elseif strcmp(pp, 'Xấp xỉ lùi')
                    dy = daoham_lui(mode, x_data, y_data, fx, x0, h, order);
                    if strcmp(order, 'Oh')
                        congThuc = '(f(x0) - f(x0 - h)) / h';
                    else
                        congThuc = '(3*f(x0) - 4*f(x0 - h) + f(x0 - 2h)) / (2*h)';
                    end
                else
                    dy = daoham_trungtam(mode, x_data, y_data, fx, x0, h, 'Oh2');
                    bacUI = 'O(h^2)';
                    congThuc = '(f(x0 + h) - f(x0 - h)) / (2*h)';
                end

                app.EdtDaoHamKq.Value = sprintf('%.6f', dy);
                app.TxtDaoHamTomTat.Value = {
                    ['Chế độ dữ liệu:   ' cheDo];
                    ['Phương pháp:      ' pp];
                    ['Bậc sai số:       ' bacUI];
                    sprintf('Điểm tính x0:     %.6f', x0);
                    sprintf('Bước lưới h:      %.6f', hUsed);
                    ['Công thức:        f''(x0) = ' congThuc];
                    sprintf('Kết quả f''(x0):   %.6f', dy)
                };
            catch ME
                uialert(app.UIFigure, ME.message, 'Thông báo lỗi');
            end
        end

        function onTichPhanModeChanged(app)
            isFunc = strcmp(app.DropTichPhanMode.Value, 'Hàm số');
            if isFunc
                app.EdtTichPhanHam.Enable = 'on';
                app.EdtTichPhanA.Enable = 'on';
                app.EdtTichPhanB.Enable = 'on';
                app.EdtTichPhanN.Enable = 'on';
                app.EdtTichPhanX.Enable = 'off';
                app.EdtTichPhanY.Enable = 'off';
            else
                app.EdtTichPhanHam.Enable = 'off';
                app.EdtTichPhanA.Enable = 'off';
                app.EdtTichPhanB.Enable = 'off';
                app.EdtTichPhanN.Enable = 'off';
                app.EdtTichPhanX.Enable = 'on';
                app.EdtTichPhanY.Enable = 'on';
            end
        end

        function onTichPhanMau(app)
            pp = app.DropTichPhanPP.Value;
            if strcmp(pp, 'Simpson 3/8')
                xm = 1:0.5:4;
                ym = 1 ./ (1 + xm.^2);
                app.EdtTichPhanX.Value = strtrim(sprintf('%.6g ', xm));
                app.EdtTichPhanY.Value = strtrim(sprintf('%.6g ', ym));
                app.EdtTichPhanHam.Value = '1/(1 + x^2)';
                app.EdtTichPhanA.Value = '1';
                app.EdtTichPhanB.Value = '5';
                app.EdtTichPhanN.Value = '6';
            elseif strcmp(pp, 'Simpson 1/3')
                app.EdtTichPhanX.Value = '1 2 3 4 5';
                app.EdtTichPhanY.Value = '0.5 0.2 0.1 0.0588235 0.0384615';
                app.EdtTichPhanHam.Value = '1/(1 + x^2)';
                app.EdtTichPhanA.Value = '1';
                app.EdtTichPhanB.Value = '5';
                app.EdtTichPhanN.Value = '4';
            else
                app.EdtTichPhanX.Value = '1 2 3 4 5';
                app.EdtTichPhanY.Value = '1 0.5 0.333333 0.25 0.2';
                app.EdtTichPhanHam.Value = '1/x';
                app.EdtTichPhanA.Value = '1';
                app.EdtTichPhanB.Value = '5';
                app.EdtTichPhanN.Value = '4';
            end
            app.onTichPhanModeChanged();
            app.EdtTichPhanKq.Value = '';
            cla(app.AxTichPhan);
            legend(app.AxTichPhan, 'off');
        end

        function onTichPhanXoa(app)
            app.EdtTichPhanX.Value = '';
            app.EdtTichPhanY.Value = '';
            app.EdtTichPhanHam.Value = '';
            app.EdtTichPhanA.Value = '';
            app.EdtTichPhanB.Value = '';
            app.EdtTichPhanN.Value = '';
            app.EdtTichPhanKq.Value = '';
            cla(app.AxTichPhan);
            legend(app.AxTichPhan, 'off');
        end

        function onTichPhanTinh(app)
            try
                cheDo = app.DropTichPhanMode.Value;
                pp = app.DropTichPhanPP.Value;

                if strcmp(cheDo, 'Hàm số')
                    mode = 'func';
                    fx = taoHam(app.EdtTichPhanHam.Value);
                    a = app.parseScalar(app.EdtTichPhanA.Value, 'can duoi a');
                    b = app.parseScalar(app.EdtTichPhanB.Value, 'can tren b');
                    N = app.parseScalar(app.EdtTichPhanN.Value, 'so doan N');
                    x_data = [];
                    y_data = [];
                else
                    mode = 'data';
                    x_data = app.parseVector(app.EdtTichPhanX.Value);
                    y_data = app.parseVector(app.EdtTichPhanY.Value);
                    fx = [];
                    a = [];
                    b = [];
                    N = [];
                end

                if strcmp(pp, 'Hình thang')
                    I = tichphan_hinhthang(mode, x_data, y_data, fx, a, b, N);
                elseif strcmp(pp, 'Simpson 1/3')
                    I = tichphan_simpson13(mode, x_data, y_data, fx, a, b, N);
                else
                    I = tichphan_simpson38(mode, x_data, y_data, fx, a, b, N);
                end

                app.EdtTichPhanKq.Value = sprintf('%.6f', I);

                ax = app.AxTichPhan;
                cla(ax);
                legend(ax, 'off');
                hold(ax, 'on');

                if strcmp(mode, 'func')
                    xx = linspace(a, b, 300);
                    yy = fx(xx);
                    if isscalar(yy)
                        yy = repmat(yy, size(xx));
                    end
                    xk = linspace(a, b, N + 1);
                    yk = fx(xk);
                    if isscalar(yk)
                        yk = repmat(yk, size(xk));
                    end
                    xx = xx(:).';
                    yy = yy(:).';
                    xk = xk(:).';
                    yk = yk(:).';

                    if strcmp(pp, 'Hình thang')
                        hArea = fill(ax, [xk(1), xk, xk(end)], [0, yk, 0], [0.20 0.55 0.88], ...
                            'FaceAlpha', 0.25, 'EdgeColor', [0.16 0.45 0.78]);
                        if length(xk) <= 50
                            for k = 1:length(xk)
                                plot(ax, [xk(k), xk(k)], [0, yk(k)], '--', 'Color', [0.45 0.50 0.58]);
                            end
                        end
                        plot(ax, [a, b], [0, 0], '-', 'Color', [0.3 0.3 0.3]);
                        hFunc = plot(ax, xx, yy, '-', 'Color', [0.10 0.35 0.72], 'LineWidth', 1.6);
                        hPts = plot(ax, xk, yk, 'ro--', 'MarkerSize', 5, ...
                            'MarkerFaceColor', [0.85 0.2 0.2], 'LineWidth', 1.0);
                        legend(ax, [hArea, hFunc, hPts], {'Vùng hình thang', 'Hàm f(x)', 'Nút chia'}, ...
                            'Location', 'best');
                    else
                        hArea = fill(ax, [xx(1), xx, xx(end)], [0, yy, 0], [0.20 0.55 0.88], ...
                            'FaceAlpha', 0.25, 'EdgeColor', 'none');
                        if length(xk) <= 50
                            for k = 1:length(xk)
                                plot(ax, [xk(k), xk(k)], [0, yk(k)], '--', 'Color', [0.45 0.50 0.58]);
                            end
                        end
                        plot(ax, [a, b], [0, 0], '-', 'Color', [0.3 0.3 0.3]);
                        hFunc = plot(ax, xx, yy, '-', 'Color', [0.10 0.35 0.72], 'LineWidth', 1.6);
                        hPts = plot(ax, xk, yk, 'ro', 'MarkerSize', 5, 'MarkerFaceColor', [0.85 0.2 0.2]);
                        legend(ax, [hArea, hFunc, hPts], {'Vùng tích phân', 'Hàm f(x)', 'Nút chia'}, ...
                            'Location', 'best');
                    end
                else
                    xk = x_data(:).';
                    yk = y_data(:).';
                    hArea = fill(ax, [xk(1), xk, xk(end)], [0, yk, 0], [0.20 0.55 0.88], ...
                        'FaceAlpha', 0.25, 'EdgeColor', 'none');
                    if length(xk) <= 50
                        for k = 1:length(xk)
                            plot(ax, [xk(k), xk(k)], [0, yk(k)], '--', 'Color', [0.45 0.50 0.58]);
                        end
                    end
                    plot(ax, [xk(1), xk(end)], [0, 0], '-', 'Color', [0.3 0.3 0.3]);
                    hPts = plot(ax, xk, yk, '-o', 'Color', [0.10 0.35 0.72], 'LineWidth', 1.5, ...
                        'MarkerSize', 6, 'MarkerFaceColor', [0.85 0.2 0.2]);
                    legend(ax, [hArea, hPts], {'Vùng diện tích', 'Dữ liệu (x, y)'}, 'Location', 'best');
                end

                xlabel(ax, 'x');
                ylabel(ax, 'y');
                title(ax, ['Minh họa tích phân - ' pp]);
                grid(ax, 'on');
                hold(ax, 'off');
            catch ME
                uialert(app.UIFigure, ME.message, 'Thông báo lỗi');
            end
        end

        function [btnTinh, btnXoa, btnMau] = createActionRow(~, parentGrid, rowIdx)
            btnGrid = uigridlayout(parentGrid, [1, 3]);
            btnGrid.Layout.Row = rowIdx;
            btnGrid.Layout.Column = [1, 2];
            btnGrid.Padding = [0 2 0 2];
            btnGrid.ColumnSpacing = 8;
            btnGrid.ColumnWidth = {'1.2x', '1x', '1x'};
            btnGrid.BackgroundColor = [1 1 1];

            btnTinh = uibutton(btnGrid, 'push', 'Text', 'Tính', ...
                'BackgroundColor', [0.16 0.45 0.78], 'FontColor', [1 1 1], 'FontWeight', 'bold');
            btnXoa = uibutton(btnGrid, 'push', 'Text', 'Xóa', ...
                'BackgroundColor', [0.93 0.94 0.96], 'FontColor', [0.15 0.18 0.22]);
            btnMau = uibutton(btnGrid, 'push', 'Text', 'Mẫu', ...
                'BackgroundColor', [0.93 0.94 0.96], 'FontColor', [0.15 0.18 0.22]);
        end

        function lbl = addFormLabel(~, grid, rowIdx, txt, boldFlag)
            lbl = uilabel(grid, 'Text', txt, 'FontColor', [0.12 0.15 0.20]);
            lbl.Layout.Row = rowIdx;
            lbl.Layout.Column = 1;
            if nargin >= 5 && boldFlag
                lbl.FontWeight = 'bold';
            end
        end

        function createComponents(app)
            bgApp = [0.95 0.96 0.98];
            bgCard = [1 1 1];
            bgReadOnly = [0.94 0.97 1.00];

            if app.OwnsFigure
                app.UIFigure = uifigure('Visible', 'off');
            else
                oldChildren = allchild(app.UIFigure);
                if ~isempty(oldChildren)
                    delete(oldChildren);
                end
            end
            app.UIFigure.Position = [80 50 1120 680];
            app.UIFigure.Name = 'Ứng dụng Giải bài toán Phương pháp tính';
            app.UIFigure.Color = bgApp;
            try
                app.UIFigure.Theme = 'light';
            catch
            end

            app.MainGrid = uigridlayout(app.UIFigure, [1, 1]);
            app.MainGrid.Padding = [8 8 8 8];
            app.MainGrid.BackgroundColor = bgApp;

            app.TabGroup = uitabgroup(app.MainGrid);

            % Tab 1: Nghiem
            app.TabNghiem = uitab(app.TabGroup, 'Title', 'Nghiệm', 'BackgroundColor', bgApp);
            g1 = uigridlayout(app.TabNghiem, [1, 2], 'ColumnWidth', {400, '1x'}, ...
                'Padding', [10 10 10 10], 'ColumnSpacing', 12, 'BackgroundColor', bgApp);

            p1Left = uipanel(g1, 'Title', 'Thông số & Kết quả tìm nghiệm', ...
                'FontWeight', 'bold', 'BackgroundColor', bgCard);
            f1 = uigridlayout(p1Left, [10, 2], 'ColumnWidth', {170, '1x'}, ...
                'RowHeight', {30, 30, 32, 30, 30, 30, 38, 30, 30, '1x'}, ...
                'RowSpacing', 7, 'Padding', [12 12 12 12], 'BackgroundColor', bgCard);

            app.addFormLabel(f1, 1, 'Phương pháp:');
            app.DropNghiemPP = uidropdown(f1, 'Items', {'Chia đôi', 'Lặp', 'Newton (tiếp tuyến)'}, ...
                'Value', 'Chia đôi', 'ValueChangedFcn', @(~,~) app.onNghiemPPChanged());
            app.DropNghiemPP.Layout.Row = 1;
            app.DropNghiemPP.Layout.Column = 2;

            app.LblNghiemHam = app.addFormLabel(f1, 2, 'Nhập phương trình f(x) = 0:');
            app.EdtNghiemHam = uieditfield(f1, 'text', 'Value', 'x^4 + 2*x^3 - x - 1');
            app.EdtNghiemHam.Layout.Row = 2;
            app.EdtNghiemHam.Layout.Column = 2;

            app.LblNghiemGoiY = uilabel(f1, ...
                'Text', 'Mẫu Chia đôi: f(x) = x^4 + 2*x^3 - x - 1, [0, 1], es = 0.02', ...
                'FontSize', 11, 'FontColor', [0.42 0.46 0.52], 'WordWrap', 'on');
            app.LblNghiemGoiY.Layout.Row = 3;
            app.LblNghiemGoiY.Layout.Column = [1, 2];

            app.addFormLabel(f1, 4, 'Cận dưới a:');
            app.EdtNghiemA = uieditfield(f1, 'text', 'Value', '0');
            app.EdtNghiemA.Layout.Row = 4;
            app.EdtNghiemA.Layout.Column = 2;

            app.addFormLabel(f1, 5, 'Cận trên b:');
            app.EdtNghiemB = uieditfield(f1, 'text', 'Value', '1');
            app.EdtNghiemB.Layout.Row = 5;
            app.EdtNghiemB.Layout.Column = 2;

            app.addFormLabel(f1, 6, 'Sai số cho phép es:');
            app.EdtNghiemEs = uieditfield(f1, 'text', 'Value', '0.02');
            app.EdtNghiemEs.Layout.Row = 6;
            app.EdtNghiemEs.Layout.Column = 2;

            [app.BtnNghiemTinh, app.BtnNghiemXoa, app.BtnNghiemMau] = app.createActionRow(f1, 7);
            app.BtnNghiemTinh.ButtonPushedFcn = @(~,~) app.onNghiemTinh();
            app.BtnNghiemXoa.ButtonPushedFcn = @(~,~) app.onNghiemXoa();
            app.BtnNghiemMau.ButtonPushedFcn = @(~,~) app.onNghiemMau();

            app.addFormLabel(f1, 8, 'Kết quả nghiệm:', true);
            app.EdtNghiemKq = uieditfield(f1, 'text', 'Editable', 'off', ...
                'BackgroundColor', bgReadOnly, 'FontWeight', 'bold');
            app.EdtNghiemKq.Layout.Row = 8;
            app.EdtNghiemKq.Layout.Column = 2;

            app.addFormLabel(f1, 9, 'Số lần lặp:', true);
            app.EdtNghiemLap = uieditfield(f1, 'text', 'Editable', 'off', ...
                'BackgroundColor', bgReadOnly, 'FontWeight', 'bold');
            app.EdtNghiemLap.Layout.Row = 9;
            app.EdtNghiemLap.Layout.Column = 2;

            p1Right = uipanel(g1, 'Title', 'Đồ thị & Bảng chi tiết các bước lặp', ...
                'FontWeight', 'bold', 'BackgroundColor', bgCard);
            r1 = uigridlayout(p1Right, [2, 1], 'RowHeight', {'1.15x', '1x'}, ...
                'RowSpacing', 8, 'Padding', [8 8 8 8], 'BackgroundColor', bgCard);
            app.AxNghiem = uiaxes(r1);
            title(app.AxNghiem, 'Đồ thị hàm số');
            xlabel(app.AxNghiem, 'x');
            ylabel(app.AxNghiem, 'f(x)');
            grid(app.AxNghiem, 'on');

            cols1 = app.getNghiemColumns('Chia đôi');
            app.TblNghiem = uitable(r1, 'ColumnName', cols1, 'Data', cell(0, length(cols1)), ...
                'RowName', {});

            % Tab 2: Noi suy
            app.TabNoiSuy = uitab(app.TabGroup, 'Title', 'Nội suy', 'BackgroundColor', bgApp);
            g2 = uigridlayout(app.TabNoiSuy, [1, 2], 'ColumnWidth', {380, '1x'}, ...
                'Padding', [10 10 10 10], 'ColumnSpacing', 12, 'BackgroundColor', bgApp);

            p2Left = uipanel(g2, 'Title', 'Thông số & Kết quả nội suy', ...
                'FontWeight', 'bold', 'BackgroundColor', bgCard);
            f2 = uigridlayout(p2Left, [9, 2], 'ColumnWidth', {150, '1x'}, ...
                'RowHeight', {30, 30, 30, 30, 38, 24, 72, 30, '1x'}, ...
                'RowSpacing', 7, 'Padding', [12 12 12 12], 'BackgroundColor', bgCard);

            app.addFormLabel(f2, 1, 'Dữ liệu x:');
            app.EdtNoiSuyX = uieditfield(f2, 'text', 'Value', '-2 -1 1 2');
            app.EdtNoiSuyX.Layout.Row = 1;
            app.EdtNoiSuyX.Layout.Column = 2;

            app.addFormLabel(f2, 2, 'Dữ liệu y:');
            app.EdtNoiSuyY = uieditfield(f2, 'text', 'Value', '-6 0 0 6');
            app.EdtNoiSuyY.Layout.Row = 2;
            app.EdtNoiSuyY.Layout.Column = 2;

            app.addFormLabel(f2, 3, 'Phương pháp:');
            app.DropNoiSuyPP = uidropdown(f2, 'Items', {'Nội suy Newton', 'Nội suy Lagrange'}, ...
                'Value', 'Nội suy Newton');
            app.DropNoiSuyPP.Layout.Row = 3;
            app.DropNoiSuyPP.Layout.Column = 2;

            app.addFormLabel(f2, 4, 'Giá trị cần nội suy x:');
            app.EdtNoiSuyXVal = uieditfield(f2, 'text', 'Value', '1.5');
            app.EdtNoiSuyXVal.Layout.Row = 4;
            app.EdtNoiSuyXVal.Layout.Column = 2;

            [app.BtnNoiSuyTinh, app.BtnNoiSuyXoa, app.BtnNoiSuyMau] = app.createActionRow(f2, 5);
            app.BtnNoiSuyTinh.ButtonPushedFcn = @(~,~) app.onNoiSuyTinh();
            app.BtnNoiSuyXoa.ButtonPushedFcn = @(~,~) app.onNoiSuyXoa();
            app.BtnNoiSuyMau.ButtonPushedFcn = @(~,~) app.onNoiSuyMau();

            lblDaThuc = uilabel(f2, 'Text', 'Đa thức nội suy P(x):', ...
                'FontWeight', 'bold', 'FontColor', [0.12 0.15 0.20]);
            lblDaThuc.Layout.Row = 6;
            lblDaThuc.Layout.Column = [1, 2];

            app.TxtNoiSuyDaThuc = uitextarea(f2, 'Editable', 'off', ...
                'BackgroundColor', bgReadOnly);
            app.TxtNoiSuyDaThuc.Layout.Row = 7;
            app.TxtNoiSuyDaThuc.Layout.Column = [1, 2];

            app.addFormLabel(f2, 8, 'Kết quả nội suy:', true);
            app.EdtNoiSuyKq = uieditfield(f2, 'text', 'Editable', 'off', ...
                'BackgroundColor', bgReadOnly, 'FontWeight', 'bold');
            app.EdtNoiSuyKq.Layout.Row = 8;
            app.EdtNoiSuyKq.Layout.Column = 2;

            p2Right = uipanel(g2, 'Title', 'Đồ thị đa thức nội suy', ...
                'FontWeight', 'bold', 'BackgroundColor', bgCard);
            r2 = uigridlayout(p2Right, [1, 1], 'Padding', [8 8 8 8], 'BackgroundColor', bgCard);
            app.AxNoiSuy = uiaxes(r2);
            title(app.AxNoiSuy, 'Đồ thị nội suy');
            xlabel(app.AxNoiSuy, 'x');
            ylabel(app.AxNoiSuy, 'y');
            grid(app.AxNoiSuy, 'on');

            % Tab 3: Hoi quy
            app.TabHoiQuy = uitab(app.TabGroup, 'Title', 'Hồi quy', 'BackgroundColor', bgApp);
            g3 = uigridlayout(app.TabHoiQuy, [1, 2], 'ColumnWidth', {380, '1x'}, ...
                'Padding', [10 10 10 10], 'ColumnSpacing', 12, 'BackgroundColor', bgApp);

            p3Left = uipanel(g3, 'Title', 'Thông số & Kết quả hồi quy', ...
                'FontWeight', 'bold', 'BackgroundColor', bgCard);
            f3 = uigridlayout(p3Left, [8, 2], 'ColumnWidth', {150, '1x'}, ...
                'RowHeight', {30, 30, 30, 30, 38, 30, 30, '1x'}, ...
                'RowSpacing', 8, 'Padding', [12 12 12 12], 'BackgroundColor', bgCard);

            app.addFormLabel(f3, 1, 'Dữ liệu x:');
            app.EdtHoiQuyX = uieditfield(f3, 'text', 'Value', '6 7 11 15 17 21 23 29 29 37 39');
            app.EdtHoiQuyX.Layout.Row = 1;
            app.EdtHoiQuyX.Layout.Column = 2;

            app.addFormLabel(f3, 2, 'Dữ liệu y:');
            app.EdtHoiQuyY = uieditfield(f3, 'text', 'Value', '29 21 29 14 21 15 7 7 13 0 3');
            app.EdtHoiQuyY.Layout.Row = 2;
            app.EdtHoiQuyY.Layout.Column = 2;

            app.addFormLabel(f3, 3, 'Phương pháp:');
            app.DropHoiQuyPP = uidropdown(f3, ...
                'Items', {'Tuyến tính (a*x + b)', 'Hàm mũ (a*x^b)', 'Mũ e (a*e^(b*x))', 'Logarit (a + b*ln(x))'}, ...
                'Value', 'Tuyến tính (a*x + b)');
            app.DropHoiQuyPP.Layout.Row = 3;
            app.DropHoiQuyPP.Layout.Column = 2;

            app.addFormLabel(f3, 4, 'Giá trị cần dự đoán x:');
            app.EdtHoiQuyXVal = uieditfield(f3, 'text', 'Value', '20');
            app.EdtHoiQuyXVal.Layout.Row = 4;
            app.EdtHoiQuyXVal.Layout.Column = 2;

            [app.BtnHoiQuyTinh, app.BtnHoiQuyXoa, app.BtnHoiQuyMau] = app.createActionRow(f3, 5);
            app.BtnHoiQuyTinh.ButtonPushedFcn = @(~,~) app.onHoiQuyTinh();
            app.BtnHoiQuyXoa.ButtonPushedFcn = @(~,~) app.onHoiQuyXoa();
            app.BtnHoiQuyMau.ButtonPushedFcn = @(~,~) app.onHoiQuyMau();

            app.addFormLabel(f3, 6, 'Phương trình hồi quy:', true);
            app.EdtHoiQuyPT = uieditfield(f3, 'text', 'Editable', 'off', ...
                'BackgroundColor', bgReadOnly, 'FontWeight', 'bold');
            app.EdtHoiQuyPT.Layout.Row = 6;
            app.EdtHoiQuyPT.Layout.Column = 2;

            app.addFormLabel(f3, 7, 'Kết quả dự đoán:', true);
            app.EdtHoiQuyKq = uieditfield(f3, 'text', 'Editable', 'off', ...
                'BackgroundColor', bgReadOnly, 'FontWeight', 'bold');
            app.EdtHoiQuyKq.Layout.Row = 7;
            app.EdtHoiQuyKq.Layout.Column = 2;

            p3Right = uipanel(g3, 'Title', 'Đồ thị hàm hồi quy', ...
                'FontWeight', 'bold', 'BackgroundColor', bgCard);
            r3 = uigridlayout(p3Right, [1, 1], 'Padding', [8 8 8 8], 'BackgroundColor', bgCard);
            app.AxHoiQuy = uiaxes(r3);
            title(app.AxHoiQuy, 'Đồ thị hồi quy');
            xlabel(app.AxHoiQuy, 'x');
            ylabel(app.AxHoiQuy, 'y');
            grid(app.AxHoiQuy, 'on');

            % Tab 4: Dao ham
            app.TabDaoHam = uitab(app.TabGroup, 'Title', 'Đạo hàm', 'BackgroundColor', bgApp);
            g4 = uigridlayout(app.TabDaoHam, [1, 2], 'ColumnWidth', {430, '1x'}, ...
                'Padding', [10 10 10 10], 'ColumnSpacing', 12, 'BackgroundColor', bgApp);

            p4Left = uipanel(g4, 'Title', 'Thông số tính đạo hàm số', ...
                'FontWeight', 'bold', 'BackgroundColor', bgCard);
            f4 = uigridlayout(p4Left, [11, 2], 'ColumnWidth', {185, '1x'}, ...
                'RowHeight', {30, 30, 30, 30, 30, 30, 30, 30, 20, 38, '1x'}, ...
                'RowSpacing', 7, 'Padding', [12 12 12 12], 'BackgroundColor', bgCard);

            app.addFormLabel(f4, 1, 'Chế độ đầu vào:');
            app.DropDaoHamMode = uidropdown(f4, 'Items', {'Hàm số', 'Bảng dữ liệu x, y'}, ...
                'Value', 'Hàm số', 'ValueChangedFcn', @(~,~) app.onDaoHamModeChanged());
            app.DropDaoHamMode.Layout.Row = 1;
            app.DropDaoHamMode.Layout.Column = 2;

            app.addFormLabel(f4, 2, 'Dữ liệu x:');
            app.EdtDaoHamX = uieditfield(f4, 'text', 'Value', '0 0.25 0.5 0.75 1', 'Enable', 'off');
            app.EdtDaoHamX.Layout.Row = 2;
            app.EdtDaoHamX.Layout.Column = 2;

            app.addFormLabel(f4, 3, 'Dữ liệu y:');
            app.EdtDaoHamY = uieditfield(f4, 'text', 'Value', '1.2 1.103515625 0.925 0.636328125 0.2', 'Enable', 'off');
            app.EdtDaoHamY.Layout.Row = 3;
            app.EdtDaoHamY.Layout.Column = 2;

            app.addFormLabel(f4, 4, 'Hàm số f(x):');
            app.EdtDaoHamHam = uieditfield(f4, 'text', 'Value', '-0.1*x^4 - 0.15*x^3 - 0.5*x^2 - 0.25*x + 1.2');
            app.EdtDaoHamHam.Layout.Row = 4;
            app.EdtDaoHamHam.Layout.Column = 2;

            app.addFormLabel(f4, 5, 'Bước h:');
            app.EdtDaoHamH = uieditfield(f4, 'text', 'Value', '0.25');
            app.EdtDaoHamH.Layout.Row = 5;
            app.EdtDaoHamH.Layout.Column = 2;

            app.addFormLabel(f4, 6, 'Giá trị x0 cần tính đạo hàm:');
            app.EdtDaoHamX0 = uieditfield(f4, 'text', 'Value', '0.5');
            app.EdtDaoHamX0.Layout.Row = 6;
            app.EdtDaoHamX0.Layout.Column = 2;

            app.addFormLabel(f4, 7, 'Phương pháp:');
            app.DropDaoHamPP = uidropdown(f4, ...
                'Items', {'Xấp xỉ tiến', 'Xấp xỉ lùi', 'Xấp xỉ trung tâm'}, ...
                'Value', 'Xấp xỉ tiến', 'ValueChangedFcn', @(~,~) app.onDaoHamPPChanged());
            app.DropDaoHamPP.Layout.Row = 7;
            app.DropDaoHamPP.Layout.Column = 2;

            app.addFormLabel(f4, 8, 'Bậc sai số:');
            app.DropDaoHamBac = uidropdown(f4, 'Items', {'O(h)', 'O(h^2)'}, 'Value', 'O(h^2)');
            app.DropDaoHamBac.Layout.Row = 8;
            app.DropDaoHamBac.Layout.Column = 2;

            app.LblDaoHamChuThich = uilabel(f4, 'Text', '', ...
                'FontSize', 11, 'FontColor', [0.42 0.46 0.52]);
            app.LblDaoHamChuThich.Layout.Row = 9;
            app.LblDaoHamChuThich.Layout.Column = [1, 2];

            [app.BtnDaoHamTinh, app.BtnDaoHamXoa, app.BtnDaoHamMau] = app.createActionRow(f4, 10);
            app.BtnDaoHamTinh.ButtonPushedFcn = @(~,~) app.onDaoHamTinh();
            app.BtnDaoHamXoa.ButtonPushedFcn = @(~,~) app.onDaoHamXoa();
            app.BtnDaoHamMau.ButtonPushedFcn = @(~,~) app.onDaoHamMau();

            p4Right = uipanel(g4, 'Title', 'Kết quả tính đạo hàm', ...
                'FontWeight', 'bold', 'BackgroundColor', bgCard);
            r4 = uigridlayout(p4Right, [4, 2], 'ColumnWidth', {190, '1x'}, ...
                'RowHeight', {36, 26, 220, '1x'}, 'RowSpacing', 10, ...
                'Padding', [18 18 18 18], 'BackgroundColor', bgCard);

            lblDhKq = uilabel(r4, 'Text', 'Kết quả đạo hàm f''(x0):', ...
                'FontWeight', 'bold', 'FontSize', 13, 'FontColor', [0.12 0.15 0.20]);
            lblDhKq.Layout.Row = 1;
            lblDhKq.Layout.Column = 1;

            app.EdtDaoHamKq = uieditfield(r4, 'text', 'Editable', 'off', ...
                'BackgroundColor', bgReadOnly, 'FontWeight', 'bold', 'FontSize', 14);
            app.EdtDaoHamKq.Layout.Row = 1;
            app.EdtDaoHamKq.Layout.Column = 2;

            lblDhTT = uilabel(r4, 'Text', 'Tóm tắt chế độ & công thức sử dụng:', ...
                'FontWeight', 'bold', 'FontColor', [0.12 0.15 0.20]);
            lblDhTT.Layout.Row = 2;
            lblDhTT.Layout.Column = [1, 2];

            app.TxtDaoHamTomTat = uitextarea(r4, 'Editable', 'off', ...
                'Value', {'Nhấn nút Tính để xem kết quả và tóm tắt thông số.'}, ...
                'BackgroundColor', [0.98 0.99 1.00], 'FontSize', 13);
            app.TxtDaoHamTomTat.Layout.Row = 3;
            app.TxtDaoHamTomTat.Layout.Column = [1, 2];

            % Tab 5: Tich phan
            app.TabTichPhan = uitab(app.TabGroup, 'Title', 'Tích phân', 'BackgroundColor', bgApp);
            g5 = uigridlayout(app.TabTichPhan, [1, 2], 'ColumnWidth', {390, '1x'}, ...
                'Padding', [10 10 10 10], 'ColumnSpacing', 12, 'BackgroundColor', bgApp);

            p5Left = uipanel(g5, 'Title', 'Thông số & Kết quả tích phân', ...
                'FontWeight', 'bold', 'BackgroundColor', bgCard);
            f5 = uigridlayout(p5Left, [11, 2], 'ColumnWidth', {150, '1x'}, ...
                'RowHeight', {30, 30, 30, 30, 30, 30, 30, 30, 38, 32, '1x'}, ...
                'RowSpacing', 7, 'Padding', [12 12 12 12], 'BackgroundColor', bgCard);

            app.addFormLabel(f5, 1, 'Chế độ đầu vào:');
            app.DropTichPhanMode = uidropdown(f5, 'Items', {'Hàm số', 'Bảng dữ liệu x, y'}, ...
                'Value', 'Hàm số', 'ValueChangedFcn', @(~,~) app.onTichPhanModeChanged());
            app.DropTichPhanMode.Layout.Row = 1;
            app.DropTichPhanMode.Layout.Column = 2;

            app.addFormLabel(f5, 2, 'Dữ liệu x:');
            app.EdtTichPhanX = uieditfield(f5, 'text', 'Value', '1 1.5 2 2.5 3 3.5 4', 'Enable', 'off');
            app.EdtTichPhanX.Layout.Row = 2;
            app.EdtTichPhanX.Layout.Column = 2;

            app.addFormLabel(f5, 3, 'Dữ liệu y:');
            app.EdtTichPhanY = uieditfield(f5, 'text', ...
                'Value', '0.5 0.307692 0.2 0.137931 0.1 0.0754717 0.0588235', 'Enable', 'off');
            app.EdtTichPhanY.Layout.Row = 3;
            app.EdtTichPhanY.Layout.Column = 2;

            app.addFormLabel(f5, 4, 'Hàm số f(x):');
            app.EdtTichPhanHam = uieditfield(f5, 'text', 'Value', '1/(1 + x^2)');
            app.EdtTichPhanHam.Layout.Row = 4;
            app.EdtTichPhanHam.Layout.Column = 2;

            app.addFormLabel(f5, 5, 'Cận dưới a:');
            app.EdtTichPhanA = uieditfield(f5, 'text', 'Value', '1');
            app.EdtTichPhanA.Layout.Row = 5;
            app.EdtTichPhanA.Layout.Column = 2;

            app.addFormLabel(f5, 6, 'Cận trên b:');
            app.EdtTichPhanB = uieditfield(f5, 'text', 'Value', '5');
            app.EdtTichPhanB.Layout.Row = 6;
            app.EdtTichPhanB.Layout.Column = 2;

            app.addFormLabel(f5, 7, 'Số đoạn chia N:');
            app.EdtTichPhanN = uieditfield(f5, 'text', 'Value', '6');
            app.EdtTichPhanN.Layout.Row = 7;
            app.EdtTichPhanN.Layout.Column = 2;

            app.addFormLabel(f5, 8, 'Phương pháp:');
            app.DropTichPhanPP = uidropdown(f5, ...
                'Items', {'Hình thang', 'Simpson 1/3', 'Simpson 3/8'}, 'Value', 'Simpson 3/8');
            app.DropTichPhanPP.Layout.Row = 8;
            app.DropTichPhanPP.Layout.Column = 2;

            [app.BtnTichPhanTinh, app.BtnTichPhanXoa, app.BtnTichPhanMau] = app.createActionRow(f5, 9);
            app.BtnTichPhanTinh.ButtonPushedFcn = @(~,~) app.onTichPhanTinh();
            app.BtnTichPhanXoa.ButtonPushedFcn = @(~,~) app.onTichPhanXoa();
            app.BtnTichPhanMau.ButtonPushedFcn = @(~,~) app.onTichPhanMau();

            app.addFormLabel(f5, 10, 'Kết quả tích phân I:', true);
            app.EdtTichPhanKq = uieditfield(f5, 'text', 'Editable', 'off', ...
                'BackgroundColor', bgReadOnly, 'FontWeight', 'bold');
            app.EdtTichPhanKq.Layout.Row = 10;
            app.EdtTichPhanKq.Layout.Column = 2;

            p5Right = uipanel(g5, 'Title', 'Đồ thị minh họa vùng diện tích tích phân', ...
                'FontWeight', 'bold', 'BackgroundColor', bgCard);
            r5 = uigridlayout(p5Right, [1, 1], 'Padding', [8 8 8 8], 'BackgroundColor', bgCard);
            app.AxTichPhan = uiaxes(r5);
            title(app.AxTichPhan, 'Minh họa tích phân');
            xlabel(app.AxTichPhan, 'x');
            ylabel(app.AxTichPhan, 'y');
            grid(app.AxTichPhan, 'on');

            % Tab 6: Gioi thieu nhom
            app.TabGioiThieu = uitab(app.TabGroup, 'Title', 'Giới thiệu nhóm', 'BackgroundColor', bgApp);
            g6 = uigridlayout(app.TabGioiThieu, [2, 1], 'RowHeight', {'1.1x', '1x'}, ...
                'Padding', [14 14 14 14], 'RowSpacing', 12, 'BackgroundColor', bgApp);

            p6Top = uipanel(g6, 'Title', 'Thông tin đồ án & sinh viên thực hiện', ...
                'FontWeight', 'bold', 'BackgroundColor', bgCard);
            gtTopGrid = uigridlayout(p6Top, [1, 1], 'Padding', [10 10 10 10], 'BackgroundColor', bgCard);

            infoData = {
                'Đề tài', 'Xây dựng ứng dụng giải các bài toán Phương pháp tính trên MATLAB App Designer';
                'Môn học', 'Thực hành phương pháp tính';
                'Lớp', '24DTV_DKD3';
                'Giảng viên môn', 'Thầy Huỳnh Quốc Thịnh, Thầy Lê Việt Dũng';
                'Sinh viên thực hiện', 'Phạm Minh Phát';
                'MSSV', '24207033';
                'Trường', 'Đại học Khoa học Tự nhiên, ĐHQG-HCM (HCMUS)';
                'Hình thức thực hiện', 'Cá nhân (100%)';
                'Kho lưu trữ GitHub', 'https://github.com/phatgoin-ctrl/DoAn_PPT_24207033'
            };
            app.TblThongTin = uitable(gtTopGrid, 'Data', infoData, ...
                'ColumnName', {'Hạng mục', 'Nội dung chi tiết'}, ...
                'ColumnWidth', {200, '1x'}, 'RowName', {});

            p6Bot = uipanel(g6, 'Title', 'Tóm tắt 5 nhóm bài toán đã xây dựng', ...
                'FontWeight', 'bold', 'BackgroundColor', bgCard);
            gtBotGrid = uigridlayout(p6Bot, [1, 1], 'Padding', [10 10 10 10], 'BackgroundColor', bgCard);

            nhomData = {
                '1', 'Tìm nghiệm phương trình', 'Chia đôi, Lặp đơn, Newton (tiếp tuyến)', 'Vẽ đồ thị hàm số và xuất bảng chi tiết từng bước lặp';
                '2', 'Nội suy đa thức', 'Nội suy Newton (tỷ sai phân), Nội suy Lagrange', 'Tìm biểu thức đa thức P(x), tính giá trị nội suy và vẽ đường cong';
                '3', 'Hồi quy dữ liệu', 'Tuyến tính, Hàm mũ (a*x^b), Mũ e (a*e^(b*x)), Logarit', 'Xác định phương trình hồi quy, dự đoán giá trị và vẽ đồ thị';
                '4', 'Đạo hàm số', 'Xấp xỉ tiến, Xấp xỉ lùi, Xấp xỉ trung tâm', 'Hỗ trợ chế độ Hàm số và Bảng dữ liệu với bậc sai số O(h), O(h^2)';
                '5', 'Tích phân số', 'Hình thang, Simpson 1/3, Simpson 3/8', 'Hỗ trợ chế độ Hàm số và Bảng dữ liệu kèm tô màu miền diện tích'
            };
            app.TblNhomBaiToan = uitable(gtBotGrid, 'Data', nhomData, ...
                'ColumnName', {'STT', 'Nhóm bài toán', 'Các phương pháp cài đặt', 'Chức năng trên giao diện'}, ...
                'ColumnWidth', {50, 180, 300, '1x'}, 'RowName', {});

            if app.OwnsFigure
                app.UIFigure.Visible = 'on';
            end
        end
    end

    methods (Access = public)

        function app = App_PPT(targetFig)
            addpath(fullfile(fileparts(mfilename('fullpath')), 'functions'));
            if nargin >= 1 && ~isempty(targetFig)
                app.OwnsFigure = false;
                app.UIFigure = targetFig;
                createComponents(app);
            else
                app.OwnsFigure = true;
                createComponents(app);
                registerApp(app, app.UIFigure);
            end

            if nargout == 0
                clear app
            end
        end

        function delete(app)
            if app.OwnsFigure && isvalid(app.UIFigure)
                delete(app.UIFigure);
            end
        end
    end
end

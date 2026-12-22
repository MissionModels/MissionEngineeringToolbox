function ato = ATODecoder(filename)
%ATODecoder  Parse a text USMTF-style Air Tasking Order and plot it.
%   ato = ATODecoder('exercise_ato.txt')
%
% Expects plain-text sets terminated by '//', fields separated by '/'.
% This is a practical reader for common unclassified exercise layouts, not a
% full USMTF validator. Field positions vary; unknown sets are kept raw.

    if nargin < 1 || ~isfile(filename)
        error('Provide a path to an existing ATO text file.');
    end

    raw = fileread(filename);
    raw = strrep(raw, char(13), '');          % drop CR
    sets = splitSets(raw);

    ato = struct();
    ato.sourceFile = filename;
    ato.header = struct('exercise','', 'operation','', 'msgid','', ...
                        'originator','', 'dtg','', 'periodStart','', ...
                        'periodEnd','', 'classification','');
    ato.missions = struct('id',{}, 'packageId',{}, 'numAc',{}, 'acType',{}, ...
                          'callsign',{}, 'missionType',{}, 'startTime',{}, ...
                          'endTime',{}, 'task',{}, 'target',{}, ...
                          'lat',{}, 'lon',{}, 'raw',{});
    ato.other = struct('name',{}, 'fields',{}, 'raw',{});

    current = [];
    for i = 1:numel(sets)
        s = sets(i);
        name = upper(strtrim(s.name));
        f = s.fields;

        switch name
            case 'EXER'
                ato.header.exercise = joinFields(f);
            case 'OPER'
                ato.header.operation = joinFields(f);
            case 'MSGID'
                ato.header.msgid = joinFields(f);
                if numel(f) >= 1, ato.header.originator = f{1}; end
            case {'CLAS', 'CLASS'}
                ato.header.classification = joinFields(f);
            case 'PERIOD'
                if numel(f) >= 1, ato.header.periodStart = f{1}; end
                if numel(f) >= 3, ato.header.periodEnd = f{3}; end
                if numel(f) == 2, ato.header.periodEnd = f{2}; end
            case {'DTG', 'TIME'}
                ato.header.dtg = joinFields(f);
            case {'AIRTASK', 'MSN', 'AMSNTASK', 'TASK'}
                if ~isempty(current)
                    ato.missions(end+1) = current; %#ok<AGROW>
                end
                current = blankMission();
                current.raw = s.raw;
                current.id = fieldAt(f, 1);
                current.packageId = fieldAt(f, 1);
                current.numAc = fieldAt(f, 2);
                current.acType = fieldAt(f, 3);
                current.callsign = fieldAt(f, 4);
                current.missionType = fieldAt(f, 5);
                current.task = fieldAt(f, 5);
                current.startTime = firstDTG(f);
                current.endTime = secondDTG(f);
            case {'AMSNDAT', 'MSNDAT', 'CONTROLDAT'}
                if isempty(current), current = blankMission(); end
                if isempty(current.callsign)
                    current.callsign = fieldAt(f, 1);
                end
                if isempty(current.startTime)
                    current.startTime = firstDTG(f);
                    current.endTime = secondDTG(f);
                end
                current.raw = appendRaw(current.raw, s.raw);
            case {'AMSNLOC', 'MSNLOC', 'GTGTLOC', 'LOC', 'TGTLOC', 'DESTLOC'}
                if isempty(current), current = blankMission(); end
                [lat, lon, label] = parseLocationFields(f);
                if ~isnan(lat)
                    current.lat = lat;
                    current.lon = lon;
                end
                if ~isempty(label) && isempty(current.target)
                    current.target = label;
                end
                current.raw = appendRaw(current.raw, s.raw);
            otherwise
                ato.other(end+1) = struct('name', name, 'fields', {f}, 'raw', s.raw); %#ok<AGROW>
                % Attach a trailing location-like set to the open mission if it has coords.
                if ~isempty(current)
                    [lat, lon, label] = parseLocationFields(f);
                    if ~isnan(lat) && isnan(current.lat)
                        current.lat = lat;
                        current.lon = lon;
                        if isempty(current.target), current.target = label; end
                    end
                end
        end
    end
    if ~isempty(current)
        ato.missions(end+1) = current;
    end

    % Fill missing ids so the plot has labels.
    for k = 1:numel(ato.missions)
        if isempty(ato.missions(k).id)
            ato.missions(k).id = sprintf('MSN%03d', k);
        end
        if isempty(ato.missions(k).callsign)
            ato.missions(k).callsign = ato.missions(k).id;
        end
    end

    ato.table = missionsToTable(ato.missions);
    visualiseATO(ato);
end

function sets = splitSets(raw)
    % Sets end with '//' ; ignore blank lines. Continuation lines are joined.
    text = regexprep(raw, '\s*//\s*', '//\n');
    lines = regexp(text, '\r?\n', 'split');
    buf = '';
    sets = struct('name',{}, 'fields',{}, 'raw',{});
    for i = 1:numel(lines)
        line = strtrim(lines{i});
        if isempty(line) || startsWith(line, '#') || startsWith(line, '%')
            continue
        end
        buf = strtrim([buf ' ' line]); %#ok<AGROW>
        if endsWith(buf, '//')
            body = regexprep(buf, '//$', '');
            parts = regexp(body, '/', 'split');
            parts = cellfun(@strtrim, parts, 'UniformOutput', false);
            parts(cellfun(@isempty, parts)) = [];
            if ~isempty(parts)
                sets(end+1) = struct( ... 
                    'name', parts{1}, ...
                    'fields', {parts(2:end)}, ...
                    'raw', buf); %#ok<AGROW>
            end
            buf = '';
        end
    end
end

function m = blankMission()
    m = struct('id','', 'packageId','', 'numAc','', 'acType','', ...
               'callsign','', 'missionType','', 'startTime','', ...
               'endTime','', 'task','', 'target','', ...
               'lat', nan, 'lon', nan, 'raw','');
end

function s = fieldAt(f, k)
    if numel(f) >= k
        s = strtrim(f{k});
    else
        s = '';
    end
end

function s = joinFields(f)
    if isempty(f)
        s = '';
    else
        s = strjoin(f, '/');
    end
end

function s = appendRaw(a, b)
    if isempty(a), s = b; else, s = [a newline b]; end
end

function dtg = firstDTG(fields)
    dtg = '';
    for i = 1:numel(fields)
        if isDTG(fields{i})
            dtg = fields{i};
            return
        end
    end
end

function dtg = secondDTG(fields)
    dtg = '';
    n = 0;
    for i = 1:numel(fields)
        if isDTG(fields{i})
            n = n + 1;
            if n == 2
                dtg = fields{i};
                return
            end
        end
    end
end

function tf = isDTG(s)
    % DDHHmmZ or DDHHmmZMON (e.g. 140600Z, 141200ZNOV)
    tf = ~isempty(regexp(s, '^\d{6}Z([A-Z]{3})?$', 'once'));
end

function [lat, lon, label] = parseLocationFields(fields)
    lat = nan; lon = nan; label = '';
    for i = 1:numel(fields)
        tok = upper(strtrim(fields{i}));
        if isempty(label) && ~isempty(regexp(tok, '^[A-Z][A-Z0-9 \-]{2,}$', 'once')) ...
                && isempty(regexp(tok, '\d{4,6}[NS]\d{5,7}[EW]', 'once'))
            label = fields{i};
        end
        [la, lo] = parseCoordToken(tok);
        if ~isnan(la)
            lat = la; lon = lo;
        end
    end
end

function [lat, lon] = parseCoordToken(tok)
    lat = nan; lon = nan;
    % 351230N0453015E  or 3512N04530E  or separate handled by caller as one token
    m = regexp(tok, '^(\d{4,6})([NS])(\d{5,7})([EW])$', 'tokens', 'once');
    if isempty(m)
        return
    end
    lat = dmsToDeg(m{1}, m{2});
    lon = dmsToDeg(m{3}, m{4});
end

function deg = dmsToDeg(numStr, hemi)
    n = numel(numStr);
    if n == 4          % DDMM
        d = str2double(numStr(1:2));
        m = str2double(numStr(3:4));
        s = 0;
    elseif n == 5      % DDDMM
        d = str2double(numStr(1:3));
        m = str2double(numStr(4:5));
        s = 0;
    elseif n == 6      % DDMMSS
        d = str2double(numStr(1:2));
        m = str2double(numStr(3:4));
        s = str2double(numStr(5:6));
    elseif n == 7      % DDDMMSS
        d = str2double(numStr(1:3));
        m = str2double(numStr(4:5));
        s = str2double(numStr(6:7));
    else
        deg = nan;
        return
    end
    deg = d + m/60 + s/3600;
    if any(strcmp(hemi, {'S','W'}))
        deg = -deg;
    end
end

function t = missionsToTable(missions)
    if isempty(missions)
        t = table();
        return
    end
    n = numel(missions);
    id = strings(n,1); cs = strings(n,1); typ = strings(n,1);
    ac = strings(n,1); t0 = strings(n,1); t1 = strings(n,1);
    lat = nan(n,1); lon = nan(n,1);
    for k = 1:n
        id(k) = string(missions(k).id);
        cs(k) = string(missions(k).callsign);
        typ(k) = string(missions(k).missionType);
        ac(k) = string(missions(k).acType);
        t0(k) = string(missions(k).startTime);
        t1(k) = string(missions(k).endTime);
        lat(k) = missions(k).lat;
        lon(k) = missions(k).lon;
    end
    t = table(id, cs, ac, typ, t0, t1, lat, lon, ...
        'VariableNames', {'Mission','Callsign','Aircraft','Type','Start','End','Lat','Lon'});
end

function visualiseATO(ato)
    n = numel(ato.missions);
    figure('Name', 'Air Tasking Order', 'Color', 'w', 'Position', [80 80 1100 640]);

    subplot(1,2,1);
    if n == 0
        text(0.5, 0.5, 'No mission sets found', 'HorizontalAlignment', 'center');
        axis off;
    else
        [yStart, yEnd, labels, hasTime] = missionWindows(ato.missions);
        hold on;
        for k = 1:n
            if ~hasTime(k)
                plot(0, k, 'o', 'MarkerSize', 8);
                continue
            end
            x0 = yStart(k); x1 = yEnd(k);
            if x1 < x0, x1 = x1 + 24; end   % cross midnight, hours
            patch([x0 x1 x1 x0], [k-0.35 k-0.35 k+0.35 k+0.35], ...
                  [0.20 0.45 0.75], 'FaceAlpha', 0.85, 'EdgeColor', 'none');
        end
        set(gca, 'YTick', 1:n, 'YTickLabel', labels, 'YDir', 'reverse');
        xlabel('Hour (from earliest start, or Z-hour if absolute)');
        title('Mission windows');
        grid on; box on;
        ylim([0.4 n+0.6]);
        hold off;
    end

    subplot(1,2,2);
    lat = arrayfun(@(m) m.lat, ato.missions);
    lon = arrayfun(@(m) m.lon, ato.missions);
    ok = ~isnan(lat) & ~isnan(lon);
    if ~any(ok)
        text(0.5, 0.5, 'No coordinates parsed', 'HorizontalAlignment', 'center');
        axis off;
    else
        geoplot(lat(ok), lon(ok), 'o', 'MarkerSize', 8, 'LineWidth', 1.5);
        hold on;
        names = arrayfun(@(m) string(m.callsign), ato.missions(ok));
        % geolabel may be unavailable on older releases; text via data tip is enough
        title('Parsed locations');
        legend(cellstr(names), 'Location', 'best', 'Interpreter', 'none');
        hold off;
    end

    hdr = ato.header;
    sgtitle(sprintf('ATO  %s   %s  ->  %s', ...
        char(stringOr(hdr.msgid, ato.sourceFile)), ...
        char(stringOr(hdr.periodStart, '?')), ...
        char(stringOr(hdr.periodEnd, '?'))), 'Interpreter', 'none');

    if ~isempty(ato.table)
        disp(ato.table);
    end
end

function [x0, x1, labels, hasTime] = missionWindows(missions)
    n = numel(missions);
    hours = nan(n,2);
    for k = 1:n
        hours(k,1) = dtgToHour(missions(k).startTime);
        hours(k,2) = dtgToHour(missions(k).endTime);
    end
    hasTime = ~isnan(hours(:,1));
    base = min(hours(hasTime,1));
    if isempty(base) || isnan(base), base = 0; end
    x0 = hours(:,1) - base;
    x1 = hours(:,2) - base;
    x1(isnan(x1)) = x0(isnan(x1)) + 1;   % 1 h placeholder if end missing
    labels = cell(n,1);
    for k = 1:n
        labels{k} = sprintf('%s  %s', missions(k).callsign, missions(k).missionType);
    end
end

function h = dtgToHour(dtg)
    h = nan;
    if isempty(dtg), return; end
    m = regexp(dtg, '^(\d{2})(\d{2})(\d{2})Z', 'tokens', 'once');
    if isempty(m), return; end
    day = str2double(m{1});
    hh = str2double(m{2});
    mm = str2double(m{3});
    h = day*24 + hh + mm/60;   % day-of-month * 24; fine within one ATO day span
end

function s = stringOr(a, b)
    if isempty(a), s = b; else, s = a; end
end
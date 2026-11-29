% D1: daily maps from OUR pipeline, counterpart of Axel's maps AX1-AX3 (same day, 2 Feb 1973), Jo 2026-11-27.
%  Pixels and SIC as B7/B8: correct_day.m (A6b, NIT = 2), all corrected pixels |lat| >= 50, tie points of the day.
%  Resampling: 30 km polar-stereographic grid of C2/B8 (cell mean of all pixels of all orbits of the day, no
%  interpolation), so the maps are directly comparable with C2 and B8. Land grey (ERA5, cells seen only as land).
%  D1_sic_day_map:      rows Arctic / Antarctic, columns SIC uncorrected / corrected (not clipped; colour range =
%                       data min/max per hemisphere, same for uncorrected and corrected, Jo 2026-11-29)
%  D2_tiepoint_tb_map:  T_B of the tie-point cluster pixels (water and ice), corrected T_B, rows Arctic / Antarctic
% Run from the project root:  matlab -batch "addpath('src/matlab'); run('src/matlab/d1_day_maps.m')"
% Outputs: output/D1_sic_day_map.png, output/D2_tiepoint_tb_map.png
cd(fileparts(fileparts(fileparts(mfilename('fullpath')))));
addpath(fullfile('src','matlab'));
day = "0202";
files = dir(fullfile('ESMR_colocated_filtered','*.nc'));
fday  = string(regexp({files.name}, '1973m(\d{4})t', 'tokens', 'once'));
fi = find(fday == day);
fn = arrayfun(@(k) fullfile(files(k).folder, files(k).name), fi, 'UniformOutput', false);
[O, TP] = correct_day(fn, 2);

Re = 6371; dx = 30; L = 4800; g = (-L + dx/2):dx:(L - dx/2); n = numel(g);   % grid of C2 (row 1 = bottom)
hn = 'NS'; names = ["Arctic", "Antarctic"];
for h = 1:2
    tp = TP.(hn(h));
    G = struct('n', zeros(n), 'su', zeros(n), 'sc', zeros(n), 'nl', zeros(n), 'nt', zeros(n), 'tb', zeros(n));
    for k = 1:numel(O)
        o = O(k);
        if h == 1, hm = o.lat > 45; else, hm = o.lat < -45; end
        ml = hm & isnan(o.sst);                                   % ERA5 land (display only)
        [r, q, ok] = cellidx(h, o.lat(ml), o.lon(ml), Re, L, dx, n);
        G.nl = G.nl + accumarray([r(ok) q(ok)], 1, [n n]);
        m = hm & ~isnan(o.dtb);
        if any(m(:))
            tb = o.tb_f(m);
            su = (tb - tp.water_u) / (tp.ice_u - tp.water_u);
            sc = (tb + o.dtb(m) - tp.water_c) / (tp.ice_c - tp.water_c);
            [r, q, ok] = cellidx(h, o.lat(m), o.lon(m), Re, L, dx, n); sub = [r(ok) q(ok)];
            G.n  = G.n  + accumarray(sub, 1, [n n]);
            G.su = G.su + accumarray(sub, 100 * su(ok), [n n]);
            G.sc = G.sc + accumarray(sub, 100 * sc(ok), [n n]);
        end
        t = hm & (o.mw | o.mi) & ~isnan(o.dtb);                   % tie-point cluster pixels
        if any(t(:))
            [r, q, ok] = cellidx(h, o.lat(t), o.lon(t), Re, L, dx, n); sub = [r(ok) q(ok)];
            tbc = o.tb_f(t) + o.dtb(t);
            G.nt = G.nt + accumarray(sub, 1, [n n]);
            G.tb = G.tb + accumarray(sub, tbc(ok), [n n]);
        end
    end
    M(h) = G; %#ok<SAGROW>
end

C2 = load(fullfile('output', 'C2_results.mat'), 'landO');            % monthly ERA5 land mask of C2 (same grid)
[GX, GY] = meshgrid(g, g); out50 = hypot(GX, GY) > 2*Re*tand(20);    % outside |lat| = 50 deg (rule 8)
gk = g / 1000;
% ---- D1: SIC uncorrected / corrected ----
fig = figure('Visible','off','Color','w','Position',[50 50 1250 1150]);
tl = tiledlayout(fig, 2, 2, 'TileSpacing','compact','Padding','compact');
col = ["uncorrected", "corrected"];
for h = 1:2
    G = M(h); land = (C2.landO(:, :, h) | G.nl > G.n) & ~out50;
    Z = {G.su ./ G.n, G.sc ./ G.n};
    for c = 1:2, z = Z{c}; z(G.n == 0) = NaN; z = fillholes(z, land); z(out50) = NaN; Z{c} = z; end
    v = [Z{1}(:); Z{2}(:)]; lim = [floor(min(v)/10) ceil(max(v)/10)] * 10;   % one range per hemisphere, from the data
    fprintf('D1 %s: SIC %.1f to %.1f %%, colour range [%d %d]\n', names(h), min(v), max(v), lim);
    for c = 1:2
        ax = nexttile(tl); hold(ax, 'on');
        z = Z{c};
        mapit(ax, gk, z, land, n, Re);
        colormap(ax, jet(256)); clim(ax, lim);                       % rule 3, SIC not clipped, full data range
        if c == 2, cb = colorbar(ax); cb.Label.String = 'SIC [%]'; end
        title(ax, sprintf('%s, %s', names(h), col(c)));
        if h == 2, xlabel(ax, 'x [1000 km]'); else, xticklabels(ax, []); end
        if c == 1, ylabel(ax, 'y [1000 km]'); else, yticklabels(ax, []); end
    end
end
% caption (report): SIC on 2 Feb 1973 from this work, left without, right with the RTM correction (2 iterations, daily
% tie points); all orbits of the day averaged on the 30 km polar grid (no interpolation), SIC not clipped (colour
% range = full data range, one per hemisphere, same for both columns); white: no
% data, grey: land (ERA5), circles every 10 deg latitude. Same day as Axel's maps AX2/AX3. Single empty ocean cells
% (gaps between scan lines) are filled with the mean of their neighbours for the display only.
report_style(fig, 'width', 'full', 'aspect', 0.92);
exportgraphics(fig, fullfile('output', 'D1_sic_day_map.png'), 'Resolution', 150);
close(fig);

% ---- D2: tie-point T_B ----
fig = figure('Visible','off','Color','w','Position',[50 50 620 1150]);
tl = tiledlayout(fig, 2, 1, 'TileSpacing','compact','Padding','compact');
for h = 1:2
    G = M(h); land = (C2.landO(:, :, h) | G.nl > G.n) & ~out50;
    ax = nexttile(tl); hold(ax, 'on');
    z = G.tb ./ G.nt; z(G.nt == 0) = NaN; z = fillholes(z, land); z(out50) = NaN;
    mapit(ax, gk, z, land, n, Re);
    colormap(ax, parula(256)); clim(ax, [120 260]);               % rule 4
    cb = colorbar(ax); cb.Label.String = 'T_B [K]';
    title(ax, names(h)); xticklabels(ax, []); yticklabels(ax, []);
end
% caption (report): corrected T_B of the tie-point pixels (water and ice clusters, tp_masks.m) on 2 Feb 1973,
% cell mean on the 30 km polar grid; grey: land. Same day as Axel's map AX1.
report_style(fig, 'width', 'half', 'aspect', 1.85);
exportgraphics(fig, fullfile('output', 'D2_tiepoint_tb_map.png'), 'Resolution', 150);
close(fig);
fprintf('saved output/D1_sic_day_map.png, output/D2_tiepoint_tb_map.png\n');

%% helpers
function z = fillholes(z, land)
% display only: an empty ocean cell with at least 5 of its 8 neighbours filled gets the neighbours' mean
v = ~isnan(z); z0 = z; z0(~v) = 0; k = ones(3); k(2, 2) = 0;
nn = conv2(double(v), k, 'same'); sm = conv2(z0, k, 'same');
f = ~v & ~land & nn >= 5; z(f) = sm(f) ./ nn(f);
end

function mapit(ax, gk, z, land, n, Re)
im = imagesc(ax, gk, gk, z); set(im, 'AlphaData', ~isnan(z));
image(ax, gk, gk, repmat(0.62, [n n 3]), 'AlphaData', double(land));
set(ax, 'YDir', 'normal'); axis(ax, 'equal'); xlim(ax, [-4.7 4.7]); ylim(ax, [-4.7 4.7]);
for lat = 50:10:80
    r = 2 * Re * tand((90 - lat) / 2) / 1000; t = linspace(0, 2*pi, 361);
    plot(ax, r * cos(t), r * sin(t), ':', 'Color', [.3 .3 .3], 'LineWidth', 0.8);
end
box(ax, 'on');
end

function [r, q, ok] = cellidx(h, lat, lon, Re, L, dx, n)
% grid cell of c2_feb1973_books.m (row 1 = bottom; North 0 deg lon down, South 0 deg lon up)
if h == 1, rad = 2*Re*tand((90 - lat)/2); r = floor((-rad.*cosd(lon) + L)/dx) + 1;
else,      rad = 2*Re*tand((90 + lat)/2); r = floor(( rad.*cosd(lon) + L)/dx) + 1; end
q = floor((rad.*sind(lon) + L)/dx) + 1;
ok = r >= 1 & r <= n & q >= 1 & q <= n;
end

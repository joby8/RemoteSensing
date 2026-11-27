% B7b: Which input has the 2nd and 3rd largest share of the correction? (meeting 2026-11-27)
%  B7 shows the input with the largest mean share per cell. Here the same ranking, but the 2nd and 3rd place.
%  Reads output/B7_grid.mat from b7_correction_map.m (run that first; no reprocessing here).
%  Per cell: mean share of each input = day-weighted mean of d<X> / (Tpi_c - Tpw_c) [% SIC] (V, W, Ts, Ti),
%  ranked by |mean share|. Cells with < 20 pixels blank, land (ERA5 lsm > 0.5) grey, as in B7.
% Run from the project root:  matlab -batch "run('src/matlab/b7b_rank_inputs.m')"
% Outputs: output/B7b_rank_inputs.png, output/B7b_rank_counts.csv
cd(fileparts(fileparts(fileparts(mfilename('fullpath')))));
addpath(fullfile('src','matlab'));
S = load(fullfile('output','B7_grid.mat'), 'A', 'edges');
A = S.A; edges = S.edges;
inp = {'V','W','Ts','Ti'}; lab = {'V','W','T_s','T_i'};
cen = (edges(1:end-1) + edges(2:end)) / 2 / 1000;     % 1000 km
catc = [0.12 0.47 0.71; 0.85 0.37 0.01; 0.46 0.44 0.70; 0.75 0.10 0.30];   % same colours as B7
names = ["Arctic","Antarctic"];
rk = ["1st","2nd","3rd"];

fig = figure('Visible','off','Color','w','Position',[50 50 2000 1900]);
tl = tiledlayout(fig, 2, 2, 'TileSpacing','compact','Padding','compact');
C = table();
for h = 1:2
    n = A(h).n; nd = A(h).nd; few = n < 20 | nd == 0;
    P = zeros([size(n) 4]);
    for k = 1:4, P(:, :, k) = A(h).(['d' inp{k}]) ./ nd; end
    [~, ord] = sort(abs(P), 3, 'descend');              % ord(:,:,r) = input on rank r
    land = A(h).land ./ A(h).nl > 0.5;
    % cell counts per rank (for the text)
    for r = 1:3
        R = ord(:, :, r); R = R(~few);
        cnt = accumarray(R(:), 1, [4 1])';
        C = [C; table(names(h), rk(r), numel(R), cnt(1), cnt(2), cnt(3), cnt(4), ...
            round(100*cnt(1)/numel(R),1), round(100*cnt(2)/numel(R),1), round(100*cnt(3)/numel(R),1), round(100*cnt(4)/numel(R),1), ...
            'VariableNames', {'hemi','rank','cells','n_V','n_W','n_Ts','n_Ti','pct_V','pct_W','pct_Ts','pct_Ti'})]; %#ok<AGROW>
    end
    for r = 2:3
        Z = double(ord(:, :, r)); Z(few) = NaN;
        ax = nexttile(tl); hold(ax, 'on');
        im = imagesc(ax, cen, cen, Z); set(im, 'AlphaData', ~isnan(Z));
        image(ax, cen, cen, repmat(0.62, [size(land) 3]), 'AlphaData', double(land));   % land grey
        set(ax, 'YDir', 'normal'); axis(ax, 'equal'); xlim(ax, [-4.5 4.5]); ylim(ax, [-4.5 4.5]);
        rings(ax);
        colormap(ax, catc); clim(ax, [0.5 4.5]);
        cb = colorbar(ax, 'Ticks', 1:4, 'TickLabels', lab); cb.Label.String = sprintf('%s largest input', rk(r));
        title(ax, sprintf('%s, %s largest', names(h), rk(r)));
        xlabel(ax, 'x [1000 km]'); ylabel(ax, 'y [1000 km]'); box(ax, 'on');
    end
end
writetable(C, fullfile('output','B7b_rank_counts.csv'));
disp(C);
% caption (report): ranking of the ERA5 inputs by their mean share of the RTM correction per cell, 1-27 Feb 1973,
% all ocean pixels |lat| >= 50 deg (A6b, iteration 2): input with the 2nd (left) and 3rd (right) largest |mean share|;
% the largest is in Fig. B7_correction_map. Arctic top, Antarctic bottom; polar grid 50 km, cells with < 20 pixels
% blank, land (ERA5) grey, circles every 10 deg latitude.
report_style(fig, 'width', 'full', 'aspect', 0.95);
exportgraphics(fig, fullfile('output','B7b_rank_inputs.png'), 'Resolution', 150);
fprintf('saved output/B7b_rank_inputs.png, output/B7b_rank_counts.csv\n');

function rings(ax)
t = linspace(0, 2*pi, 361);
for la = [50 60 70 80]
    r = (90 - la) * 0.1112;
    plot(ax, r*cos(t), r*sin(t), ':', 'Color', [0.4 0.4 0.4], 'LineWidth', 0.6);
end
end

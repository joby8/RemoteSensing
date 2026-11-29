% AXEL_FIGURES: bring Axel's report figures (branch origin/Axel, folder plots/*.fig) in line with the plot rules
%  (report_notes/plot_rules.md). Only the styling changes; the data are taken unchanged from his .fig files
%  (his own pipeline, Matlab/ on branch Axel).
%  - maps: Arctic top, Antarctic bottom, land grey (ERA5 land mask of C2, output/C2_results.mat,
%    same as C2/B8), SIC in % with jet,
%    T_B with parula, 50-90 deg (as his maps), no main title
%  - line plots: SIC in %, plain legend names, no title (goes into the caption)
% Run from the project root:  matlab -batch "addpath('src/matlab'); run('src/matlab/axel_figures.m')"
% Needs: output/C2_results.mat (c2_feb1973_books.m), git (the .fig files are read with "git show origin/Axel:plots/<name>.fig").
% Outputs: output/AX1_tiepoint_tb_map.png, AX2_sic_uncorrected_map.png, AX3_sic_corrected_map.png,
%          AX4_sic_std_month.png, AX5_tb_std_month.png
cd(fileparts(fileparts(fileparts(mfilename('fullpath')))));
addpath(fullfile('src','matlab'));
td = fullfile(tempdir, 'axel_figs'); if ~exist(td, 'dir'), mkdir(td); end
getfig = @(n) gitfig(n, td);
grey = [0.62 0.62 0.62];
C2 = load(fullfile('output', 'C2_results.mat'), 'landO', 'g', 'Re');   % 30 km polar grid, row 1 = bottom
gk = C2.g / C2.Re;                                  % Axel's maps: stereographic on the unit sphere, same orientation
[GX, GY] = meshgrid(gk, gk); in50 = hypot(GX, GY) <= 2 * tand(20);

%% maps
% SIC colour range: full data range (SIC not clipped), one range per hemisphere, the same for AX2 (uncorrected)
% and AX3 (corrected) (Jo 2026-11-29)
slim = [inf -inf; inf -inf];
for nm = ["UncorrectedSIC_020273", "CorrectedSIC_020273"]
    src = openfig(getfig(char(nm)), 'invisible'); ax0 = findall(src, 'Type', 'axes');
    for a0 = ax0(:)'
        h = 1 + contains(strjoin(cellstr(a0.Title.String)), 'Antarctic');
        c = 100 * findobj(a0, 'Type', 'surface').CData;
        slim(h, :) = [min(slim(h, 1), min(c(:))) max(slim(h, 2), max(c(:)))];
    end
    close(src);
end
fprintf('AX2/AX3 SIC range Arctic %.1f to %.1f %%, Antarctic %.1f to %.1f %%\n', slim');
slim = [floor(slim(:, 1)/10) ceil(slim(:, 2)/10)] * 10;
M = {'Tiepoint_Cluster_020273',  'AX1_tiepoint_tb_map',       'tb';
     'UncorrectedSIC_020273',    'AX2_sic_uncorrected_map',   'sic';
     'CorrectedSIC_020273',      'AX3_sic_corrected_map',     'sic'};
for k = 1:size(M, 1)
    src = openfig(getfig(M{k, 1}), 'invisible');
    ax0 = findall(src, 'Type', 'axes');
    fig = figure('Visible', 'off', 'Color', 'w', 'Position', [50 50 620 1150]);    % half text width (rule 11)
    pos = {[0.04 0.605 0.92 0.355], [0.04 0.105 0.92 0.375]};          % Arctic top, Antarctic bottom
    cpos = {[0.12 0.565 0.76 0.018], [0.12 0.075 0.76 0.018]};     % one colour bar under each map
    AX = gobjects(2, 1); CB = gobjects(2, 1);
    isS = arrayfun(@(a) contains(strjoin(cellstr(a.Title.String)), 'Antarctic'), ax0);
    for h = 1:2
        a0 = ax0(isS == (h == 2));
        ax = copyobj(a0, fig); ax.Units = 'normalized'; ax.Position = pos{h};
        s = findobj(ax, 'Type', 'surface');
        if M{k, 3} == "sic"
            s.CData = 100 * s.CData;                                   % rule 2: SIC in %
            colormap(ax, jet(256)); clim(ax, slim(h, :));              % rule 3, full data range of the hemisphere
        else
            colormap(ax, parula(256)); clim(ax, [80 280]);             % rule 4
        end
        % rule 1: land grey, above the data (data on land are NaN anyway), below the coastline
        hold(ax, 'on');
        image(ax, gk, gk, repmat(reshape(grey, 1, 1, 3), [numel(gk) numel(gk) 1]), ...
            'AlphaData', double(C2.landO(:, :, h) & in50));
        uistack(findobj(ax, 'Type', 'line'), 'top');               % coastline and grid above the land
        ax.YDir = 'normal';
        hn = ["Arctic", "Antarctic"]; title(ax, hn(h));
        cb = colorbar(ax, 'southoutside');
        if M{k, 3} == "sic", cb.Label.String = 'SIC [%]'; else, cb.Label.String = 'T_B [K]'; end
        AX(h) = ax; CB(h) = cb;
    end
    close(src);
    % caption (report): AX1 T_B of the tie-point pixels (water and ice clusters), 2 Feb 1973;
    %                   AX2/AX3 SIC uncorrected / RTM-corrected, 2 Feb 1973, 0.25 deg grid, SIC not clipped (colour
%                   range = full data range, one per hemisphere, same in AX2 and AX3). Land grey.
    report_style(fig);
    for h = 1:2, AX(h).Position = pos{h}; CB(h).Position = cpos{h}; end
    exportgraphics(fig, fullfile('output', [M{k, 2} '.png']), 'Resolution', 150);
    close(fig);
    fprintf('saved output/%s.png\n', M{k, 2});
end

%% line plots (data taken from the line objects)
% AX4: std of SIC per day, Arctic / Antarctic, corrected (solid) / uncorrected (dashed)
src = openfig(getfig('SIC_Uncorrected_Corrected_Month'), 'invisible');
L = findall(src, 'Type', 'line'); nm = string({L.DisplayName});
fig = figure('Visible', 'off', 'Color', 'w', 'Position', [50 50 1250 700]);
ax = axes(fig); hold(ax, 'on'); grid(ax, 'on'); box(ax, 'on');
cA = [0 .45 .74]; cS = [.85 .33 .10];
spec = {"Arctic Corrected", cA, '-', 'Arctic, corrected'; "Antarctic Corrected", cS, '-', 'Antarctic, corrected';
        "Arctic Uncorrected", cA, '--', 'Arctic, uncorrected'; "Antarctic Uncorrected", cS, '--', 'Antarctic, uncorrected'};
for i = 1:size(spec, 1)
    l = L(nm == spec{i, 1});
    plot(ax, l.XData, 100 * l.YData, spec{i, 3}, 'Color', spec{i, 2}, 'LineWidth', 2.5, 'DisplayName', spec{i, 4});
end
close(src);
xlim(ax, [1 27]); xlabel(ax, 'day of February 1973'); ylabel(ax, 'std of SIC [%]');
legend(ax, 'Location', 'northeast', 'NumColumns', 2);
yl = ylim(ax); ylim(ax, [yl(1) yl(2) + 0.25 * diff(yl)]);
% caption (report): daily std of the SIC, 1-27 Feb 1973, corrected (solid) and uncorrected (dashed).
report_style(fig, 'labels', false);
exportgraphics(fig, fullfile('output', 'AX4_sic_std_month.png'), 'Resolution', 150);
close(fig); fprintf('saved output/AX4_sic_std_month.png\n');

% AX5: std of the tie-point T_B per day, 4 clusters, corrected (solid) / uncorrected (dashed)
src = openfig(getfig('Tb_over_Tiepoints_Uncorrected_Corrected_Month'), 'invisible');
L = findall(src, 'Type', 'line');
fig = figure('Visible', 'off', 'Color', 'w', 'Position', [50 50 1250 700]);
ax = axes(fig); hold(ax, 'on'); grid(ax, 'on'); box(ax, 'on');
cls = {"Arctic Sea Ice", [0 .45 .74], 'Arctic, ice'; "Arctic Ocean", [.30 .75 .93], 'Arctic, water';
       "Antarctic Sea Ice", [.85 .33 .10], 'Antarctic, ice'; "Antarctic Ocean", [.93 .69 .13], 'Antarctic, water'};
for i = 1:size(cls, 1)
    li = L(string({L.DisplayName}) == cls{i, 1});
    for l = li(:)'
        if strcmp(l.LineStyle, '-')
            plot(ax, l.XData, l.YData, '-', 'Color', cls{i, 2}, 'LineWidth', 2.5, 'DisplayName', cls{i, 3});
        else
            plot(ax, l.XData, l.YData, '--', 'Color', cls{i, 2}, 'LineWidth', 2.5, 'HandleVisibility', 'off');
        end
    end
end
close(src);
plot(ax, nan, nan, 'k-', 'LineWidth', 2.5, 'DisplayName', 'corrected');
plot(ax, nan, nan, 'k--', 'LineWidth', 2.5, 'DisplayName', 'uncorrected');
xlim(ax, [1 27]); xlabel(ax, 'day of February 1973'); ylabel(ax, 'std of T_B [K]');
legend(ax, 'Location', 'northeast', 'NumColumns', 3);
yl = ylim(ax); ylim(ax, [0 yl(2) + 0.35 * diff(yl)]);
% caption (report): daily std of the tie-point T_B (water and ice clusters), 1-27 Feb 1973,
% RTM-corrected (solid) and uncorrected (dashed).
report_style(fig, 'labels', false);
exportgraphics(fig, fullfile('output', 'AX5_tb_std_month.png'), 'Resolution', 150);
close(fig); fprintf('saved output/AX5_tb_std_month.png\n');

% -------------------------------------------------------------------------------------------------
function f = gitfig(name, td)
f = fullfile(td, [name '.fig']);
if ~exist(f, 'file')
    st = system(sprintf('git show "origin/Axel:plots/%s.fig" > "%s"', name, f));
    if st ~= 0, error('could not read plots/%s.fig from origin/Axel (git fetch?)', name); end
end
end

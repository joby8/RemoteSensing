% T1: Theory Fig. 2.1 - ESMR scan geometry: incidence angle and footprint size against scan position.
%  Incidence angle theta: provided/spos2ia.txt (78 values, negative = left side of the swath).
%  Footprint: computed from simple geometry, not from data:
%    scan (look) angle at the satellite  alpha = asin( R/(R+h) * sin(theta) )       (spherical Earth)
%    slant range                          rho  = (R+h) cos(alpha) - sqrt(R^2 - (R+h)^2 sin^2(alpha))
%    along-track size                     rho * beta
%    cross-track size                     rho * beta / cos(alpha) / cos(theta)
%       1/cos(alpha): phased-array beam broadening when steered (N5 User's Guide p. 74:
%                     1.4 deg at nadir -> 2.2 deg at 50 deg, UG p. 59)
%       1/cos(theta): the beam hits the ground obliquely (projection)
%    distance of the footprint centre from the sub-satellite track  R * (theta - alpha)
%  h = 1112 km (Kolbe et al. 2024 p. 1248), R = 6371 km. beta is set so that the nadir footprint is 25 km
%  (UG p. 59; equals a 1.29 deg beam, the UG half-power beamwidth is 1.4 deg). With this beta the geometry gives
%  45 x 160 km at the swath edge, the value in UG p. 59 and Kolbe p. 1248 (check printed below).
% Run from the project root:  matlab -batch "run('src/matlab/t1_scan_geometry.m')"
% Output: output/T1_scan_geometry.png (copy to PlotsReport/main)
cd(fileparts(fileparts(fileparts(mfilename('fullpath')))));
addpath(fullfile('src','matlab'));

txt   = fileread(fullfile('provided','spos2ia.txt'));
theta = str2double(regexp(txt, '-?\d+\.\d+', 'match'));      % [deg], 78 values
assert(numel(theta) == 78);
pos   = 1:78;

R = 6371; h = 1112;
th    = deg2rad(abs(theta));
alpha = asin(R / (R + h) * sin(th));
rho   = (R + h) * cos(alpha) - sqrt(R^2 - (R + h)^2 * sin(alpha).^2);
beta  = 25 / h;                                              % nadir footprint 25 km
along = rho * beta;
cross = rho * beta ./ cos(alpha) ./ cos(th);
dist  = sign(theta) .* R .* (th - alpha);                    % [km] from the track, signed
fprintf('edge: alpha = %.1f deg, along = %.0f km, cross = %.0f km, swath = %.0f km, beam = %.2f deg\n', ...
    rad2deg(alpha(end)), along(end), cross(end), dist(end) - dist(1), rad2deg(beta));
fprintf('nadir-near: along = %.1f km, cross = %.1f km; area ratio edge/nadir = %.1f\n', ...
    along(39), cross(39), along(end)*cross(end) / (along(39)*cross(39)));
T = table(pos', theta', rad2deg(alpha)' .* sign(theta)', dist', along', cross', ...
    'VariableNames', {'pos','theta_deg','alpha_deg','dist_km','along_km','cross_km'});
writetable(T, fullfile('output','T1_scan_geometry.csv'));

c1 = [0 0.4470 0.7410]; c2 = [0.8500 0.3250 0.0980];
fig = figure('Visible','off','Color','w');
tl = tiledlayout(fig, 3, 2, 'TileSpacing','compact', 'Padding','compact');

% (a) angles
ax = nexttile(tl, [2 1]); hold(ax,'on'); box(ax,'on'); grid(ax,'on');
plot(ax, pos, theta, '-', 'Color', c1, 'LineWidth', 2.5);
plot(ax, pos, rad2deg(alpha) .* sign(theta), '--', 'Color', c2, 'LineWidth', 2.5);
xlim(ax, [1 78]); ylim(ax, [-70 70]); xticks(ax, [1 20 39 59 78]); yticks(ax, -60:30:60);
xlabel(ax, 'Scan position'); ylabel(ax, 'Angle (°)');
legend(ax, {'incidence \theta', 'scan angle \alpha'}, 'Location', 'northwest', 'Box', 'off');
title(ax, 'Angles');

% (b) footprint size
ax = nexttile(tl, [2 1]); hold(ax,'on'); box(ax,'on'); grid(ax,'on');
plot(ax, pos, cross, '-', 'Color', c1, 'LineWidth', 2.5);
plot(ax, pos, along, '--', 'Color', c2, 'LineWidth', 2.5);
plot(ax, [1 78], [160 160], 'o', 'Color', c1, 'MarkerSize', 10, 'LineWidth', 2);
plot(ax, [1 78], [45 45], 's', 'Color', c2, 'MarkerSize', 10, 'LineWidth', 2);
plot(ax, 39.5, 25, 'kd', 'MarkerSize', 10, 'LineWidth', 2);
xlim(ax, [1 78]); ylim(ax, [0 180]); xticks(ax, [1 20 39 59 78]);
xlabel(ax, 'Scan position'); ylabel(ax, 'Footprint size (km)');
legend(ax, {'cross-track', 'along-track'}, 'Location', 'north', 'Box', 'off');
title(ax, 'Footprint');

% (c) footprints to scale across the swath
ax = nexttile(tl, [1 2]); hold(ax,'on'); box(ax,'on');
show = [40 44 49 54 59 64 69 74 78];             % right half (the swath is symmetric)
t = linspace(0, 2*pi, 100);
for k = show
    fill(ax, dist(k) + cross(k)/2 * cos(t), along(k)/2 * sin(t), c1, ...
        'FaceAlpha', 0.25, 'EdgeColor', c1, 'LineWidth', 1.5);
end
plot(ax, [0 0], [-100 100], 'k:', 'LineWidth', 1.5);
for k = show
    text(ax, dist(k), 50, sprintf('%.0f°', abs(theta(k))), 'HorizontalAlignment', 'center', 'VerticalAlignment', 'bottom');
end
axis(ax, 'equal'); xlim(ax, [-40 1660]); ylim(ax, [-60 100]); yticks(ax, [-50 0 50]);
xlabel(ax, 'Distance from the sub-satellite track (km)'); ylabel(ax, 'km');
title(ax, 'Footprints to scale');

% caption (report): Scan geometry of Nimbus 5 ESMR. (a) Incidence angle θ at the ground (provided spos2ia, Earth
% curvature included) and scan angle α at the satellite for the 78 scan positions; negative = left side of the swath.
% (b) Footprint size from the beam width (25 km at nadir, broadened by 1/cos α in the scan direction, UG p. 74) and
% the slant range; markers: published values 25 km at nadir and 160 × 45 km at the edge (Sabatini 1972 p. 59; Kolbe
% et al. 2024 p. 1248). (c) Every 5th footprint of the right half of the swath (left half = mirror image; whole
% swath about 3100 km), drawn to scale; dotted line: sub-satellite track; numbers: incidence angle. No beam looks exactly at nadir (closest ±0.76°).
report_style(fig, 'width', 'full', 'aspect', 0.7);
exportgraphics(fig, fullfile('output','T1_scan_geometry.png'), 'Resolution', 140);
fprintf('saved output/T1_scan_geometry.png\n');

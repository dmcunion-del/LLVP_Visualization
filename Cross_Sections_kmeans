clear; close all
%Glad-M35, LOWE, REVEAL, Savani, SGLOBE, SeisGlobe, CSEM2, SPani, SAW642ANb
%Gypsum, TX19, SEMUCB-WM1, ME16, SPIral
load ClusterVotes.mat
plot_vote = plot_vote_cluster;
lon_orig = linspace(0, 360, 361);
lon_shifted = wrapTo180(lon_orig);
[lon_sorted, sortIdx] = sort(lon_shifted);
%%
% Reorder plot_vote along the longitude dimension (2nd dimension)
plot_vote = plot_vote(:, sortIdx, :);
lat = linspace(-90, 90, 181);
lon = linspace(-180, 180, 361);
dep = linspace(0, -2850, 57);
plot_vote(:,:,1:21) =0;
prompt = {'Start Lat', 'Start Lon:', 'End Lat', 'End Lon','Resolution?'};
dlgtitle = 'Cross Section Path';
dims = [1 35];
definput = {'-26', '2','19', '65' , '1000'};
addpath("m_map1.4m/")
% Open the GUI window and wait for user input
answer = inputdlg(prompt, dlgtitle, dims, definput);

% Check if the user clicked OK (not Cancel) and assign variables
if ~isempty(answer)
    lat1 = str2double(answer{1});
    lon1 = str2double(answer{2});
    lat2 = str2double(answer{3});
    lon2 = str2double(answer{4});
    nPts = str2double(answer{5});
end
clear answer
%calculate great circle path between points

[latPath, lonPath] = track2('gc', lat1, lon1, lat2, lon2, [], 'degrees', nPts);
lonPath = wrapTo180(lonPath);

% Flip depth and data so coordinates are strictly ascending (-2850 to 0)
depAsc = flip(dep);
dataAsc = flip(plot_vote, 3);

% Interpolate directly without permuting or allocating 3D coordinate grids
F = griddedInterpolant({lat, lon, depAsc}, dataAsc, 'nearest', 'none');
[qLat, qDep] = ndgrid(latPath, depAsc);
qLon = repmat(lonPath(:), 1, numel(depAsc));

% Cross-section matrix: [57 depths x nPts along path]
crossSec = F(qLat, qLon, qDep)';

% Distance along great circle (km)
distKm = deg2km(distance('gc', lat1, lon1, latPath, lonPath));
% Stack both colormaps into a single 21-row matrix
votecolors = [
  0.4500, 0.1800, 0.7200;
    0.2625, 0.1350, 0.9000;
    0.2296, 0.3083, 0.8200;
    0.1380, 0.4638, 0.9200;
    0.2000, 0.6000, 0.8000;
    0.1350, 0.7980, 0.9000;
    0.2184, 0.7800, 0.7332;
    0.1760, 0.8800, 0.6453;
    1.0000, 1.0000, 1.0000;
    1.0000, 1.0000, 1.0000;
    1.0000, 1.0000, 1.0000;
    1.0000, 1.0000, 1.0000;
    1.0000, 1.0000, 1.0000;
    1.0000, 1.0000, 1.0000;
    1.0000, 1.0000, 1.0000;
    1.0000, 1.0000, 1.0000;
    1.0000, 1.0000, 1.0000;
    1.0000, 1.0000, 1.0000;
    1.0000, 1.0000, 1.0000;
    1.0000, 1.0000, 1.0000;
    1.0000, 1.0000, 1.0000;
    0.9200, 0.8219, 0.1840;
    0.9400, 0.7194, 0.1128;
    0.8200, 0.5740, 0.2050;
    0.9200, 0.4882, 0.1104;
    0.8000, 0.3840, 0.1760;
    0.9000, 0.2664, 0.1080;
    0.7600, 0.2375, 0.1900;
    0.635294,0.078431, 0.184314
];
% Plot vertical cross section


pad = 15; % Degrees of padding around the path

% Check if the great-circle path crosses the +/- 180 antimeridian
crossesDateline = any(abs(diff(lonPath)) > 180);

if crossesDateline
    % Shift path and endpoints to [0, 360] so the path is continuous
    lonPathPlot = wrapTo360(lonPath);
    lon1Plot = wrapTo360(lon1);
    lon2Plot = wrapTo360(lon2);
    
    % Re-sort the map slice to [0, 360] (assuming unique -180:179 grid)
    lonMap = wrapTo360(lon);
    [lonMapSorted, mapIdx] = sort(lonMap);
    % Append 360 to close the seam at the prime meridian
    lonMapGrid = [lonMapSorted, 360];
    dataMapSlice = plot_vote(:, [mapIdx, mapIdx(1)], 57);
else
    % Standard [-180, 180] coordinates
    lonPathPlot = lonPath;
    lon1Plot = lon1;
    lon2Plot = lon2;
    lonMapGrid = lon;
    dataMapSlice = plot_vote(:, :, 57);
end

[lons2, lats2] = meshgrid(lonMapGrid, lat);

% Calculate clean bounding box around the continuous path
lonMin = min(lonPathPlot) - pad;
lonMax = max(lonPathPlot) + pad;
latMin = max(-85, min(latPath) - pad);
latMax = min(85,  max(latPath) + pad);

%% Plot Map
figure; hold on;
m_proj('lambert', 'long', [lonMin lonMax], 'lat', [latMin latMax]);
m_pcolor(lons2, lats2, dataMapSlice);
shading flat;

% m_coast automatically handles [0, 360] when m_proj uses [0, 360] limits
m_coast('color', 'k', 'linewidth', 1);
m_grid('fancy');
colormap(flipud(votecolors));
clim([-14 14]);

% Plot the continuous great-circle path and endpoints
m_line(lonPathPlot, latPath, 'color', 'k', 'linewidth', 2);
m_line(lon1Plot, lat1, 'marker', 'o', 'markersize', 14, 'color', 'k', 'markerfacecolor', 'g');
m_line(lon2Plot, lat2, 'marker', 'o', 'markersize', 8, 'color', 'k', 'markerfacecolor', 'g');

title('2890km Depth Reveal, Spiral, gypsum, SGlobe, SEMUCB, GLAD-35, LOWE, TX2019, Savani, ME16');
cb = colorbar;
cb.Ticks = [-14, -11, -7, 0, 7, 11, 14];
xlabel(cb, 'Votes for 0.5% fast subtracted from 1% slow');

R_earth = 6371; % Earth radius in km

%Angular distance along great circle (in radians), centered symmetrically at top
arcDeg = distance('gc', lat1, lon1, latPath, lonPath); % 0 to total arc length (deg)
arcCentered = deg2rad(arcDeg - max(arcDeg)/2);         % Center wedge at 12 o'clock (0 rad)

% Radial coordinates from Earth's center (km)
% Note: use whichever depth vector matches the rows of crossSec (e.g., depAsc: -2850 to 0)
r = R_earth + depAsc(:); % 57 x 1 vector (3521 km at CMB to 6371 km at surface)

% Build 2D polar-to-Cartesian grid [57 depths x nPts along path]
[THETA, R] = meshgrid(arcCentered, r);
X = R .* sin(THETA);
Y = R .* cos(THETA);

% Plot curved spherical cross section
figure; hold on;
pcolor(X, Y, crossSec);
shading flat;
axis equal off;
colormap(flipud(votecolors));
clim([-14 14]);

% Add surface arc, CMB arc, and radial boundary lines
thetaFine = linspace(min(arcCentered), max(arcCentered), 200);
plot(R_earth * sin(thetaFine), R_earth * cos(thetaFine), 'k', 'LineWidth', 1.5);             % Surface (0 km)
plot((R_earth - 2850) * sin(thetaFine), (R_earth - 2850) * cos(thetaFine), 'k', 'LineWidth', 1.5); % CMB (-2850 km)
plot([X(1,1) X(end,1)], [Y(1,1) Y(end,1)], 'k', 'LineWidth', 1.2);                         % Left edge
plot([X(1,end) X(end,end)], [Y(1,end) Y(end,end)], 'k', 'LineWidth', 1.2);                 % Right edge

% Add depth reference arcs (e.g., 410 km and 660 km mantle transition zone)
for d = [410, 660, 2700]
    plot((R_earth - d) * sin(thetaFine), (R_earth - d) * cos(thetaFine), 'k--', 'LineWidth', 0.8);
end

%  Annotate start/end coordinates and colorbar
text(X(end,1), Y(end,1) + 150, sprintf('(%.1f°, %.1f°)', lat1, lon1), ...
    'HorizontalAlignment', 'center', 'FontWeight', 'bold');
text(X(end,end), Y(end,end) + 150, sprintf('(%.1f°, %.1f°)', lat2, lon2), ...
    'HorizontalAlignment', 'center', 'FontWeight', 'bold');

cb = colorbar('southoutside');
cb.Ticks = [-14, -11, -7, 0, 7, 11, 14];
xlabel(cb, 'Votes for 0.5% fast subtracted from 1% slow');
title(sprintf('Mantle Cross Section: (%.1f°, %.1f°) to (%.1f°, %.1f°)', lat1, lon1, lat2, lon2));

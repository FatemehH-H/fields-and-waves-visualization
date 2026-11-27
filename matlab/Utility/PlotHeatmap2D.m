function fig = PlotHeatmap2D(X, Y, F, titleStr, xlab, ylab)
% PlotHeatmap2D  Top-down heat-map of a scalar field F(X,Y).

if nargin < 6 || isempty(ylab), ylab = 'y'; end
if nargin < 5 || isempty(xlab), xlab = 'x'; end

fig = figure('Color', 'w', 'Name', titleStr, 'NumberTitle', 'off');
pcolor(X, Y, F);
shading interp
axis equal tight
xlabel(xlab); ylabel(ylab);
title(titleStr, 'FontWeight', 'bold');
ColormapTheme(gca);
end

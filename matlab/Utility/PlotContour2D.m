function fig = PlotContour2D(X, Y, F, titleStr, xlab, ylab, nLevels)
% PlotContour2D  Filled contour plot of a scalar field F(X,Y).

if nargin < 7 || isempty(nLevels), nLevels = 20; end
if nargin < 6 || isempty(ylab), ylab = 'y'; end
if nargin < 5 || isempty(xlab), xlab = 'x'; end

fig = figure('Color', 'w', 'Name', titleStr, 'NumberTitle', 'off');
contourf(X, Y, F, nLevels, 'LineColor', [0.25 0.25 0.25], 'LineWidth', 0.25);
axis equal tight
xlabel(xlab); ylabel(ylab);
title(titleStr, 'FontWeight', 'bold');
ColormapTheme(gca);
end

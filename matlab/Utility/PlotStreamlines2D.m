function fig = PlotStreamlines2D(X, Y, Fx, Fy, titleStr, xlab, ylab, bgMag)
% PlotStreamlines2D  

if nargin < 8, bgMag = []; end
if nargin < 7 || isempty(ylab), ylab = 'y'; end
if nargin < 6 || isempty(xlab), xlab = 'x'; end

fig = figure('Color', 'w', 'Name', titleStr, 'NumberTitle', 'off');
if ~isempty(bgMag)
    pcolor(X, Y, bgMag); shading interp
    hold on
    alpha(0.55)
end

nx = size(X, 2); ny = size(X, 1);
sx = X(1:max(1,round(ny/16)):end, 1:max(1,round(nx/16)):end);
sy = Y(1:max(1,round(ny/16)):end, 1:max(1,round(nx/16)):end);

h = streamslice(X, Y, real(Fx), real(Fy));
set(h, 'Color', 'k', 'LineWidth', 1.1);
axis equal tight
xlabel(xlab); ylabel(ylab);
title(titleStr, 'FontWeight', 'bold');
ColormapTheme(gca);
hold off
end

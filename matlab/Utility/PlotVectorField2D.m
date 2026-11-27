function fig = PlotVectorField2D(X, Y, Fx, Fy, titleStr, xlab, ylab, bgMag)
% PlotVectorField2D 
%   X, Y   : 2-D meshgrid coordinates
%   Fx, Fy : 2-D matrices, transverse vector components (real part used)
%   bgMag  : 2-D matrix to show as background color (e.g. |E|)

if nargin < 8, bgMag = []; end
if nargin < 7 || isempty(ylab), ylab = 'y'; end
if nargin < 6 || isempty(xlab), xlab = 'x'; end

fig = figure('Color', 'w', 'Name', titleStr, 'NumberTitle', 'off');
if ~isempty(bgMag)
    pcolor(X, Y, bgMag); shading interp
    hold on
    alpha(0.55)
end
quiver(X, Y, real(Fx), real(Fy), 1.4, 'k', 'LineWidth', 1.0);
axis equal tight
xlabel(xlab); ylabel(ylab);
title(titleStr, 'FontWeight', 'bold');
ColormapTheme(gca);
hold off
end

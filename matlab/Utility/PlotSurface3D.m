function fig = PlotSurface3D(X, Y, F, titleStr, xlab, ylab, zlab)
% PlotSurface3D  
%   X, Y : 2-D meshgrid coordinate matrices
%   F    : 2-D matrix, real scalar field 

if nargin < 7 || isempty(zlab), zlab = 'Field amplitude'; end
if nargin < 6 || isempty(ylab), ylab = 'y'; end
if nargin < 5 || isempty(xlab), xlab = 'x'; end

fig = figure('Color', 'w', 'Name', titleStr, 'NumberTitle', 'off');
surf(X, Y, F, 'EdgeColor', 'none');
shading interp
lighting gouraud
camlight('headlight')
xlabel(xlab); ylabel(ylab); zlabel(zlab);
title(titleStr, 'FontWeight', 'bold');
view(-35, 35);
ColormapTheme(gca);
end

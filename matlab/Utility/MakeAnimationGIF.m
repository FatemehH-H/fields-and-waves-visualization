function MakeAnimationGIF(X, Z, frameFcn, nFrames, titleStr, xlab, zlab, geomType, geomParams, gifName)
% MakeAnimationGIF 
%
%   X, Z      : 2-D meshgrid (transverse coordinate, propagation coordinate)
%   frameFcn  : function handle, frameFcn(k) returns the 2-D real field
%               matrix F(X,Z) to display for animation frame k
%   nFrames   : number of animation frames (one period of oscillation)
%   titleStr  : figure / plot title
%   xlab,zlab : axis labels
%   geomType  : passed to DrawGeometryOutline ('plate','rect','circle','fiber')
%               pass [] / '' to skip drawing an outline
%   geomParams: struct of geometric params for DrawGeometryOutline
%   gifName   : output filename, e.g. 'PP_TE10.gif' (saved in current folder)

if nargin < 10 || isempty(gifName), gifName = 'animation.gif'; end

fig = figure('Color', 'w', 'Name', titleStr, 'NumberTitle', 'off');

F0 = frameFcn(1);
climVal = max(abs(F0(:))) + eps;

for k = 1:nFrames
    F = frameFcn(k);
    pcolor(Z, X, F);
    shading interp
    clim([-climVal, climVal]);
    axis tight
    xlabel(zlab); ylabel(xlab);
    title(sprintf('%s  (frame %d/%d)', titleStr, k, nFrames), 'FontWeight', 'bold');
    ColormapTheme(gca);

    if ~isempty(geomType)
        DrawGeometryOutline(geomType, geomParams);
    end

    drawnow
    frame = getframe(fig);
    im = frame2im(frame);
    [imind, cm] = rgb2ind(im, 256);
    if k == 1
        imwrite(imind, cm, gifName, 'gif', 'Loopcount', inf, 'DelayTime', 0.06);
    else
        imwrite(imind, cm, gifName, 'gif', 'WriteMode', 'append', 'DelayTime', 0.06);
    end
end
fprintf('Animation saved to: %s\n', fullfile(pwd, gifName));
end

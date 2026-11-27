function ColormapTheme(ax)
% ColormapTheme 
%   ColormapTheme()      -> applies theme to gca
%   ColormapTheme(ax)     -> applies theme to the given axes handle

if nargin < 1 || isempty(ax)
    ax = gca;
end

colormap(ax, 'turbo');
set(ax, 'FontName', 'Times New Roman', 'FontSize', 11, 'LineWidth', 1.0);
set(ax, 'Box', 'on');
grid(ax, 'on');
ax.GridAlpha = 0.25;
try
    cb = colorbar(ax);
    cb.Label.FontSize = 10;
catch
    % no colorbar needed for this plot type, ignore
end
set(gcf, 'Color', 'w');
end

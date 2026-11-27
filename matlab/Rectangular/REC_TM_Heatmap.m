function REC_TM_Heatmap()
% REC_TM_Heatmap  2-D heat-map of |E_z(x,y)| for a rectangular TM_mn mode.

m = 1; n = 1;
a = 0.02286; b = 0.01016;
f = 15e9;

S = REC_Fields('TM', m, n, a, b, f);
Ez = abs(S.Ez);

PlotHeatmap2D(S.X, S.Y, Ez, ...
    sprintf('Rectangular TM_{%d%d} -- |E_z(x,y)| Heatmap', m, n), 'x [m]', 'y [m]');
DrawGeometryOutline('rect', struct('a', a, 'b', b));
end

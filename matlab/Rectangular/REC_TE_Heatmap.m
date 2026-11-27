function REC_TE_Heatmap()
% REC_TE_Heatmap  2-D heat-map of |H_z(x,y)| for a rectangular TE_mn mode.

m = 1; n = 0;
a = 0.02286; b = 0.01016;
f = 10e9;

S = REC_Fields('TE', m, n, a, b, f);
Hz = abs(S.Hz);

PlotHeatmap2D(S.X, S.Y, Hz, ...
    sprintf('Rectangular TE_{%d%d} -- |H_z(x,y)| Heatmap', m, n), 'x [m]', 'y [m]');
DrawGeometryOutline('rect', struct('a', a, 'b', b));
end

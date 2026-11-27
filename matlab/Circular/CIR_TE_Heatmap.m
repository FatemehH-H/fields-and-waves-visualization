function CIR_TE_Heatmap()
% CIR_TE_Heatmap  2-D heat-map of |H_z(x,y)| for a circular TE_mn mode.

m = 1; n = 1;
a = 0.015;
f = 12e9;

S = CIR_Fields('TE', m, n, a, f);
Hz = abs(S.Hz);

PlotHeatmap2D(S.X, S.Y, Hz, ...
    sprintf('Circular TE_{%d%d} -- |H_z(x,y)| Heatmap', m, n), 'x [m]', 'y [m]');
DrawGeometryOutline('circle', struct('a', a));
axis equal
end

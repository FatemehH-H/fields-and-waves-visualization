function CIR_TM_Heatmap()
% CIR_TM_Heatmap  2-D heat-map of |E_z(x,y)| for a circular TM_mn mode.

m = 0; n = 1;
a = 0.015;
f = 15e9;

S = CIR_Fields('TM', m, n, a, f);
Ez = abs(S.Ez);

PlotHeatmap2D(S.X, S.Y, Ez, ...
    sprintf('Circular TM_{%d%d} -- |E_z(x,y)| Heatmap', m, n), 'x [m]', 'y [m]');
DrawGeometryOutline('circle', struct('a', a));
axis equal
end

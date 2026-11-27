function PP_TM_Heatmap()
% PP_TM_Heatmap  2-D heat-map of E_z(x,z) for a TM_n parallel-plate mode.

n = 1;
a = 0.02;
f = 12e9;

S = PP_Fields('TM', n, a, f);
Ez = real(S.Ez);

PlotHeatmap2D(S.X, S.Z, Ez, ...
    sprintf('Parallel Plate TM_{%d} -- E_z(x,z) Heatmap', n), 'x [m]', 'z [m]');
DrawGeometryOutline('plate', struct('a', a));
end

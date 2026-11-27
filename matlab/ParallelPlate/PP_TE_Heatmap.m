function PP_TE_Heatmap()
% PP_TE_Heatmap  2-D heat-map of H_z(x,z) for a TE_n parallel-plate mode.

n = 1;
a = 0.02;
f = 12e9;

S = PP_Fields('TE', n, a, f);
Hz = real(S.Hz);

PlotHeatmap2D(S.X, S.Z, Hz, ...
    sprintf('Parallel Plate TE_{%d} -- H_z(x,z) Heatmap', n), 'x [m]', 'z [m]');
DrawGeometryOutline('plate', struct('a', a));
end

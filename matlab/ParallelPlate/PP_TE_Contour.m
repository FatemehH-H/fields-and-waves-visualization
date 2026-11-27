function PP_TE_Contour()
% PP_TE_Contour  Filled contour plot of H_z(x,z) for a TE_n parallel-plate mode.

n = 1;
a = 0.02;
f = 12e9;

S = PP_Fields('TE', n, a, f);
Hz = real(S.Hz);

PlotContour2D(S.X, S.Z, Hz, ...
    sprintf('Parallel Plate TE_{%d} -- H_z(x,z) Contour', n), 'x [m]', 'z [m]');
end

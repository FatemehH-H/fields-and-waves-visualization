function PP_TM_Contour()
% PP_TM_Contour  Filled contour plot of E_z(x,z) for a TM_n parallel-plate mode.

n = 1;
a = 0.02;
f = 12e9;

S = PP_Fields('TM', n, a, f);
Ez = real(S.Ez);

PlotContour2D(S.X, S.Z, Ez, ...
    sprintf('Parallel Plate TM_{%d} -- E_z(x,z) Contour', n), 'x [m]', 'z [m]');
end

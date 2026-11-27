function PP_TM_Surface()
% PP_TM_Surface  3-D surface plot of E_z(x,z) for a TM_n parallel-plate mode.

n = 1;
a = 0.02;
f = 12e9;

S = PP_Fields('TM', n, a, f);
Ez = real(S.Ez);

PlotSurface3D(S.X, S.Z, Ez, ...
    sprintf('Parallel Plate TM_{%d} -- |E_z(x,z)| Surface', n), ...
    'x [m]', 'z [m]', 'E_z');
end

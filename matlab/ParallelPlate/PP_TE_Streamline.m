function PP_TE_Streamline()
% PP_TE_Streamline  Streamline plot of the magnetic field lines (Hx,Hz)
%   in the x-z plane for a TE_n parallel-plate mode.

n = 1;
a = 0.02;
f = 12e9;

S = PP_Fields('TE', n, a, f);
Hx = real(S.Hx); Hz = real(S.Hz);

PlotStreamlines2D(S.X, S.Z, Hz, Hx, ...
    sprintf('Parallel Plate TE_{%d} -- H-field Streamlines', n), ...
    'x [m]', 'z [m]', abs(S.Hz));
end

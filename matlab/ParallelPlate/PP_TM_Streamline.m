function PP_TM_Streamline()
% PP_TM_Streamline  Streamline plot of the electric field lines (Ex,Ez)
%   in the x-z plane for a TM_n parallel-plate mode.

n = 1;
a = 0.02;
f = 12e9;

S = PP_Fields('TM', n, a, f);
Ex = real(S.Ex); Ez = real(S.Ez);

PlotStreamlines2D(S.X, S.Z, Ez, Ex, ...
    sprintf('Parallel Plate TM_{%d} -- E-field Streamlines', n), ...
    'x [m]', 'z [m]', abs(S.Ez));
end

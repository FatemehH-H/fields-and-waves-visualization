function PP_TE_Vector()
% PP_TE_Vector  Vector (quiver) plot of the magnetic field (Hx,Hz) in the
%   x-z plane for a TE_n parallel-plate mode, with |Hz| as background.

n = 1;
a = 0.02;
f = 12e9;

S = PP_Fields('TE', n, a, f);
Hx = real(S.Hx); Hz = real(S.Hz);

PlotVectorField2D(S.X, S.Z, Hz, Hx, ...
    sprintf('Parallel Plate TE_{%d} -- H-field Vector Plot', n), ...
    'x [m]', 'z [m]', abs(S.Hz));
end

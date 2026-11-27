function PP_TM_Vector()
% PP_TM_Vector  Vector (quiver) plot of the electric field (Ex,Ez) in the
%   x-z plane for a TM_n parallel-plate mode, with |Ez| as background.

n = 1;
a = 0.02;
f = 12e9;

S = PP_Fields('TM', n, a, f);
Ex = real(S.Ex); Ez = real(S.Ez);

PlotVectorField2D(S.X, S.Z, Ez, Ex, ...
    sprintf('Parallel Plate TM_{%d} -- E-field Vector Plot', n), ...
    'x [m]', 'z [m]', abs(S.Ez));
end

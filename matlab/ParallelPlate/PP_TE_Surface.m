function PP_TE_Surface()
% PP_TE_Surface  3-D surface plot of |Hz| for a TE_n mode of the
%   parallel-plate waveguide, shown over the (x,z) space.

n = 1;              % mode index (edit to try TE1, TE2, TE3, ...)
a = 0.02;           % plate separation [m]
f = 12e9;           % frequency [Hz]

S = PP_Fields('TE', n, a, f);
Hz = real(S.Hz);    % snapshot at t = 0

PlotSurface3D(S.X, S.Z, Hz, ...
    sprintf('Parallel Plate TE_{%d} -- |H_z(x,z)| Surface', n), ...
    'x [m]', 'z [m]', 'H_z');
end

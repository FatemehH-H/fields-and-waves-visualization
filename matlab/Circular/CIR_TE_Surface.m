function CIR_TE_Surface()
% CIR_TE_Surface  3-D surface plot of |H_z(x,y)| mode pattern for a
%   circular waveguide TE_mn mode.

m = 1; n = 1;      % mode indices (TE11 is the dominant circular mode)
a = 0.015;         % radius [m]
f = 12e9;

S = CIR_Fields('TE', m, n, a, f);
Hz = abs(S.Hz);

PlotSurface3D(S.X, S.Y, Hz, ...
    sprintf('Circular TE_{%d%d} -- |H_z(x,y)| Surface', m, n), ...
    'x [m]', 'y [m]', '|H_z|');
end

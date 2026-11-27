function CIR_TM_Surface()
% CIR_TM_Surface  3-D surface plot of |E_z(x,y)| mode pattern for a
%   circular waveguide TM_mn mode.

m = 0; n = 1;      % TM01 is the dominant circular TM mode
a = 0.015;
f = 15e9;

S = CIR_Fields('TM', m, n, a, f);
Ez = abs(S.Ez);

PlotSurface3D(S.X, S.Y, Ez, ...
    sprintf('Circular TM_{%d%d} -- |E_z(x,y)| Surface', m, n), ...
    'x [m]', 'y [m]', '|E_z|');
end

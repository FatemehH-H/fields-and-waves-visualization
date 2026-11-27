function REC_TM_Surface()
% REC_TM_Surface  3-D surface plot of |E_z(x,y)| mode pattern for a
%   rectangular waveguide TM_mn mode.

m = 1; n = 1;       % TM modes need m>=1 and n>=1
a = 0.02286; b = 0.01016;
f = 15e9;

S = REC_Fields('TM', m, n, a, b, f);
Ez = abs(S.Ez);

PlotSurface3D(S.X, S.Y, Ez, ...
    sprintf('Rectangular TM_{%d%d} -- |E_z(x,y)| Surface', m, n), ...
    'x [m]', 'y [m]', '|E_z|');
end

function REC_TE_Surface()
% REC_TE_Surface  3-D surface plot of |H_z(x,y)| mode pattern for a
%   rectangular waveguide TE_mn mode.

m = 1; n = 0;       % mode indices
a = 0.02286; b = 0.01016;   % WR-90 X-band waveguide dimensions [m]
f = 10e9;

S = REC_Fields('TE', m, n, a, b, f);
Hz = abs(S.Hz);

PlotSurface3D(S.X, S.Y, Hz, ...
    sprintf('Rectangular TE_{%d%d} -- |H_z(x,y)| Surface', m, n), ...
    'x [m]', 'y [m]', '|H_z|');
end

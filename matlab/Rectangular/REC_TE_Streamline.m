function REC_TE_Streamline()
% REC_TE_Streamline  Transverse E-field streamlines for a rectangular
%   waveguide TE_mn mode.

m = 1; n = 0;
a = 0.02286; b = 0.01016;
f = 10e9;

S = REC_Fields('TE', m, n, a, b, f);
Tq = (2*pi/S.omega)/4;
Ex = S.frame('Ex', Tq); Ey = S.frame('Ey', Tq);

PlotStreamlines2D(S.X, S.Y, Ex, Ey, ...
    sprintf('Rectangular TE_{%d%d} -- Transverse E-field Streamlines', m, n), ...
    'x [m]', 'y [m]', sqrt(Ex.^2+Ey.^2));
DrawGeometryOutline('rect', struct('a', a, 'b', b));
end

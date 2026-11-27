function REC_TM_Streamline()
% REC_TM_Streamline  Transverse H-field streamlines for a rectangular
%   waveguide TM_mn mode.

m = 1; n = 1;
a = 0.02286; b = 0.01016;
f = 15e9;

S = REC_Fields('TM', m, n, a, b, f);
Tq = (2*pi/S.omega)/4;
Hx = S.frame('Hx', Tq); Hy = S.frame('Hy', Tq);

PlotStreamlines2D(S.X, S.Y, Hx, Hy, ...
    sprintf('Rectangular TM_{%d%d} -- Transverse H-field Streamlines', m, n), ...
    'x [m]', 'y [m]', sqrt(Hx.^2+Hy.^2));
DrawGeometryOutline('rect', struct('a', a, 'b', b));
end

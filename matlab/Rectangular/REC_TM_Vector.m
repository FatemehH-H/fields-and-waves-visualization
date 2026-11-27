function REC_TM_Vector()
% REC_TM_Vector  Transverse H-field vector (quiver) plot for a
%   rectangular waveguide TM_mn mode.

m = 1; n = 1;
a = 0.02286; b = 0.01016;
f = 15e9;

S = REC_Fields('TM', m, n, a, b, f);
Tq = (2*pi/S.omega)/4;
Hx = S.frame('Hx', Tq); Hy = S.frame('Hy', Tq);

PlotVectorField2D(S.X, S.Y, Hx, Hy, ...
    sprintf('Rectangular TM_{%d%d} -- Transverse H-field Vector Plot', m, n), ...
    'x [m]', 'y [m]', sqrt(Hx.^2+Hy.^2));
DrawGeometryOutline('rect', struct('a', a, 'b', b));
end

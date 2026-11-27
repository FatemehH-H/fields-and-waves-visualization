function CIR_TM_Vector()
% CIR_TM_Vector  Transverse H-field vector (quiver) plot for a circular
%   waveguide TM_mn mode.

m = 0; n = 1;
a = 0.015;
f = 15e9;

S = CIR_Fields('TM', m, n, a, f);
Tq = (2*pi/S.omega)/4;
Hx = S.frame('Hx', Tq); Hy = S.frame('Hy', Tq);

PlotVectorField2D(S.X, S.Y, Hx, Hy, ...
    sprintf('Circular TM_{%d%d} -- Transverse H-field Vector Plot', m, n), ...
    'x [m]', 'y [m]', sqrt(Hx.^2+Hy.^2));
DrawGeometryOutline('circle', struct('a', a));
end

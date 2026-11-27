function CIR_TE_Vector()
% CIR_TE_Vector  Transverse E-field vector (quiver) plot for a circular
%   waveguide TE_mn mode.

m = 1; n = 1;
a = 0.015;
f = 12e9;

S = CIR_Fields('TE', m, n, a, f);
Tq = (2*pi/S.omega)/4;
Ex = S.frame('Ex', Tq); Ey = S.frame('Ey', Tq);

PlotVectorField2D(S.X, S.Y, Ex, Ey, ...
    sprintf('Circular TE_{%d%d} -- Transverse E-field Vector Plot', m, n), ...
    'x [m]', 'y [m]', sqrt(Ex.^2+Ey.^2));
DrawGeometryOutline('circle', struct('a', a));
end

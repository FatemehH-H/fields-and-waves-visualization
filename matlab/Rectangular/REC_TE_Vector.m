function REC_TE_Vector()
% REC_TE_Vector  Transverse E-field vector (quiver) plot for a
%   rectangular waveguide TE_mn mode, evaluated at the instant the
%   transverse field peaks (quarter period offset from H_z).

m = 1; n = 0;
a = 0.02286; b = 0.01016;
f = 10e9;

S = REC_Fields('TE', m, n, a, b, f);
Tq = (2*pi/S.omega)/4;
Ex = S.frame('Ex', Tq); Ey = S.frame('Ey', Tq);

PlotVectorField2D(S.X, S.Y, Ex, Ey, ...
    sprintf('Rectangular TE_{%d%d} -- Transverse E-field Vector Plot', m, n), ...
    'x [m]', 'y [m]', sqrt(Ex.^2+Ey.^2));
DrawGeometryOutline('rect', struct('a', a, 'b', b));
end

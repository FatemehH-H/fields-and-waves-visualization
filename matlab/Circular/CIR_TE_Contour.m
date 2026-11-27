function CIR_TE_Contour()
% CIR_TE_Contour  Filled contour plot of |H_z(x,y)| for a circular
%   waveguide TE_mn mode.

m = 1; n = 1;
a = 0.015;
f = 12e9;

S = CIR_Fields('TE', m, n, a, f);
Hz = abs(S.Hz);

PlotContour2D(S.X, S.Y, Hz, ...
    sprintf('Circular TE_{%d%d} -- |H_z(x,y)| Contour', m, n), 'x [m]', 'y [m]');
DrawGeometryOutline('circle', struct('a', a));
end

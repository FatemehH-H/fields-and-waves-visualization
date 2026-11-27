function REC_TE_Contour()
% REC_TE_Contour  Filled contour plot of |H_z(x,y)| for a rectangular
%   waveguide TE_mn mode.

m = 1; n = 0;
a = 0.02286; b = 0.01016;
f = 10e9;

S = REC_Fields('TE', m, n, a, b, f);
Hz = abs(S.Hz);

PlotContour2D(S.X, S.Y, Hz, ...
    sprintf('Rectangular TE_{%d%d} -- |H_z(x,y)| Contour', m, n), 'x [m]', 'y [m]');
end

function REC_TM_Contour()
% REC_TM_Contour  Filled contour plot of |E_z(x,y)| for a rectangular
%   waveguide TM_mn mode.

m = 1; n = 1;
a = 0.02286; b = 0.01016;
f = 15e9;

S = REC_Fields('TM', m, n, a, b, f);
Ez = abs(S.Ez);

PlotContour2D(S.X, S.Y, Ez, ...
    sprintf('Rectangular TM_{%d%d} -- |E_z(x,y)| Contour', m, n), 'x [m]', 'y [m]');
end

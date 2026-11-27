function CIR_TM_Contour()
% CIR_TM_Contour  Filled contour plot of |E_z(x,y)| for a circular
%   waveguide TM_mn mode.

m = 0; n = 1;
a = 0.015;
f = 15e9;

S = CIR_Fields('TM', m, n, a, f);
Ez = abs(S.Ez);

PlotContour2D(S.X, S.Y, Ez, ...
    sprintf('Circular TM_{%d%d} -- |E_z(x,y)| Contour', m, n), 'x [m]', 'y [m]');
DrawGeometryOutline('circle', struct('a', a));
end

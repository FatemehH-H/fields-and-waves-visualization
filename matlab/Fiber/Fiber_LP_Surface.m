function Fiber_LP_Surface()
% Fiber_LP_Surface  3-D surface plot of the LP_lm mode-field envelope
%   |F(x,y)| for a step-index optical fiber (weakly-guiding approximation).

l = 1; m = 1;          % for L01 : l = 0; m = 1
a = 8e-6;             % core radius [m] , for L01 : a = 4.5e-6
n1 = 1.4500; n2 = 1.4450;
lambda0 = 1.55e-6;      % telecom wavelength [m]

S = Fiber_Fields(l, m, a, n1, n2, lambda0);
F = abs(S.Ex);

PlotSurface3D(S.X, S.Y, F, ...
    sprintf('Fiber LP_{%d%d} -- Mode-Field Surface  (V = %.2f)', l, m, S.V), ...
    'x [m]', 'y [m]', '|E_x|');
end

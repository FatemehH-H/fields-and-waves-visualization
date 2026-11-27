function Fiber_LP_Streamline()
% Fiber_LP_Streamline  Streamline view of the transverse field of an
%   LP_lm fiber mode (see the note in Fiber_LP_Vector.m regarding the
%   linear-polarization approximation).

l = 1; m = 1; % for L01 : l = 0; m = 1
a = 8e-6;  % for L01 : a = 4.5e-6
n1 = 1.4500; n2 = 1.4450;
lambda0 = 1.55e-6;

S = Fiber_Fields(l, m, a, n1, n2, lambda0);

PlotStreamlines2D(S.X, S.Y, S.Ex, S.Ey, ...
    sprintf('Fiber LP_{%d%d} -- Transverse Field Streamlines  (V = %.2f)', l, m, S.V), ...
    'x [m]', 'y [m]', abs(S.Ex));
DrawGeometryOutline('fiber', struct('a', a, 'b', max(S.X(:))));
end

function Fiber_LP_Heatmap()
% Fiber_LP_Heatmap  2-D heat-map of the LP_lm mode-field magnitude for a
%   step-index optical fiber.

l = 1; m = 1; % for L01 : l = 0; m = 1
a = 8e-6; % for L01 : a = 4.5e-6
n1 = 1.4500; n2 = 1.4450;
lambda0 = 1.55e-6;

S = Fiber_Fields(l, m, a, n1, n2, lambda0);
F = abs(S.Ex);

PlotHeatmap2D(S.X, S.Y, F, ...
    sprintf('Fiber LP_{%d%d} -- Mode-Field Heatmap  (V = %.2f)', l, m, S.V), 'x [m]', 'y [m]');
DrawGeometryOutline('fiber', struct('a', a, 'b', max(S.X(:))));
axis equal
end

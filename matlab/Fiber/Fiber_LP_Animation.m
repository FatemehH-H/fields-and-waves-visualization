function Fiber_LP_Animation()
% Fiber_LP_Animation  Space-time animation of the LP_lm mode-field
%   traveling along the fiber (cut at phi = 0).

l = 1; m = 1; % for L01 : l = 0; m = 1
a = 8e-6; % for L01 : a = 4.5e-6
n1 = 1.4500; n2 = 1.4450;
lambda0 = 1.55e-6;
nFrames = 40;

S = Fiber_Fields(l, m, a, n1, n2, lambda0);
Tperiod = 2*pi/S.omega;
tVec = linspace(0, Tperiod, nFrames+1); tVec(end) = [];

frameFcn = @(k) S.zCut.frame('Ex', tVec(k));

MakeAnimationGIF(S.zCut.X, S.zCut.Z, frameFcn, nFrames, ...
    sprintf('Fiber LP_{%d%d} -- Space-Time Animation  (V = %.2f)', l, m, S.V), ...
    '\rho [m]', 'z [m]', [], [], sprintf('Fiber_LP%d%d_animation.gif', l, m));
end

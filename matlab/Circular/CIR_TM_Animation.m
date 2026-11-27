function CIR_TM_Animation()
% CIR_TM_Animation  Space-time animation of E_z(rho,z,t) traveling down a
%   circular waveguide (cut at phi = 0) for a TM_mn mode.

m = 0; n = 1;
a = 0.015;
f = 15e9;
nFrames = 40;

S = CIR_Fields('TM', m, n, a, f);
Tperiod = 2*pi/S.omega;
tVec = linspace(0, Tperiod, nFrames+1); tVec(end) = [];

frameFcn = @(k) S.zCut.frame(S.zCut.primaryName, tVec(k));

MakeAnimationGIF(S.zCut.X, S.zCut.Z, frameFcn, nFrames, ...
    sprintf('Circular TM_{%d%d} -- Space-Time Animation of E_z (cut phi=0)', m, n), ...
    '\rho [m]', 'z [m]', [], [], sprintf('CIR_TM%d%d_animation.gif', m, n));
end

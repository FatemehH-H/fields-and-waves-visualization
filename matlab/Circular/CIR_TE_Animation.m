function CIR_TE_Animation()
% CIR_TE_Animation  Space-time animation of H_z(rho,z,t) traveling down a
%   circular waveguide (cut at phi = 0) for a TE_mn mode.

m = 1; n = 1;
a = 0.015;
f = 12e9;
nFrames = 40;

S = CIR_Fields('TE', m, n, a, f);
Tperiod = 2*pi/S.omega;
tVec = linspace(0, Tperiod, nFrames+1); tVec(end) = [];

frameFcn = @(k) S.zCut.frame(S.zCut.primaryName, tVec(k));

MakeAnimationGIF(S.zCut.X, S.zCut.Z, frameFcn, nFrames, ...
    sprintf('Circular TE_{%d%d} -- Space-Time Animation of H_z (cut phi=0)', m, n), ...
    '\rho [m]', 'z [m]', [], [], sprintf('CIR_TE%d%d_animation.gif', m, n));
end

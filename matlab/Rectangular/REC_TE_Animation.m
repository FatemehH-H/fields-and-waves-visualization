function REC_TE_Animation()
% REC_TE_Animation  Space-time animation of H_z(x,z,t) traveling down a
%   rectangular waveguide (cut at y = b/2) for a TE_mn mode.

m = 1; n = 0;
a = 0.02286; b = 0.01016;
f = 10e9;
nFrames = 40;

S = REC_Fields('TE', m, n, a, b, f);
Tperiod = 2*pi/S.omega;
tVec = linspace(0, Tperiod, nFrames+1); tVec(end) = [];

frameFcn = @(k) S.zCut.frame(S.zCut.primaryName, tVec(k));

MakeAnimationGIF(S.zCut.X, S.zCut.Z, frameFcn, nFrames, ...
    sprintf('Rectangular TE_{%d%d} -- Space-Time Animation of H_z (cut y=b/2)', m, n), ...
    'x [m]', 'z [m]', [], [], sprintf('REC_TE%d%d_animation.gif', m, n));
end

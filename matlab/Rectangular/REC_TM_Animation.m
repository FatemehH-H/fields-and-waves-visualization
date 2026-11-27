function REC_TM_Animation()
% REC_TM_Animation  Space-time animation of E_z(x,z,t) traveling down a
%   rectangular waveguide (cut at y = b/2) for a TM_mn mode.

m = 1; n = 1;
a = 0.02286; b = 0.01016;
f = 15e9;
nFrames = 40;

S = REC_Fields('TM', m, n, a, b, f);
Tperiod = 2*pi/S.omega;
tVec = linspace(0, Tperiod, nFrames+1); tVec(end) = [];

frameFcn = @(k) S.zCut.frame(S.zCut.primaryName, tVec(k));

MakeAnimationGIF(S.zCut.X, S.zCut.Z, frameFcn, nFrames, ...
    sprintf('Rectangular TM_{%d%d} -- Space-Time Animation of E_z (cut y=b/2)', m, n), ...
    'x [m]', 'z [m]', [], [], sprintf('REC_TM%d%d_animation.gif', m, n));
end

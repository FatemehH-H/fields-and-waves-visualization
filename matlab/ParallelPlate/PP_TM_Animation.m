function PP_TM_Animation()
% PP_TM_Animation  Space-time animation of E_z(x,z,t) traveling along the
%   parallel-plate waveguide for a TM_n mode. Saved as an animated GIF.

n = 1;
a = 0.02;
f = 12e9;
nFrames = 40;

S = PP_Fields('TM', n, a, f);
Tperiod = 2*pi/S.omega;
tVec = linspace(0, Tperiod, nFrames+1); tVec(end) = [];

frameFcn = @(k) S.frame('Ez', tVec(k));

MakeAnimationGIF(S.X, S.Z, frameFcn, nFrames, ...
    sprintf('Parallel Plate TM_{%d} -- Space-Time Animation of E_z', n), ...
    'x [m]', 'z [m]', 'plate', struct('a', a), ...
    sprintf('PP_TM%d_animation.gif', n));
end

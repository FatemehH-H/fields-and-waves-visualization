function PP_TE_Animation()
% PP_TE_Animation  Space-time animation of H_z(x,z,t) traveling along the
%   parallel-plate waveguide for a TE_n mode. Saved as an animated GIF.

n = 1;
a = 0.02;
f = 12e9;
nFrames = 40;

S = PP_Fields('TE', n, a, f);
Tperiod = 2*pi/S.omega;
tVec = linspace(0, Tperiod, nFrames+1); tVec(end) = [];

frameFcn = @(k) S.frame('Hz', tVec(k));

MakeAnimationGIF(S.X, S.Z, frameFcn, nFrames, ...
    sprintf('Parallel Plate TE_{%d} -- Space-Time Animation of H_z', n), ...
    'x [m]', 'z [m]', 'plate', struct('a', a), ...
    sprintf('PP_TE%d_animation.gif', n));
end

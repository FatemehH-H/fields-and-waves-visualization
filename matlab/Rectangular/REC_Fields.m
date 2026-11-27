function S = REC_Fields(modeType, m, n, a, b, f, Nx, Ny, Nz, nLambdaZ)
% REC_Fields  Analytic electromagnetic field solution for a rectangular
%   metallic waveguide (dimensions a x b, 0<x<a, 0<y<b), for TE_mn or
%   TM_mn modes. Standard formulas.
%
%   modeType : 'TE' or 'TM'
%   m, n     : mode indices  (TE: m,n>=0, not both 0)  (TM: m,n>=1)
%   a, b     : waveguide cross-section dimensions [m]
%   f        : operating frequency [Hz]

if nargin < 7  || isempty(Nx), Nx = 100; end
if nargin < 8  || isempty(Ny), Ny = 100; end
if nargin < 9  || isempty(Nz), Nz = 200; end
if nargin < 10 || isempty(nLambdaZ), nLambdaZ = 2; end

c    = 3e8;
mu0  = 4*pi*1e-7;
eps0 = 8.854187817e-12;
omega = 2*pi*f;
k  = omega/c;

kx = m*pi/a; ky = n*pi/b;
kc = sqrt(kx^2 + ky^2);

if kc >= k
    warning('REC_Fields:belowCutoff', ...
        ['Mode %s_%d%d is below cutoff at f = %.4g Hz (cutoff f_c = %.4g Hz).\n' ...
         'Increase the frequency to see a propagating wave.'], modeType, m, n, f, kc*c/(2*pi));
    beta = 1i*sqrt(kc^2 - k^2);
else
    beta = sqrt(k^2 - kc^2);
end
lambdaG = 2*pi/real(beta);
if ~isfinite(lambdaG) || lambdaG <= 0, lambdaG = 2*pi/k; end

xv = linspace(0, a, Nx);
yv = linspace(0, b, Ny);
[X, Y] = meshgrid(xv, yv);   % size(Ny, Nx)

switch upper(modeType)
    case 'TE'
        Hz = cos(kx*X).*cos(ky*Y);
        Ex =  1i*omega*mu0*ky/kc^2 .* cos(kx*X).*sin(ky*Y);
        Ey = -1i*omega*mu0*kx/kc^2 .* sin(kx*X).*cos(ky*Y);
        Hx =  1i*beta*kx/kc^2      .* sin(kx*X).*cos(ky*Y);
        Hy =  1i*beta*ky/kc^2      .* cos(kx*X).*sin(ky*Y);
        Ez = zeros(size(X));
    case 'TM'
        Ez = sin(kx*X).*sin(ky*Y);
        Ex = -1i*beta*kx/kc^2       .* cos(kx*X).*sin(ky*Y);
        Ey = -1i*beta*ky/kc^2       .* sin(kx*X).*cos(ky*Y);
        Hx =  1i*omega*eps0*ky/kc^2 .* sin(kx*X).*cos(ky*Y);
        Hy = -1i*omega*eps0*kx/kc^2 .* cos(kx*X).*sin(ky*Y);
        Hz = zeros(size(X));
    otherwise
        error('REC_Fields:badMode', 'modeType must be ''TE'' or ''TM''.');
end

S.type  = 'Rectangular';
S.mode  = sprintf('%s_%d%d', upper(modeType), m, n);
S.a = a; S.b = b; S.m = m; S.n = n; S.f = f;
S.kc = kc; S.beta = beta; S.omega = omega; S.lambdaG = lambdaG;
S.x = xv; S.y = yv; S.X = X; S.Y = Y;
S.Ex = Ex; S.Ey = Ey; S.Ez = Ez;
S.Hx = Hx; S.Hy = Hy; S.Hz = Hz;

% --- space-time cut at y = b/2, for the animation scripts ---
y0 = b/2;
switch upper(modeType)
    case 'TE'
        Hz0 = cos(kx*xv)*cos(ky*y0);
        Hx0 = 1i*beta*kx/kc^2 .* sin(kx*xv)*cos(ky*y0);
        primary = 'Hz'; profile0 = Hz0; cross0 = Hx0; crossName = 'Hx';
    case 'TM'
        Ez0 = sin(kx*xv)*sin(ky*y0);
        Ex0 = -1i*beta*kx/kc^2 .* cos(kx*xv)*sin(ky*y0);
        primary = 'Ez'; profile0 = Ez0; cross0 = Ex0; crossName = 'Ex';
end
zv = linspace(0, nLambdaZ*lambdaG, Nz);
zPhase = exp(-1i*beta*zv(:));
[Xc, Zc] = meshgrid(xv, zv);

S.zCut.x = xv; S.zCut.z = zv; S.zCut.X = Xc; S.zCut.Z = Zc;
S.zCut.(primary) = zPhase * profile0;
S.zCut.(crossName) = zPhase * cross0;
S.zCut.primaryName = primary;
S.zCut.crossName = crossName;
S.zCut.frame = @(comp, t) real(S.zCut.(comp) * exp(1i*omega*t));

S.frame = @(comp, t) real(S.(comp) * exp(1i*omega*t)); % transverse snapshot helper
end

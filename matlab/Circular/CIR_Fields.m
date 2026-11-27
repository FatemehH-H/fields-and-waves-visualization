function S = CIR_Fields(modeType, m, n, a, f, Ngrid, Nz, nLambdaZ)
% CIR_Fields  Analytic electromagnetic field solution for a circular
%   (cylindrical) metallic waveguide of radius a, for TE_mn or TM_mn
%   modes. Standard cylindrical-cavity formulas.
%
%   modeType : 'TE' or 'TM'
%   m        : azimuthal mode index (0,1,2,...)
%   n        : radial mode index (1,2,3,...)
%   a        : waveguide radius [m]
%   f        : operating frequency [Hz]


if nargin < 6 || isempty(Ngrid), Ngrid = 140; end
if nargin < 7 || isempty(Nz), Nz = 200; end
if nargin < 8 || isempty(nLambdaZ), nLambdaZ = 2; end

c    = 3e8;
mu0  = 4*pi*1e-7;
eps0 = 8.854187817e-12;
omega = 2*pi*f;
k = omega/c;

switch upper(modeType)
    case 'TE'
        p  = FindBesselJPrimeZero(m, n);
    case 'TM'
        p  = FindBesselJZero(m, n);
    otherwise
        error('CIR_Fields:badMode', 'modeType must be ''TE'' or ''TM''.');
end
kc = p/a;

if kc >= k
    warning('CIR_Fields:belowCutoff', ...
        ['Mode %s_%d%d is below cutoff at f = %.4g Hz (cutoff f_c = %.4g Hz).\n' ...
         'Increase the frequency to see a propagating wave.'], modeType, m, n, f, kc*c/(2*pi));
    beta = 1i*sqrt(kc^2 - k^2);
else
    beta = sqrt(k^2 - kc^2);
end
lambdaG = 2*pi/real(beta);
if ~isfinite(lambdaG) || lambdaG <= 0, lambdaG = 2*pi/k; end

xv = linspace(-a, a, Ngrid);
yv = linspace(-a, a, Ngrid);
[X, Y] = meshgrid(xv, yv);
RHO = sqrt(X.^2 + Y.^2);
PHI = atan2(Y, X);
mask = RHO <= a;
RHOs = RHO; RHOs(RHOs < 1e-6*a) = 1e-6*a; % avoid 0/0 at the axis

Jm   = besselj(m, kc*RHOs);
Jmp  = besseljDerivLocal(m, kc*RHOs);

switch upper(modeType)
    case 'TE'
        Erho =  1i*omega*mu0*m ./ (kc^2*RHOs) .* Jm  .* sin(m*PHI);
        Ephi =  1i*omega*mu0   /  kc          .* Jmp .* cos(m*PHI);
        Hrho = -1i*beta/kc                     .* Jmp .* cos(m*PHI);
        Hphi =  1i*beta*m ./ (kc^2*RHOs)        .* Jm  .* sin(m*PHI);
        Hz   = cos(m*PHI) .* besselj(m, kc*RHOs);
        Ez   = zeros(size(X));
    case 'TM'
        Ez   = cos(m*PHI) .* besselj(m, kc*RHOs);
        Erho = -1i*beta/kc                      .* Jmp .* cos(m*PHI);
        Ephi =  1i*beta*m ./ (kc^2*RHOs)        .* Jm  .* sin(m*PHI);
        Hrho =  1i*omega*eps0*m ./ (kc^2*RHOs)  .* Jm  .* sin(m*PHI);
        Hphi = -1i*omega*eps0   /  kc           .* Jmp .* cos(m*PHI);
        Hz   = zeros(size(X));
end

Ex = Erho.*cos(PHI) - Ephi.*sin(PHI);
Ey = Erho.*sin(PHI) + Ephi.*cos(PHI);
Hx = Hrho.*cos(PHI) - Hphi.*sin(PHI);
Hy = Hrho.*sin(PHI) + Hphi.*cos(PHI);

fn = {'Ex','Ey','Ez','Hx','Hy','Hz'};
for i = 1:numel(fn)
    v = eval(fn{i});
    v(~mask) = NaN;
    S.(fn{i}) = v;
end

S.type = 'Circular';
S.mode = sprintf('%s_%d%d', upper(modeType), m, n);
S.a = a; S.m = m; S.n = n; S.f = f;
S.kc = kc; S.beta = beta; S.omega = omega; S.lambdaG = lambdaG;
S.x = xv; S.y = yv; S.X = X; S.Y = Y; S.mask = mask;
S.frame = @(comp, t) real(S.(comp) * exp(1i*omega*t));

% --- (rho,z) space-time cut at phi = 0, for animation scripts ---
rv = linspace(0, a, 100);
rs = rv; rs(rs < 1e-6*a) = 1e-6*a;
switch upper(modeType)
    case 'TE'
        primaryProfile = besselj(m, kc*rs);           % Hz at phi=0
        crossProfile   = -1i*beta/kc * besseljDerivLocal(m, kc*rs); % Hrho at phi=0
        primaryName = 'Hz'; crossName = 'Hrho';
    case 'TM'
        primaryProfile = besselj(m, kc*rs);            % Ez at phi=0
        crossProfile   = -1i*beta/kc * besseljDerivLocal(m, kc*rs); % Erho at phi=0
        primaryName = 'Ez'; crossName = 'Erho';
end
zv = linspace(0, nLambdaZ*lambdaG, Nz);
zPhase = exp(-1i*beta*zv(:));
[Rc, Zc] = meshgrid(rv, zv);

S.zCut.rho = rv; S.zCut.z = zv; S.zCut.X = Rc; S.zCut.Z = Zc;
S.zCut.(primaryName) = zPhase * primaryProfile;
S.zCut.(crossName)   = zPhase * crossProfile;
S.zCut.primaryName = primaryName;
S.zCut.crossName   = crossName;
S.zCut.frame = @(comp, t) real(S.zCut.(comp) * exp(1i*omega*t));
end

function y = besseljDerivLocal(m, x)
if m == 0
    y = -besselj(1, x);
else
    y = besselj(m-1, x) - (m ./ x) .* besselj(m, x);
end
end

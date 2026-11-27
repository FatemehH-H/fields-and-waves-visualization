function S = PP_Fields(modeType, n, a, f, Nx, Nz, nLambdaZ)
% PP_Fields  Analytic electromagnetic field solution for the parallel
%   plate waveguide (two infinite parallel conducting plates separated
%   by distance 'a', propagation along z, fields uniform along y).
%
%   modeType : 'TE' or 'TM'
%   n        : mode index (n = 1,2,3,... for TE ; n = 1,2,3,... for TM)
%   a        : plate separation [m]
%   f        : operating frequency [Hz]
%   Nx, Nz   : grid resolution across the gap / along propagation
%   nLambdaZ : how many guided wavelengths to display along z


if nargin < 5 || isempty(Nx), Nx = 120; end
if nargin < 6 || isempty(Nz), Nz = 200; end
if nargin < 7 || isempty(nLambdaZ), nLambdaZ = 2; end

c   = 3e8;
mu0 = 4*pi*1e-7;
eps0 = 8.854187817e-12;

omega = 2*pi*f;
k  = omega/c;
kc = n*pi/a;

if kc >= k
    warning('PP_Fields:belowCutoff', ...
        ['Mode %s%d is below cutoff at f = %.3g Hz (cutoff f_c = %.3g Hz).\n' ...
         'Increase the frequency to see a propagating (traveling) wave.'], ...
         modeType, n, f, kc*c/(2*pi));
    beta = 1i*sqrt(kc^2 - k^2); % purely evanescent, kept complex on purpose
else
    beta = sqrt(k^2 - kc^2);
end

lambdaG = 2*pi/real(beta);
if ~isfinite(lambdaG) || lambdaG <= 0
    lambdaG = 2*pi/k;
end

x = linspace(0, a, Nx);
z = linspace(0, nLambdaZ*lambdaG, Nz);
[X, Z] = meshgrid(x, z);   % size(Nz, Nx)

switch upper(modeType)
    case 'TE'
        Hz0 = cos(kc*x);
        Hx0 = 1i*beta/kc     * sin(kc*x);
        Ey0 = -1i*omega*mu0/kc * sin(kc*x);
        Ex0 = zeros(size(x)); Ez0 = zeros(size(x)); Hy0 = zeros(size(x));
    case 'TM'
        Ez0 = cos(kc*x);
        Ex0 = 1i*beta/kc      * sin(kc*x);
        Hy0 = 1i*omega*eps0/kc * sin(kc*x);
        Ey0 = zeros(size(x)); Hx0 = zeros(size(x)); Hz0 = zeros(size(x));
    otherwise
        error('PP_Fields:badMode', 'modeType must be ''TE'' or ''TM''.');
end

zPhase = exp(-1i*beta*z(:));  % Nz x 1

S.type   = 'ParallelPlate';
S.mode   = sprintf('%s%d', upper(modeType), n);
S.a      = a; S.f = f; S.n = n;
S.kc     = kc; S.beta = beta; S.omega = omega; S.lambdaG = lambdaG;
S.x = x; S.z = z; S.X = X; S.Z = Z;

S.Ex = zPhase * Ex0; S.Ey = zPhase * Ey0; S.Ez = zPhase * Ez0;
S.Hx = zPhase * Hx0; S.Hy = zPhase * Hy0; S.Hz = zPhase * Hz0;

S.frame = @(comp, t) real(S.(comp) * exp(1i*S.omega*t));
end

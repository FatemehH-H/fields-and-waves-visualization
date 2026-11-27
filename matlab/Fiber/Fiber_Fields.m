function S = Fiber_Fields(l, m, a, n1, n2, lambda0, Ngrid, Nz, nLambdaZ, Rdisp)
% Fiber_Fields  Weakly-guiding (LP-mode) approximation for a step-index
%   optical fiber, following the standard scalar-wave treatment. Valid when the core-cladding index contrast is small
%   (Delta = (n1-n2)/n1 << 1), which is the case for essentially all
%   telecom fibers
%
%   l, m    : LP_lm mode indices (l = 0,1,2,... ; m = 1,2,3,...)
%   a       : core radius [m]
%   n1, n2  : core / cladding refractive indices
%   lambda0 : free-space wavelength [m]
%   Rdisp   : display radius shown around the core (cladding is treated
%             as effectively infinite in the weakly-guiding model)
%
%   Field model (transverse, linearly polarized along x, propagating
%   along z):
%       core     (rho <= a): F(rho,phi) = Jl(u*rho/a)/Jl(u) * cos(l*phi)
%       cladding (rho >  a): F(rho,phi) = Kl(w*rho/a)/Kl(w) * cos(l*phi)
%   with u, w found from the LP eigenvalue equation and u^2+w^2 = V^2.

if nargin < 7  || isempty(Ngrid), Ngrid = 160; end
if nargin < 8  || isempty(Nz), Nz = 200; end
if nargin < 9  || isempty(nLambdaZ), nLambdaZ = 2; end
if nargin < 10 || isempty(Rdisp), Rdisp = 4*a; end

k0 = 2*pi/lambda0;
V  = k0*a*sqrt(n1^2 - n2^2);

if V <= 0
    error('Fiber_Fields:badV', 'V-number must be positive: check n1 > n2.');
end

[u, w] = solveLPuw(l, m, V);
neff = sqrt(n1^2 - (u/(k0*a))^2);
beta = k0*neff;
lambdaG = 2*pi/beta;

Jl_u = besselj(l, u);
Kl_w = besselk(l, w);

xv = linspace(-Rdisp, Rdisp, Ngrid);
yv = linspace(-Rdisp, Rdisp, Ngrid);
[X, Y] = meshgrid(xv, yv);
RHO = sqrt(X.^2+Y.^2);
PHI = atan2(Y, X);

F = zeros(size(X));
coreMask = RHO <= a;
F(coreMask)  = besselj(l, u*RHO(coreMask)/a) / Jl_u;
F(~coreMask) = besselk(l, w*RHO(~coreMask)/a) / Kl_w;
F = F .* cos(l*PHI);

S.type = 'Fiber';
S.mode = sprintf('LP_{%d%d}', l, m);
S.l = l; S.m = m; S.a = a; S.n1 = n1; S.n2 = n2; S.lambda0 = lambda0;
S.V = V; S.u = u; S.w = w; S.neff = neff; S.beta = beta; S.lambdaG = lambdaG;
S.omega = beta*3e8/neff; % consistent angular frequency for animation timing
S.x = xv; S.y = yv; S.X = X; S.Y = Y;
S.Ex = F;                 % dominant transverse field (x-polarized LP mode)
S.Ey = zeros(size(F));    % negligible cross-polarization in weak-guidance limit

% --- (rho,z) space-time cut at phi = 0, for the animation script ---
rv = linspace(0, Rdisp, 120);
Fr = zeros(size(rv));
coreIdx = rv <= a;
Fr(coreIdx)  = besselj(l, u*rv(coreIdx)/a) / Jl_u;
Fr(~coreIdx) = besselk(l, w*rv(~coreIdx)/a) / Kl_w;
Fr = Fr * cos(0); % phi = 0 cut

zv = linspace(0, nLambdaZ*lambdaG, Nz);
zPhase = exp(-1i*beta*zv(:));
[Rc, Zc] = meshgrid(rv, zv);
S.zCut.rho = rv; S.zCut.z = zv; S.zCut.X = Rc; S.zCut.Z = Zc;
S.zCut.Ex = zPhase * Fr;
S.zCut.frame = @(comp, t) real(S.zCut.(comp) * exp(1i*S.omega*t));

S.frame = @(comp, t) real(S.(comp) * exp(1i*S.omega*t));
end

function [u, w] = solveLPuw(l, m, V)
% Solve the scalar LP-mode eigenvalue equation for parameter u (0<u<V):
%   u*J_{l+1}(u)*K_l(w) - w*K_{l+1}(w)*J_l(u) = 0 ,   w = sqrt(V^2-u^2)
% (multiplied-through form -- avoids the spurious poles that plague the
% ratio form of the equation). Roots are returned in increasing order of
% u; the m-th such root is the LP_lm mode.

g = @(u) u.*besselj(l+1,u).*besselk(l, sqrt(max(V^2-u.^2,1e-12))) ...
       - sqrt(max(V^2-u.^2,1e-12)).*besselk(l+1, sqrt(max(V^2-u.^2,1e-12))).*besselj(l,u);

uScan = linspace(1e-4, V-1e-4, 4000);
gScan = g(uScan);
signChanges = find(gScan(1:end-1).*gScan(2:end) < 0);

if numel(signChanges) < m
    error('Fiber_Fields:modeNotFound', ...
        'LP_%d%d does not exist for V = %.3f (only %d radial solution(s) found). Try a smaller m or larger V (larger core / shorter wavelength).', ...
        l, m, V, numel(signChanges));
end

idx = signChanges(m);
u = fzero(g, [uScan(idx), uScan(idx+1)]);
w = sqrt(V^2 - u^2);
end

function x0 = FindBesselJPrimeZero(m, n)
% FindBesselJPrimeZero  Returns the n-th positive root of the derivative
%   of the Bessel function of the first kind, J_m'(x) = 0. Needed for
%   TE_mn modes of the circular waveguide (kc = x0/a).
%
%   J_m'(x) is computed with the standard recurrence:
%       J_m'(x) = J_{m-1}(x) - (m/x) J_m(x)

Jprime = @(x) besseljDeriv(m, x);

scanX = 0.01:0.01:(30 + 5*n + 3*m);
f = Jprime(scanX);
signChanges = find(f(1:end-1) .* f(2:end) < 0);

if numel(signChanges) < n
    error('FindBesselJPrimeZero:notFound', ...
        'Could not find %d roots of J_%d prime in the scanned range.', n, m);
end

idx = signChanges(n);
bracket = [scanX(idx), scanX(idx+1)];
x0 = fzero(Jprime, bracket);
end

function y = besseljDeriv(m, x)
if m == 0
    y = -besselj(1, x);
else
    y = besselj(m-1, x) - (m ./ x) .* besselj(m, x);
end
end

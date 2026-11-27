function x0 = FindBesselJZero(m, n)
% FindBesselJZero  Returns the n-th positive root of the Bessel function
%   of the first kind, J_m(x) = 0. Needed for TM_mn modes of the circular
%   waveguide (kc = x0/a) and for the fiber LP eigenvalue search.

scanX = 0.01:0.01:(30 + 5*n + 3*m);
f = besselj(m, scanX);
signChanges = find(f(1:end-1) .* f(2:end) < 0);

if numel(signChanges) < n
    error('FindBesselJZero:notFound', ...
        'Could not find %d roots of J_%d in the scanned range.', n, m);
end

idx = signChanges(n);
bracket = [scanX(idx), scanX(idx+1)];
x0 = fzero(@(x) besselj(m, x), bracket);
end

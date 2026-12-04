function [inv] = inv_p(a,p)
[~, inv_a, ~] = gcd(a, p);
inv = mod(inv_a, p);
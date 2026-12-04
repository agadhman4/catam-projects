% Compute the gcd(f,X^p^r - X) for the main function, this uses the
% power_mod repeated squaring function.

function [factor] = degree_r_factors(f,degree,p)
poly_x = DocPolynom([1 0]);
N = p^(degree);
reduced = power_mod_poly(poly_x,f,N,p);

factor = gcd_poly(f, reduced - poly_x,p);
end
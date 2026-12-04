% Checks irred over F_p

function [bool] = check_sep(f,p)
bool = 0;
coeffs = double(f);
m = length(coeffs) - 1;
der_coeffs = mod(coeffs(1:m) .* (m:-1:1), p);
der_f = DocPolynom(der_coeffs);
g = gcd_poly(f,der_f,p);
if deg_poly(g) == 0
    bool = 1;
end
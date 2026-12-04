% Given a,b polys over F_p, computes their gcd with convention that it is
% monic
function [gcd] = gcd_poly(a,b,p)
a = DocPolynom(mod(a.coef,p));
b = DocPolynom(mod(b.coef,p));
if deg_poly(a) < deg_poly(b)
    temp = a;
    a = b;
    b = temp;
end
rem_old = a;
rem_new = b;

while any(rem_new.coef)
    [~,rem] = div_w_remainder(rem_old,rem_new,p);
    rem_old = rem_new;
    rem_new = rem;
end
l_coeff = rem_old.coef(1);
gcd = inv_p(l_coeff,p)*rem_old;

end

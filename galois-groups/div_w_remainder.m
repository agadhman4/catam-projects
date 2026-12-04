% Given polynomials a and b divides a by b in F_p and outputs remainder
function [quotient,rem] = div_w_remainder(a,b,p)
coeffs_a = mod(double(a),p);
coeffs_b = mod(double(b),p);
a = DocPolynom(coeffs_a);
b = DocPolynom(coeffs_b);
quotient = DocPolynom([0]);
deg1 = deg_poly(a);
deg2 = deg_poly(b);
if deg1 < deg2
    rem = a;
    return
end
while deg1 >= deg2
    leading_coeff_b = b.coef(1);
    leading_coeff_a = a.coef(1);
    temp = DocPolynom([1,zeros(1,deg1-deg2)]);
    a = a - leading_coeff_a*inv_p(leading_coeff_b,p)*b*temp;
    quotient = quotient + leading_coeff_a*inv_p(leading_coeff_b,p)*temp;
    
    c = mod(a.coef, p);
    k = find(c, 1);
    if isempty(k)
        a = DocPolynom(0);
    else
        a = DocPolynom(c(k:end));
    end

    c_q = mod(quotient.coef, p);
    k_q = find(c_q, 1);
    if isempty(k_q)
        quotient = DocPolynom(0);
    else
        quotient = DocPolynom(c_q(k_q:end));
    end
    
    deg1 = deg_poly(a);
end
rem = a;
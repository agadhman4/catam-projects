% Computes decomposition group of a polynomial over F_p provided it exists
% Returns the cycle type of the generator
function [cycle_type,order] = compute_decom(f,p)
cycle_type = [];
order = 1;
if check_sep(f,p) == 0
    disp('Decomposition group not defined')
    return
end

r = 1;
while deg_poly(f) > 0
    new_factor = degree_r_factors(f,r,p);
    new_n_r = deg_poly(new_factor)/r;
    cycle_type(end+1) = new_n_r;
    if new_n_r > 0
        order = lcm(order,r);
    end
    [f,~] = div_w_remainder(f,new_factor,p);
    r = r+1;

end
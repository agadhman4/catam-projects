% Compute the remainder of f^N divided by g when N is large. This will be
% useful for the main decomp calculator

function [pow] = power_mod_poly(f,g,N,p)
pow = DocPolynom([1]);

[~,f] = div_w_remainder(f,g,p);

while N > 0 

    if mod(N,2) == 1
        pow = pow*f;
        [~,pow] = div_w_remainder(pow,g,p);
    end

    f = f*f;
    [~,f] = div_w_remainder(f,g,p);
    N = floor(N/2);

end

end
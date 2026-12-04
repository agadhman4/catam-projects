function d = deg_poly(p)
    c = double(p);
    k = find(c, 1);
    if isempty(k)
        d = -Inf;
    else
        d = length(c) - k;
    end
end
% Program for question 8 to compute the order of a permutation group G
% given a list of generators (variant with no displaying)

function [order] = compute_order_variant(perms)
[~,n] = size(perms);
if isempty(perms) || all(all(perms == 1:n))
    order = 1;
    return;
end
array = stripq3(perms);
reduced_gens = vertcat(array{:});
[~,n] = size(reduced_gens);
alpha = -1;

for i = 1:n
    if any(reduced_gens(:, i) ~= i)
            alpha = i;
            break;
    end
end


if alpha == -1 
    order = 1;
    return
end

% Now we have a non trivial orbit so calculate size of orbit
[orbit, ~] = orbit_generator(reduced_gens,alpha);
orbit_size = length(orbit);
new = stab_generator(alpha,reduced_gens);
perms = vertcat(new{:});
stab_order = compute_order_variant(perms);

order = orbit_size*stab_order;

end
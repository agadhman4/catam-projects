% Program for question 8 to compute the order of a permutation group G
% given a list of generators

function [order] = compute_order(perms)
[k_initial,n] = size(perms);
if isempty(perms) || all(all(perms == 1:n))
    order = 1;
    return;
end
array = stripq3(perms);
reduced_gens = vertcat(array{:});
[k_final,n] = size(reduced_gens);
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
stab_order = compute_order(perms);

order = orbit_size*stab_order;

fprintf('Stabilizer of %d: Order %-6d | Generators: %d -> %d | Orbit Size: %d\n', ...
            alpha, stab_order, k_initial, k_final, orbit_size);

end
% Program for question 7 to compute a generating set for the stabiliser of
% an element

function [array] = stab_generator(alpha, perms)
[orbit, witnesses] = orbit_generator(perms, alpha);
gens = {};
[k, ~] = size(perms);
m = length(orbit);
n = length(witnesses{1});
lookup = cell(1, n);

for i = 1:numel(witnesses)
    w = witnesses{i};
    lookup{w(alpha)} = w; 
end

for i = 1:k
    for j = 1:m
        curr_y = perms(i,:);
        curr_t = witnesses{j};
        g = prod_perm(curr_y,curr_t);
        im_alpha = g(alpha);
        curr_phi = lookup{im_alpha};
        curr = prod_perm(inverseperm(curr_phi),g);
        gens{end+1} = curr;
    end
end
gens = vertcat(gens{:});
array = stripq3(gens);

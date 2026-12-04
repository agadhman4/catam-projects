% Function to run the Stripping algorithm for question 3
function[array] = stripq3(perms)

[k,n] = size(perms);
array = cell(n,n);

for j = 1:k
    curr_perm = perms(j,:);
    for t = 1:n
        if curr_perm(t) ~= t && isempty(array{t,curr_perm(t)})
            array{t,curr_perm(t)} = curr_perm;
            break;
    
        elseif curr_perm(t) ~= t
            curr_perm = prod_perm(inverseperm(array{t,curr_perm(t)}),curr_perm);
        end
    end
end
end
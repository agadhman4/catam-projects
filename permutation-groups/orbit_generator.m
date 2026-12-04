% Algorithm to compute orbit with witness. Iteratively apply generators,
% our stopping criterion is obtaining no new elements under a round of
% applying generators
function[orbit, witnesses] = orbit_generator(perms,alpha)
[k,n] = size(perms);
orbit = [alpha];

witnesses = {1:n};
seen = false(1,n);
seen(alpha) = true;
head = 1;
while head <= length(orbit)

    beta = orbit(head);
    w_beta = witnesses{head};

    for i = 1:k
        curr_perm = perms(i,:);
        gamma = curr_perm(beta);

        if ~seen(gamma)
            seen(gamma) = true;
            orbit(end+1) = gamma;

            w_gamma = prod_perm(curr_perm,w_beta);

            witnesses{end+1} = w_gamma;

        end
    end
    head = head + 1;
end
end


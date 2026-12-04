% Script to generate random permutations using MATLAB's randi

function[x] = random_perm(n)
x = 1:n;
for i = n:-1:2
    j = randi(i);
    temp = x(i);
    x(i) = x(j);
    x(j) = temp;
end
end


    
function[pi_3] = prod_perm(pi_1,pi_2)
n = length(pi_1);
m = length(pi_2);
pi_3 = zeros(1,n);
if n ~= m
    disp('Error')
end

for j = 1:n
    pi_3(j) = pi_1(pi_2(j));

end
end
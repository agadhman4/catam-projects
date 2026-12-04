function [inv] = inverseperm(perm)
n = length(perm);
inv = zeros(1,n);
for i =  1:n
    inv(perm(i)) = i;
end
end
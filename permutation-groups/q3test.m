% Test cases: S3 (extra perms added), S4 , S5 (generators)
tests = {
    [1 2 3; 2 1 3; 1 3 2; 3 2 1; 2 3 1; 3 1 2],
    [2 1 3 4; 1 3 2 4; 1 2 4 3; 1 2 3 4],
    [2 1 3 4 5; 2 3 4 5 1]
};

for k = 1:length(tests)
    gens = tests{k};
    disp('Input:')
    disp(gens)
    
    A = stripq3(gens);
    
    disp('Output:')
    [n, ~] = size(A);
    for i = 1:n
        for j = 1:n
            if ~isempty(A{i,j})
                disp(['A{' num2str(i) ',' num2str(j) '} = ' mat2str(A{i,j})])
            end
        end
    end
    disp(' ')
end
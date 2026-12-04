% Script for Q8
data = readtable("II-10-9-2023football.csv");
Y_raw = data{:, 2:end}; 
Y = Y_raw(2:end, :);

sigma0 = 10; alpha0 = 1e-5; beta0 = 1e-3; mu0 = 60; tau0 = 20;
[K, ~] = size(Y);

N = 500;
M = 100;
total_iters = N + M;
start_vals = [10, 60, 110]; 
labels = {'Low', 'Mean', 'High'};

means_no_M = zeros(3,1);
means_with_M = zeros(3,1);

figure;
k = 1; 

for c = 1:3
    theta = start_vals(c);
    mu = theta * ones(K, 1);
    sigma2 = (beta0/alpha0) * ones(K, 1);
    
    theta_samp = zeros(total_iters, 1);
    
    for i = 1:total_iters
        [mu, sigma2, theta] = gibbsupdate(mu, sigma2, theta);
        theta_samp(i) = theta; 
    end
    
    samp_no_M = theta_samp(1:N);       
    samp_with_M  = theta_samp(M+1:end);   
    
    means_no_M(c) = mean(samp_no_M);
    means_with_M(c) = mean(samp_with_M);
    
    subplot(3, 2, k); k = k + 1;
    histogram(samp_no_M, 30, 'FaceColor', 'r');
    title([labels{c} ' (No M)']);
    xline(mean(samp_no_M), 'k--');
    xlim([0 120]);
   
    subplot(3, 2, k); k = k + 1;
    histogram(samp_with_M, 30, 'FaceColor', 'b');
    title([labels{c} ' (With M)']);
    xline(mean(samp_with_M), 'k--');
    xlim([0 120]);
end

disp('      Start      No M         With M')
results = [start_vals', means_no_M, means_with_M];
disp(results)
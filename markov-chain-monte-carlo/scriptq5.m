% Script for q5 calcluating the posterior probability Man Utd does better
% than average

data = readtable("II-10-9-2023football.csv");
Y_raw = data{:, 2:end}; 
Y = Y_raw(2:end, :);

sigma0 = 10; alpha0 = 1e-5; beta0 = 1e-3; mu0 = 60; tau0 = 20;

theta = mu0;                
mu = mu0*ones(14,1);            
sigma2 = (beta0/alpha0)*ones(14,1);       

clear gibbsupdate

N = 1000;
[K, ~] = size(Y);

theta_samp = zeros(N,1);
mu_samp = zeros(N,K);
sigma2_samp = zeros(N,K);
count = 0;

for i = 1:N
    [mu, sigma2, theta] = gibbsupdate(mu, sigma2, theta);

    theta_samp(i)   = theta;
    mu_samp(i,:)    = mu.';
    sigma2_samp(i,:) = sigma2.';

    if mu(10) > theta
        count = count + 1;
    end
end

posterior_prob = count/N;

posterior_prob
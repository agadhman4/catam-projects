% Script to run Gibbs update rule for Q3 and Q4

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

for i = 1:N
    [mu, sigma2, theta] = gibbsupdate(mu, sigma2, theta);
    theta_samp(i) = theta;
    mu_samp(i,:) = mu';
    sigma2_samp(i,:) = sigma2';
end

theta_mean = mean(theta_samp);
mu_mean = mean(mu_samp,1)';
sigma2_mean = mean(sigma2_samp,1)';

theta_mean
mu_mean
sigma2_mean

figure;
histogram(theta_samp, 40, 'Normalization','pdf');

xlabel('\theta','FontSize',14);
ylabel('Density','FontSize',14);
title('Posterior distribution of \theta','FontSize',16);

xline(theta_mean,'--','LineWidth',1.2);

set(gca,'FontSize',12);   

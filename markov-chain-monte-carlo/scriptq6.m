% Script for question 6 to see variance decay for Man U with R = 10
% independent runs

data = readtable("II-10-9-2023football.csv");
Y_raw = data{:, 2:end}; 
Y = Y_raw(2:end, :);

sigma0 = 10; alpha0 = 1e-5; beta0 = 1e-3; mu0 = 60; tau0 = 20;

clear gibbsupdate
R = 50;
N_vals = [100,150,200,250,300,350,400,450,500];
[K, ~] = size(Y);
k = 10;
var_means = zeros(5,1);
var_probs = zeros(5,1);
for j = 1:length(N_vals)
    N = N_vals(j);
    theta_samp = zeros(N,R);
    mu_samp    = zeros(N,R);
    samp_means = zeros(R,1);
    samp_probs = zeros(R,1);

    for r = 1:R
        theta  = mu0;
        mu     = mu0*ones(K,1);
        sigma2 = (beta0/alpha0)*ones(K,1);
        count = 0;

        for i = 1:N
            [mu, sigma2, theta] = gibbsupdate(mu, sigma2, theta);
            theta_samp(i,r) = theta;
            mu_samp(i,r)    = mu(k);   % Man U
            if mu_samp(i,r) > theta
                count = count + 1;
            end
        end

        samp_means(r) = mean(mu_samp(:,r));
        samp_probs(r) = count / N;
    end
    var_means(j) = var(samp_means);
    var_probs(j) = var(samp_probs);
end

figure;

subplot(1,2,1);
plot(N_vals, var_means, '-o','LineWidth',1.5,'MarkerSize',6);
grid on;
xlabel('N','FontSize',12);
ylabel('Var(\mu_k estimate)','FontSize',12);
title('Variance decay: sample means','FontSize',14);
set(gca,'FontSize',12);

subplot(1,2,2);
plot(N_vals, var_probs, '-o','LineWidth',1.5,'MarkerSize',6);
grid on;
xlabel('N','FontSize',12);
ylabel('Var(P(\mu_k>\theta))','FontSize',12);
title('Variance decay: posterior prob','FontSize',14);
set(gca,'FontSize',12);

sgtitle('Variance decay vs sample size','FontSize',16);

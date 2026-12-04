% Script introducing burn-in period for Q7

M_vals = [10, 50, 100, 200];   % burn-in values
N = 500;                      
R = 20;

data = readtable("II-10-9-2023football.csv");
Y_raw = data{:, 2:end};
Y = Y_raw(2:end, :);

sigma0 = 10; alpha0 = 1e-5; beta0 = 1e-3; mu0 = 60; tau0 = 20;

clear gibbsupdate
[K, ~] = size(Y);
k = 10;                       % Man U index

var_means = zeros(length(M_vals),1);
var_probs = zeros(length(M_vals),1);

for j = 1:length(M_vals)
    M = M_vals(j);

    samp_means = zeros(R,1);
    samp_probs = zeros(R,1);

    for r = 1:R
        theta  = mu0;
        mu     = mu0*ones(K,1);
        sigma2 = (beta0/alpha0)*ones(K,1);

        mu_keep    = zeros(N,1);
        theta_keep = zeros(N,1);
        count = 0;

        % run chain for M + N iterations
        for i = 1:(M+N)
            [mu, sigma2, theta] = gibbsupdate(mu, sigma2, theta);

            if i > M
                idx = i - M;
                mu_keep(idx)    = mu(k);
                theta_keep(idx) = theta;

                if mu(k) > theta
                    count = count + 1;
                end
            end
        end

        samp_means(r) = mean(mu_keep);
        samp_probs(r) = count / N;
    end

    var_means(j) = var(samp_means);
    var_probs(j) = var(samp_probs);
end
figure;

subplot(1,2,1);
plot(M_vals, var_means, '-o','LineWidth',1.5);
grid on;
xlabel('Burn-in M');
ylabel('Var(\mu_k estimate)');
title('Effect of burn-in on mean estimator');

subplot(1,2,2);
plot(M_vals, var_probs, '-o','LineWidth',1.5);
grid on;
xlabel('Burn-in M');
ylabel('Var(P(\mu_k > \theta))');
title('Effect of burn-in on probability estimator');

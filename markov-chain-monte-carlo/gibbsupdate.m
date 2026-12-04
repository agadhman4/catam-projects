% Implementation of Gibbs Sampler using the update rules for the parameters
% described in the earlier part


function [mu, sigma2, theta] = gibbsupdate(mu, sigma2, theta)

alpha_0 = 1e-5;
sigma_0 = 10;
beta_0  = 1e-3;
mu_0    = 60;
tau_0   = 20;

data = readtable("II-10-9-2023football.csv");
Y_raw = data{:, 2:end}; 
Y = Y_raw(2:end, :);    

[K, T] = size(Y);

newmu = zeros(K,1);
sigma2_inv = zeros(K,1);

% mu update rule
for k = 1:K
    y_k = Y(k,:);
    sum_y = sum(y_k);
    den = T*(sigma2(k)^(-1)) + sigma_0^(-2);
    new_mean = (sigma2(k)^(-1)*sum_y + sigma_0^(-2)*theta) / den;
    newmu(k) = new_mean + 1/sqrt(den)*randn();
end

% theta update rule
sum_mu = sum(newmu);
prec_theta = (K / (sigma_0^2)) + 1/(tau_0^2);
mean_theta = (sum_mu * sigma_0^(-2) + mu_0 * tau_0^(-2)) / prec_theta;
theta = mean_theta + sqrt(1/prec_theta) * randn();

% sigma^2 update rule
for k = 1:K
    y_k = Y(k,:);
    ss_k = sum((y_k - newmu(k)).^2); 
    
    alpha_post = alpha_0 + T/2;
    beta_post  = beta_0 + 0.5 * ss_k;

    sigma2_inv(k) = gamrnd(alpha_post, 1/beta_post);
end

mu = newmu;
sigma2 = sigma2_inv.^(-1);

end
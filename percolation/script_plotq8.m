% Script to plot theta_p vs p
p_vals = linspace(0,1,100);
M = 500;
theta_vals = zeros(1,100); 
max_U = zeros(1, M);
for m = 1:M
    U_array = invasion_process(5000);
    max_U(m) = max(U_array);
end

for j = 1:100
    p = p_vals(j);
    count = sum(max_U < p);
    theta_vals(j) = count / M;
end

figure;
plot(p_vals, theta_vals, 'b-', 'LineWidth', 2);
set(gca, 'FontSize', 12);
xlabel('Probability p', 'FontSize', 14);
ylabel('Density of Infinite Cluster \theta_p', 'FontSize', 14);
title('Estimate of \theta_p vs p', 'FontSize', 16);
grid on;
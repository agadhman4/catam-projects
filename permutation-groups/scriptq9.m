% Script for q9
average_probs = zeros(1,8);
N_vals = [6,8,10,12,14,16,18,20];
for i = 1:8
    n = N_vals(i);
    total = factorial(n)^2;
    indicators = zeros(1,100);
    for j = 1:100
        pi_1 = random_perm(n);
        pi_2 = random_perm(n);
        if compute_order_variant([pi_1;pi_2]) == factorial(n)
        indicators(j) = 1;
        end
    end
     average_probs(i) = mean(indicators);
end
figure;
plot(N_vals, average_probs, '-o', 'LineWidth', 2);
xlabel('N');
ylabel('Average Probability');
title('Probability vs N');
grid on;

set(gca, 'FontSize', 14);
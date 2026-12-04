% Script for q7 to estimate p_c, but now for 3d lattice

N = 100000;
U_array = invasion_process_3d(N);
p_estimates = flip(cummax(flip(U_array))); 
figure;
hold on;
scatter(1:N, U_array, 1, [0.8 0.8 0.8], 'filled'); 
plot(1:N, p_estimates, 'r', 'LineWidth', 1.75); 
ylim([0, 1]);

set(gca, 'FontSize', 12); 
xlabel('Step number (k)', 'FontSize', 14);
ylabel('U', 'FontSize', 14);
title('Estimating p_c via the Invasion Process', 'FontSize', 16);
legend('$U_{e_k}$', 'Tail Max $\hat{p}_k$', 'Interpreter', 'latex', 'Location', 'best', 'FontSize', 14);

hold off;
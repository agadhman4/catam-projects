f = DocPolynom([1 -2 0 5 5]);
P = primes(1000);
all_types = {};

for i = 1:length(P)
    try
        [ct, order] = compute_decom(f, P(i));
        res = format_cell_data(ct, order);
        
        if res(1) == '('
            commas = find(res == ',');
            all_types{end+1} = res(1 : commas(end)-1);
        end
    catch
    end
end

figure;
histogram(categorical(all_types), 'Normalization', 'probability');
title('Cycle Frequencies for f (p < 1000)', 'FontSize', 16);
ylabel('Relative Frequency', 'FontSize', 14);
xlabel('Cycle Type', 'FontSize', 14);
set(gca, 'FontSize', 12);
grid on;
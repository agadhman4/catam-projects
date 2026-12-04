% Program to generate the tables for the script in q3
function generate_table(table_idx, P, poly_names, poly_coeffs)
    fprintf('\\begin{table}[htpb]\n');
    fprintf('\\centering\n');
    fprintf('\\resizebox{\\textwidth}{!}{\n');
    fprintf('\\begin{tabular}{|c|c|c|c|c|}\n');
    fprintf('\\hline\n');
    
    fprintf('$p$ & $%s$ & $%s$ & $%s$ & $%s$ \\\\\n', ...
        poly_names{table_idx, 1}, poly_names{table_idx, 2}, ...
        poly_names{table_idx, 3}, poly_names{table_idx, 4});
    fprintf('\\hline\n');
    
    for p_idx = 1:length(P)
        p = P(p_idx);
        fprintf('%d ', p);
        
        for poly_idx = 1:4
            f = DocPolynom(poly_coeffs{table_idx, poly_idx});
            evalc('[ct, order] = compute_decom(f, p);');
            cell_str = format_cell_data(ct, order);
            fprintf('& %s ', cell_str);
        end
        fprintf('\\\\\n');
    end
    
    fprintf('\\hline\n');
    fprintf('\\end{tabular}\n');
    fprintf('}\n');
    fprintf('\\caption{Decomposition groups (Cycle Type, Order) for polynomials %d to %d}\n', (table_idx-1)*4 + 1, table_idx*4);
    fprintf('\\end{table}\n\n');
end
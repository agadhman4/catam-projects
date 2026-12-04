% Converts compute_decom output to strings for tables
function str = format_cell_data(ct, order)
    if isempty(ct)
        str = 'Undef';
        return;
    end
    
    parts = [];
    for r = 1:length(ct)
        for k = 1:ct(r)
            parts = [parts, r]; 
        end
    end
    
    if isempty(parts)
        ct_str = '-';
    else
        ct_str = sprintf('%d,', parts);
        ct_str(end) = [];
        ct_str = ['(', ct_str, ')'];
    end
    
    str = sprintf('%s, %d', ct_str, order);
end
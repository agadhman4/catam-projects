% Script for q3 to generate the tables
poly_names = {
    'X^2 + X + 41', 'X^3 + 2X + 1', 'X^3 + X^2 - 2X - 1', 'X^4 - 2X^2 + 4';
    'X^4 - X^3 - 4X + 16', 'X^4 - 2X^3 + 5X + 5', 'X^4 + 7X^2 + 6X + 7', 'X^4 + 3X^3 - 6X^2 - 9X + 7';
    'X^5 + 36', 'X^5 - 5X + 3', 'X^5 + X^3 - 3X^2 + 3', 'X^5 - 11X^3 + 22X - 11';
    'X^6 + X + 1', 'X^7 - 2X^6 + 2X + 2', 'X^7 + X^4 - 2X^2 + 8X + 4', 'X^7 + X^5 - 4X^4 - X^3 + 5X + 1'
};

poly_coeffs = {
    [1 1 41], [1 0 2 1], [1 1 -2 -1], [1 0 -2 0 4];
    [1 -1 0 -4 16], [1 -2 0 5 5], [1 0 7 6 7], [1 3 -6 -9 7];
    [1 0 0 0 0 36], [1 0 0 0 -5 3], [1 0 1 -3 0 3], [1 0 -11 0 22 -11];
    [1 0 0 0 0 1 1], [1 -2 0 0 0 0 2 2], [1 0 0 1 0 -2 8 4], [1 0 1 -4 -1 0 5 1]
};

P = primes(97);

%% Table 1 (Polynomials 1 to 4)
table_idx = 1;
generate_table(table_idx, P, poly_names, poly_coeffs);

%% Table 2 (Polynomials 5 to 8)
table_idx = 2;
generate_table(table_idx, P, poly_names, poly_coeffs);

%% Table 3 (Polynomials 9 to 12)
table_idx = 3;
generate_table(table_idx, P, poly_names, poly_coeffs);

%% Table 4 (Polynomials 13 to 16)
table_idx = 4;
generate_table(table_idx, P, poly_names, poly_coeffs);



# The Galois Group of a Polynomial

For primes where a polynomial has separable reduction, the degrees of its irreducible factors give the cycle type of a Frobenius element in its Galois group. I used this to compare candidate groups by looking at the cycle types that appeared across different primes.

`compute_decom.m` computes the cycle type. `scriptq3_table.m` produces the tables in my report, and `histplotq4.m` plots the observed frequencies for the quartic $x^4-2x^3+5x+5$ over primes below 1,000.

The polynomial routines use the MATLAB class `DocPolynom`. The class was not included in my report archive and must be on the MATLAB path to run these scripts.

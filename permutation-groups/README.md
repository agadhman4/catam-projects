# Permutation Groups

I used the orbit–stabiliser theorem to compute the order of a group given its generators. At each step I found an orbit, computed generators for the stabiliser, and stripped out redundant generators before recursing.

Each row of the input is a permutation in one-line notation. From this folder in MATLAB, try `compute_order_variant([2 1 3; 2 3 1])`. The transposition and 3-cycle generate the symmetric group on three letters, of order 6.

`scriptq9.m` uses the same routine to estimate how often two random permutations generate the full symmetric group, using 100 pairs for each even degree from 6 to 20.

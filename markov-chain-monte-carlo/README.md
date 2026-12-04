# Markov Chain Monte Carlo

I fitted a hierarchical model to football data and used a Gibbs sampler to estimate the probability that a team performs better than the league average. I then looked at how much the estimate varies across independent runs and how sensitive it is to burn-in and starting values.

`gibbsupdate.m` performs one sweep of the sampler. `scriptq5.m` estimates the team probability. `scriptq8.m` compares three starting values with and without burn-in.

To run the scripts, put `II-10-9-2023football.csv` in this folder and set it as the current folder in MATLAB. The CSV was not included in my report archive. The sampler uses `gamrnd` from the Statistics and Machine Learning Toolbox.

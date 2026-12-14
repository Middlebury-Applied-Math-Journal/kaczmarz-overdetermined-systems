# The Randomized Kaczmarz Method for Solving Overdetermined Linear Systems

Image reconstruction in Computed Tomography (CT) and digital signal processing relies heavily on solving large-scale overdetermined linear systems. For extremely large and sparse systems present in these applications, direct solvers are often computationally expensive and memory intensive. In contrast, iterative row-action solvers, such as Cyclic Kaczmarz, have exceptionally low memory requirements because they only need to access a single row at a time, making them the favored numerical method for such problems. Researchers have found that coherent matrices with similar consecutive rows can cause convergence slowdowns when using the Cyclic Kaczmarz method because of its sequential selection. This project investigates the Randomized Kaczmarz Method and its variations, evaluating their theoretical convergence, noise-bounded error floors, and computational performance across diverse matrix conditions.

## File Structure

- `README.md` — this file
- `pdf/` — location of the final PDF paper
- `bio/` — location of bio information and image
- `MATLAB/` — folder holding MATLAB files
    - `experiments/` — location of code recreating all results in paper
    - `results/` — location of exported figures
    - `src/` — location of function files
    - `validation/` — location of code validating core algorithm

## MATLAB Software Instructions

The MATLAB files exp1_image_reconstruction under experiments and validate_solvers under validation both require the MATLAB package, Image Processing Toolbox, to run image reconstructions. 

## Attribution and AI Disclosure statement

### AI tool usage

Code: Used Gemini as a learning aid to explore implementation alternatives.\
Figures: Used Gemini to transform hand-drawn diagrams into Tikz diagrams.\
Article: Used Gemini to identify grammatical issues in prose. 

### Existing Repositories and Code Resources

[Randomized-Kaczmarz-Algorithm](https://github.com/LeeeeeLy/Randomized-Kaczmarz-Algorithm/tree/main): Adapted the framework of 'kaczmarz.m' to construct 'myKaczmarz' by modifying the row indexing, stopping criteria, and preprocessing.
	



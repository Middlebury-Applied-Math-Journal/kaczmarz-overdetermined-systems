# The Randomized Kaczmarz Method for Solving Overdetermined Linear Systems

Image reconstruction in Computed Tomography (CT) and digital signal processing relies heavily on solving large-scale overdetermined linear systems. For extremely large and sparse systems present in these applications, direct solvers are often computationally expensive and memory intensive. In contrast, iterative row-action solvers, such as Cyclic Kaczmarz, have exceptionally low memory requirements because they only need to access a single row at a time, making them the favored numerical method for such problems. Researchers have found that coherent matrices with similar consecutive rows can cause convergence slowdowns when using the Cyclic Kaczmarz method because of its sequential selection. This project investigates the Randomized Kaczmarz Method and its variations, evaluating their theoretical convergence, noise-bounded error floors, and computational performance across diverse matrix conditions.

## Required files structure

- `README.md` — this file
- `pdf/` — location for the final PDF paper
- `bio/` — location for your bio information and image


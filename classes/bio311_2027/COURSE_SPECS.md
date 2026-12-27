# Course Specifications

- **course_title:** BIO311: Quantitative Methods
- **audience_level:** intro-non-stem  # Options: intro-non-stem | undergrad-intermediate | grad-applied | grad-methods
- **language:** R
- **preferred_packages:** tidyverse, broom, modelsummary, marginaleffects, glmmTMB
- **dataset_style:** Realistic health science and life science datasets stored in data/ (.csv). Datasets are generated via instructor-written simulation code (not shared with students); only the resulting .csv files are distributed. Specific case study topics/variables/contexts are **not yet finalized** — early chapters should be drafted generically, with placeholder variable names/contexts to be filled in once the two case studies are determined.
- **tone:** Clear, rigorous, and applied; always tie statistical numbers back to real-world interpretation.

## Tooling & Submission Requirements
- Students use **RStudio exclusively** (not Positron, VS Code, or plain R console) for all coursework.
- Students write their work in **Quarto documents (`.qmd`)**, rendered to HTML using RStudio's point-and-click **Render** button (not the `quarto render` CLI).
- Class exercises are submitted as the **rendered `.html` output** of their Quarto document.

## Learning Objectives
- Develop quantitative reasoning in students with limited to no prior experience in quantitative methods.
- Demonstrate a general, repeatable analytical workflow applicable across disciplines.

## Pedagogical Strategy: Twin Case Studies
- Two parallel, semester-long case studies: one in **life science**, one in **health science**.
- Each case study is adapted to its disciplinary learning pathway but builds the **same concepts in parallel**, class by class, so students practice each concept twice (once per domain).
- The two case studies **converge/"join" near the end of the course**, demonstrating how real studies can be multi-disciplinary.

## Topic Sequence
1. Data management in Excel, taught alongside descriptive statistics: mean, mode, median, standard deviation, variance.
2. Introduction to R basics.
3. Comparing means and variances.
4. Linear regression.
5. Generalized Linear Models (GLMs).
- Throughout: introduce **DAGs (Directed Acyclic Graphs)** as an intuitive tool for displaying causal/statistical assumptions.

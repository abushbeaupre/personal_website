# Project Log

A running record of work sessions on the BIO311: Quantitative Methods course material project. Each entry is added at the end of a working session to track progress, decisions, and next steps.

## 2026-12-23
- Set up initial directory structure: `chapters/`, `slides/`, `handouts/`, `exercises/`, `exercises/solutions/`, `data/` (per the layout specified in `SKILLS.md`).
- Reviewed `COURSE_SPECS.md`, `index.qmd`, `_quarto.yaml`, and `SKILLS.md` to understand project scope: a Quarto Book for an intro-non-stem R course, with chapters as the source of truth generating synced slides, handouts, and exercises.
- No chapters authored yet; `_quarto.yaml` only registers `index.qmd`.

**Next steps:** Draft the first chapter (e.g. `chapters/01-introduction.qmd`) and register it in `_quarto.yaml`.

## 2026-12-23 (cont.)
- Established course pedagogy and updated `COURSE_SPECS.md` accordingly:
  - Audience: undergrads with little/no quantitative methods background.
  - Core approach: two parallel, evolving case studies (life science and health), building concept-by-concept, converging near the end of the course to show multi-disciplinary research.
  - Topic sequence: Excel + descriptive stats (mean, mode, median, SD, variance) → R basics → comparing means/variances → linear regression → GLMs, with DAGs introduced throughout as a tool for visualizing assumptions.

**Next steps:** Flesh out the two case study narratives/datasets (life science + health), then draft `chapters/01-introduction.qmd` (or a data-management/Excel chapter) as the first chapter.

## 2026-12-23 (cont. 2)
- Case study topics are still undetermined (to be finalized later).
- All datasets will be generated via instructor-written simulation code; simulation code will **not** be shared with students, only the resulting `.csv` files (to go in `data/`).
- Decision: start drafting early chapters generically (generic variable names/contexts), and backfill specific case-study variable names/contexts once the two case studies are chosen.

**Next steps:** Draft early chapters generically (e.g. data management in Excel + descriptive statistics) without committing to final case study contexts yet.

## 2026-12-23 (cont. 3)
- Course structure: one chapter per class.
- Created placeholder chapters `chapters/02-placeholder.qmd` through `chapters/12-placeholder.qmd` (12 classes total so far, including the pre-existing `chapters/01_course_intro.qmd`).
- Case-study domain alternation pattern (health vs. life science), starting with two Excel-based classes:
  - Class 01: course intro
  - Class 02: health (Excel)
  - Class 03: life science (Excel)
  - Class 04: life science
  - Class 05: health
  - Class 06: health
  - Class 07: life science
  - Class 08: life science
  - Class 09: health
  - Class 10: health
  - Class 11: life science
  - Class 12: life science
  - Pattern after the initial Excel pair: two classes per case study before switching.
- Registered chapters 01–12 in `_quarto.yaml` under `book: chapters:`.

**Next steps:** Fill in each placeholder chapter's specific topic (per the topic sequence in `COURSE_SPECS.md`) and, once case studies are finalized, their variable names/context.

## 2026-12-23 (cont. 4)
- Removed "✍️ Your Notes" and "💻 In-Class Exercise" sections from placeholder chapters 02–12; these student-workspace blocks belong only in `handouts/*.qmd`, not in chapters.
- Added a "Chapter Content Rules" note to `SKILLS.md` codifying this.

**Next steps:** Fill in each placeholder chapter's specific topic, finalize case studies, then begin deriving slides/handouts/exercises per the `SKILLS.md` workflow.

## 2026-12-23 (cont. 5)
- Chapters 04 and 05 topic confirmed as **Introduction to R** (split across the two classes), using example data created inline in R (not yet the final case-study data, since case studies are still TBD).
- Wrote `chapters/04-intro_R_eco.qmd` (life science track, Part 1): console vs. script, R as calculator, objects/assignment, basic data types, vectors & indexing, vectorized operations, functions, `NA` handling, packages/`library()`.
- Wrote `chapters/05-intro_R_health.qmd` (health track, Part 2): data frames, reading `.csv`, inspecting data (`glimpse`, `dim`, `names`), `select()`, `filter()`, `mutate()`, `group_by()` + `summarize()`, the pipe `|>`, common beginner errors.

**Next steps:** Render chapters 04–05 to confirm the R code executes cleanly; continue filling in topics for chapters 06–12 (comparing means/variances, regression, GLMs, DAGs).

## 2026-12-23 (cont. 6)
- New tooling/submission requirements, added to `COURSE_SPECS.md`:
  - Students use **RStudio exclusively** (not Positron/VS Code).
  - Students write exercises as **Quarto (`.qmd`) documents**, rendered to HTML via RStudio's point-and-click **Render** button (not the CLI).
  - Class exercises are **submitted as the rendered `.html` file**.
- Updated `chapters/04-intro_R_eco.qmd` to reference RStudio specifically (removed Positron mention).
- Added a new "Quarto Documents" section to `chapters/05-intro_R_health.qmd` covering: what a `.qmd` file is, code chunks + prose, creating one in RStudio, and the point-and-click Render workflow, plus the HTML submission requirement.

**Next steps:** Render chapters 04–05 to confirm the R code executes cleanly; continue filling in topics for chapters 06–12.

## 2026-12-23 (cont. 7)
- Fixed a stale `_quarto.yaml` chapter list: it still referenced `chapters/04-placeholder.qmd` / `05-placeholder.qmd`, which had since been renamed to `04-intro_R_eco.qmd` / `05-intro_R_health.qmd`.
- Rendered chapters 04 and 05: all R code chunks executed with no errors (13 chunks in ch. 04, 11 chunks in ch. 05).

**Next steps:** Continue filling in topics for chapters 06–12 (comparing means/variances, regression, GLMs, DAGs).

## 2026-12-24
- Converted `chapters/01-course_intro.qmd` from a short welcome blurb into a full **course syllabus**: course info block, description, learning objectives, prerequisites, tools/software, datasets, a full 12-class schedule table (chapter, topic, case-study track), assessment/grading (placeholders), course materials usage, and placeholders for academic integrity / accessibility policies.
- Background rendering issue from the previous session (persistent file locks during `quarto render`) traced to **Dropbox actively syncing this folder** while Quarto writes/deletes `_book`/`.quarto`/`site_libs`. Recommended pausing Dropbox sync before rendering; awaiting confirmation before retrying a clean render.

**Next steps:** Once Dropbox sync is paused, do a clean `quarto render` to confirm the dark theme and sidebar nav display correctly; continue filling in topics/content for chapters 06–12.

## 2026-12-24 (cont.)
- Added the BU logo (`images/BU_symbol.png`) to the top of the syllabus chapter (`chapters/01-course_intro.qmd`).
- Started the Reveal.js slide deck workflow:
  - Created `slides/_slides-theme.scss`: shared theme (black background, white text) to be used by **every** slide deck.
  - Created `slides/01-course_intro-slides.qmd`: first deck, covering the syllabus content (course info, description, objectives, prerequisites/tools, schedule, grading, materials), with Concept Check and Your Turn slides per the `SKILLS.md` workflow.
  - Updated `SKILLS.md`'s slide YAML template to reference `theme: [night, _slides-theme.scss]` and added a "Default Visual Style (Mandatory)" rule so all future decks stay consistent automatically.

**Next steps:** Render `slides/01-course_intro-slides.qmd` to confirm the black/white theme displays correctly (pending Dropbox sync pause); then generate decks for chapters 02–05.

## 2026-12-24 (cont. 2)
- Syllabus chapter was filled in further with real course details: instructor contact (Allen Bush-Beaupré), office hours, class meeting times, prerequisites (BIO208 and PHY101), real grading breakdown (in-class exercises 30%, milestone report 15%, final report 30%, oral presentation 25%), Moodle usage, term project / report description, and full Bishop's University policy text (student conduct, classroom professionalism, mental health, academic misconduct, and a generative AI policy prohibiting AI-generated statistical content).
- Updated `slides/01-course_intro-slides.qmd` to match: added instructor/logistics details to the welcome slide, updated learning objectives split, added Term Project and Moodle slides, replaced placeholder grading table with real weights, and added Classroom Conduct, Mental Health, Academic Integrity, and Generative AI Policy slides.

**Next steps:** Render `slides/01-course_intro-slides.qmd` to confirm the black/white theme displays correctly (pending Dropbox sync pause); then generate decks for chapters 02–05.

## 2026-12-24 (cont. 3)
- Global terminology change: replaced **"ecology" -> "life science"** across all chapters, slides, `COURSE_SPECS.md`, and `SKILLS.md`.
- Filenames still use `eco` (e.g. `chapters/03-summary_statistics_eco.qmd`, `chapters/04-intro_R_eco.qmd`) - not yet renamed; flagged for a follow-up decision.

**Next steps:** Decide whether to rename `*_eco*` files for consistency; render `slides/01-course_intro-slides.qmd` to confirm theme (pending Dropbox sync pause); generate decks for chapters 02-05.

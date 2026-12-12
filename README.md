# R for Public Health: Zero to Hero

A two-day, Carpentries-style introductory R workshop for public health professionals, with live coding, hands-on challenges, real NHANES and WHO data, and no grades.

**Live site:** https://xpf100.github.io/rboot2026/

## What's inside

| Path | Contents |
|---|---|
| `index.qmd` | Home page: about, schedule, learning objectives |
| `setup.qmd` | Software installation instructions for learners |
| `episodes/01–10` | The ten lessons (Day 1: 01–05, Day 2: 06–10) |
| `reference.qmd` | Cheatsheet, glossary, further resources |
| `_instructor-notes.qmd` | Teaching tips, checklist, what to cut if behind (not published; the leading `_` keeps Quarto from rendering it. Rename to `instructor-notes.qmd` and add it back to `_quarto.yml` to republish) |
| `data-raw/make_data.R` | Builds `data/nhanes_adults.csv` from the NHANES package (runs automatically) |
| `.github/workflows/publish.yml` | Renders and deploys the site to GitHub Pages |
| `DESCRIPTION` | R packages needed to build the site (used by GitHub Actions) |

## Publishing on GitHub Pages (one-time setup)

1. Push this folder to the `main` branch of a GitHub repository.
2. In the repo, go to **Settings → Pages → Build and deployment → Source** and choose **GitHub Actions**.
3. Go to the **Actions** tab. The *Render and publish site* workflow runs on every push to `main` (about 5–10 minutes the first time while R packages install). When it's green, your site is live at the URL shown.
4. (Already done) The data download link in Lesson 3 points to https://xpf100.github.io/rboot2026.

## Editing

Edit any `.qmd` file and push. The site rebuilds automatically. To preview locally, open the folder in RStudio and run `quarto preview` in the Terminal (or click **Render** on any page). This needs the packages listed in `DESCRIPTION`.

Customize the workshop dates, location and instructors in `index.qmd`.

## License

Lesson content: [CC BY 4.0](LICENSE.md). NHANES data: public domain (CDC/NCHS).

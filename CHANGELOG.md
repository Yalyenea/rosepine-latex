# Changelog

## 2026-12-28

- Organized the English and Chinese LaTeX and Typst starters into eight families. Added general articles, cheat sheets and CVs.
- Choose a preset when creating a project. Books support `textbook` and `thesis`, articles support `notes`, `report` and `essay`, and CVs offer a job résumé by default or an `academic` CV.
- Replaced the standalone handout starter with `just build handout` in slide projects. Use `just build notes` for A4 pages with writing space.
- Added `just formats` and `just build all` to generated projects. Paper columns, exercise and exam editions, cheat sheet columns and poster orientation now share one source per project.
- Added one-page job and academic CV examples with right-aligned dates and separate fields for organizations. Refreshed the bilingual galleries and expanded `just test` to 58 projects.

## 2026-12-27

- Moved all eight starter previews to the top of each README in a four-column gallery. Each format links to full-size LaTeX and Typst samples in the reader’s language.
- Added standalone English and Chinese Typst projects for all eight formats with `just typst KIND DEST [LANG]`. The paper starter can build both languages together.
- Switched Beamer to a white canvas and added night mode to every LaTeX and Typst starter. Four-up handouts now use landscape A4.
- Updated slide layouts, title pages and math examples. Book and thesis covers wrap long titles, and Chinese chapters use localized labels.
- Added `just install` to check the [BasicTeX manifest](docs/tex-packages.txt) and install missing packages with `tlmgr`.
- Fixed project paths containing spaces or shell variables. English pdfLaTeX entries use an editable English title when the directory name contains Chinese characters.
- Expanded `just test` to cover 34 scaffold combinations. `just previews` and `just previews typst` now use the same generator as new projects.

## 2026-08-14

- `just thesis DEST [zh|en]`: degree thesis (cover, abstract, declaration, bib).
- README previews sit in a two-column table.
- English starters use pdfLaTeX (`lmodern`); Chinese stay on XeLaTeX.
- Public README is English; Chinese lives in `README_zh.md`.
- README documents layout and what to edit in each starter.
- Preview PNGs in `docs/previews/` (`just previews`).
- One theme: factory `rosepine/`. Starters no longer ship a copy; `just book` injects it. Removed `just sync-theme`.
- Compiled sample PDFs live in `build/` (gitignored), not `.tmp/`.
- Paper starter is one layer; `just build` writes `.tmp/` and `build/`.
- `just book` / `paper` / `slide` / `notes` / `handout` / `exercises` / `poster` write to `DEST`.
- `just test`.

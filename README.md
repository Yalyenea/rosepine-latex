# rosepine-latex

[English](README.md) · [中文](README_zh.md)

Eight [Rosé Pine](https://rosepinetheme.com) starters for LaTeX and Typst in English and Chinese. Pick a content preset when creating a project and a layout when building it. Each generated project includes its own theme files and builds independently.

| Book | Paper | Article | Slides |
|:---:|:---:|:---:|:---:|
| <img src="docs/previews/book-en.png" width="190" alt="Book"> | <img src="docs/previews/paper-en.png" width="190" alt="Paper"> | <img src="docs/previews/article-en.png" width="190" alt="Article"> | <img src="docs/previews/slide-en-1.png" width="190" alt="Slides"> |
| [LaTeX](docs/previews/book-en.png) · [Typst](docs/previews/typst-book-en.png) | [LaTeX](docs/previews/paper-en.png) · [Typst](docs/previews/typst-paper-en.png) | [LaTeX](docs/previews/article-en.png) · [Typst](docs/previews/typst-article-en.png) | [LaTeX](docs/previews/slide-en-1.png) · [Typst](docs/previews/typst-slide-en.png) |

| Exer&shy;cises | Cheat sheet | Poster | CV |
|:---:|:---:|:---:|:---:|
| <img src="docs/previews/exercises-en.png" width="190" alt="Exercises"> | <img src="docs/previews/cheatsheet-en.png" width="190" alt="Cheat sheet"> | <img src="docs/previews/poster-en.png" width="190" alt="Poster"> | <img src="docs/previews/cv-en.png" width="190" alt="CV"> |
| [LaTeX](docs/previews/exercises-en.png) · [Typst](docs/previews/typst-exercises-en.png) | [LaTeX](docs/previews/cheatsheet-en.png) · [Typst](docs/previews/typst-cheatsheet-en.png) | [LaTeX](docs/previews/poster-en.png) · [Typst](docs/previews/typst-poster-en.png) | [LaTeX](docs/previews/cv-en.png) · [Typst](docs/previews/typst-cv-en.png) |

## Quick start

Install [`just`](https://github.com/casey/just) and Python 3. Chinese projects also require **STZhongsong** (华文中宋).

```bash
git clone https://github.com/Yalyenea/rosepine-latex.git
cd rosepine-latex
```

### LaTeX

On macOS, install BasicTeX, then run these commands from the repository root. English projects use pdfLaTeX and Chinese projects use XeLaTeX.

```bash
just install
just slide ~/Projects/talk en
cd ~/Projects/talk
just build
```

Open `main.pdf`. Edit the title and author in `main.tex` and write your slides in `frames/`.

`just install` reads the [package and tool list](docs/tex-packages.txt). It checks files with `kpsewhich` and programs on `PATH`, then runs `tlmgr install` for missing packages. It uses `sudo` when the system installation requires administrator access. Install the Chinese font separately. To select a mirror, run `just install https://mirrors.tuna.tsinghua.edu.cn/CTAN/systems/texlive/tlnet`.

### Typst

Install the Typst CLI and start from the repository root. Typst bundles New Computer Modern for Latin text. You can skip `just install`.

```bash
just typst slide ~/Projects/typst-talk en
cd ~/Projects/typst-talk
just build
```

Edit `main.typ` and open `build/main.pdf`. Run `just watch` to rebuild on save.

## Create a project

Run `just KIND DEST [LANG] [PRESET]` from the repository root. Insert `typst` before the kind for Typst projects. Choose a new directory for `DEST`. The default language is `zh`. Use `en` for English. Papers default to `bi`, which creates both entries.

```bash
just book ~/Projects/textbook en textbook
just typst article ~/Projects/lab en report
just exercises ~/Projects/quiz en
just cv ~/Projects/resume en
just typst cv ~/Projects/academic-cv en academic
```

| Starter | Preset | Content | Samples |
|---|---|---|---|
| `book` | `textbook` | Learning goals, examples and chapter exercises | [LaTeX](docs/previews/textbook-en.png) · [Typst](docs/previews/typst-textbook-en.png) |
| `book` | `thesis` | Thesis cover, abstracts and references | [LaTeX](docs/previews/thesis-en.png) · [Typst](docs/previews/typst-thesis-en.png) |
| `article` | `notes` | Lecture notes with theorems and proofs | [LaTeX](docs/previews/notes-en.png) · [Typst](docs/previews/typst-notes-en.png) |
| `article` | `report` | Technical report with metrics and a chart | [LaTeX](docs/previews/report-en.png) · [Typst](docs/previews/typst-report-en.png) |
| `article` | `essay` | Short essay with a pull quote | [LaTeX](docs/previews/essay-en.png) · [Typst](docs/previews/typst-essay-en.png) |
| `cv` | `academic` | Research, publications and teaching | [LaTeX](docs/previews/academic-en.png) · [Typst](docs/previews/typst-academic-en.png) |

Without a preset, `book` creates a standard book, `article` a general article and `cv` a job résumé (`job`). Replace `just thesis`, `just notes` and `just report` with `just book DEST en thesis`, `just article DEST en notes` and `just article DEST en report`. Previously generated projects keep their own commands.

### Edit a CV

The job and academic examples each fit on one A4 page and use fictional details. Start with the name and contact information. In `main.tex`, use `\cventry` for dated entries. In `main.typ`, use `#entry`. Put the date before the title and optionally include the organization. The date prints on the right. Use `\cvdetail` or `#detail` for undated items such as skills and languages.

## Build variants

In a slide project, run `just build handout` for four-up handouts or `just build notes` for lined notes. Both use the same slide source.

Run `just formats` inside a generated project. `just build` creates the default PDF and `just build all` creates all layouts for the current kind. Append `night` to any layout, or use `just build night` and `just build day` for the default.

```bash
just build slide night
just build handout
just build notes
just build all night
```

| Project | Default | Other build options |
|---|---|---|
| `paper` | `single` | `double` for two columns. In a bilingual project, `en` or `zh` builds a single language |
| `slide` | `slide` | `handout` for four slides per landscape A4 sheet, `notes` for portrait A4 with writing space |
| `exercises` | `student` | `solutions` includes answers, `teacher` adds marking guidance, `exam` creates a test, `key` its answer key |
| `cheatsheet` | `3` columns | `2` or `4` columns |
| `poster` | `landscape` | `portrait` |

| Two columns | Four-up | Lined notes | Exam |
|:---:|:---:|:---:|:---:|
| [LaTeX](docs/previews/paper-double-en.png) · [Typst](docs/previews/typst-paper-double-en.png) | [LaTeX](docs/previews/handout-en.png) · [Typst](docs/previews/typst-handout-en.png) | [LaTeX](docs/previews/slide-notes-en.png) · [Typst](docs/previews/typst-slide-notes-en.png) | [LaTeX](docs/previews/exam-en.png) · [Typst](docs/previews/typst-exam-en.png) |

## Files and output

- LaTeX books use `manuscript/main.tex` and `manuscript/chapters.tex`. Output goes to `build/main.pdf`.
- LaTeX papers use `main.tex`, `main_zh.tex` and `refs.bib`. PDFs go to `build/<dir>-en.pdf` or `build/<dir>-zh.pdf`. For Chinese directory names, edit `Project Title` in the English entry.
- Other LaTeX projects use `main.tex` and `main.pdf` at the root. Edit slides, lecture notes and exercises in `frames/`, `lectures/` and `problems/` respectively.
- Typst uses `main.typ` and `build/main.pdf`. Bilingual papers also have `main_zh.typ` and `build/main_zh.pdf`. Run `just watch main_zh` for the Chinese entry.
- Layouts have their own filenames, such as `handout.pdf`, `notes.pdf`, `exam.pdf` and `key.pdf`. The `night` option adds `-night`. To enable night mode in the source, define `\def\RosePineNight{}` before the preamble or set `night: true` in Typst.

| Beamer Light | Beamer Night | Typst Light | Typst Night |
|:---:|:---:|:---:|:---:|
| <img src="docs/previews/slide-en-1.png" width="190" alt="Beamer Light"> | <img src="docs/previews/slide-en-night.png" width="190" alt="Beamer Night"> | <img src="docs/previews/typst-slide-en.png" width="190" alt="Typst Light"> | <img src="docs/previews/typst-slide-en-night.png" width="190" alt="Typst Night"> |

## Develop and verify

Edit shared styles in `rosepine/` and starter content in `starters/`. The generator, `scripts/scaffold.sh`, copies the theme when you create a project. Existing projects stay independent. Compare their `rosepine/` files before upgrading to preserve your customizations.

- Run `just` to list commands. `just test` checks all 58 scaffold combinations without compiling PDFs.
- `just previews` builds the LaTeX gallery in `docs/previews/` using Poppler’s `pdftoppm`. `just previews typst` renders all eight Typst starters and their presets.

[MIT](LICENSE) · [Rosé Pine](https://rosepinetheme.com)

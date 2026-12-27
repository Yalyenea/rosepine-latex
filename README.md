# rosepine-latex

[English](README.md) · [中文](README_zh.md)

Write a book, typeset a paper or prepare a talk with [Rosé Pine](https://rosepinetheme.com). All eight starters support LaTeX and Typst in English and Chinese. Each generated project includes its own theme files and builds independently.

| | Light | Night |
|---|---|---|
| Beamer | ![White title slide](docs/previews/slide-en-1.png) | ![Dark title slide](docs/previews/slide-en-night.png) |
| Typst | ![Light math and callouts](docs/previews/typst-slide-en.png) | ![Dark math and callouts](docs/previews/typst-slide-en-night.png) |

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

## Choose a starter

Run `just KIND DEST [LANG]` for LaTeX or `just typst KIND DEST [LANG]` for Typst. Choose a new directory for `DEST`. Use `en` for English or `zh` for Chinese. The default is `zh` except for `paper`, which defaults to `bi` and creates both language versions.

| Kind | Format | LaTeX source | LaTeX output |
|---|---|---|---|
| `book` | Book | `manuscript/chapters/` | `build/main.pdf` |
| `thesis` | Degree thesis | `manuscript/chapters/` | `build/main.pdf` |
| `paper` | Paper | `inputs/` and `inputs_zh/` | `build/<dir>-en.pdf` and `build/<dir>-zh.pdf` |
| `slide` | 16:9 slides | `frames/` | `main.pdf` |
| `handout` | Four slides per landscape A4 sheet | `frames/` | `main.pdf` |
| `notes` | Lecture notes | `lectures/` | `main.pdf` |
| `exercises` | Problems and solutions | `problems/` | `main.pdf` |
| `poster` | A0 poster | `main.tex` | `main.pdf` |

- **LaTeX books and theses** use `manuscript/main.tex` for the cover and `manuscript/chapters.tex` for the chapter list. Thesis references live in `manuscript/refs.bib`.
- **LaTeX papers** use `main.tex` for English and `main_zh.tex` for Chinese. Both use `refs.bib`. Run `just build` to compile all available entries or `just build-en` and `just build-zh` individually. When the directory name contains Chinese characters, replace `Project Title` in the English entry.
- **Typst projects** use `main.typ` for a single language. Bilingual papers add `main_zh.typ` and `build/main_zh.pdf`. Run `just watch main_zh` to watch the Chinese entry.

## Customize the layout

Slides and body pages default to white. Books and theses keep a warm Dawn cover in light mode. Run `just build` after editing.

| Setting | LaTeX | Typst |
|---|---|---|
| Night mode | Uncomment `\def\RosePineNight{}` before the preamble in the entry file. | Change `night: false` to `night: true` in `style(...)`. |
| Four slides per sheet | Create a `handout` project and reuse the `frames/` directory and frame order from your slides. | Set `handout: true` in `#deck`. |
| Portrait poster | Change `\posterlandscapetrue` to `\posterlandscapefalse` before `\input{preamble}`. | Set `landscape: false` in `#poster`. |

## Develop and verify

Edit shared styles in `rosepine/` and starter content in `starters/`. The generator, `scripts/scaffold.sh`, copies the theme when you create a project. Existing projects stay independent. Compare their `rosepine/` files before upgrading to preserve your customizations.

- Run `just` to list commands. `just test` checks all 34 scaffold combinations without compiling PDFs.
- `just previews` builds the LaTeX gallery in `docs/previews/` using Poppler’s `pdftoppm`. `just previews typst` renders the Typst slides shown above.

<details>
<summary>Browse all eight LaTeX starters in English and Chinese</summary>

| | English | Chinese |
|---|:---:|:---:|
| Book | <img src="docs/previews/book-en.png" width="260" alt="English book"> | <img src="docs/previews/book-zh.png" width="260" alt="Chinese book"> |
| Thesis | <img src="docs/previews/thesis-en.png" width="260" alt="English thesis"> | <img src="docs/previews/thesis-zh.png" width="260" alt="Chinese thesis"> |
| Paper | <img src="docs/previews/paper-en.png" width="260" alt="English paper"> | <img src="docs/previews/paper-zh.png" width="260" alt="Chinese paper"> |
| Slides | <img src="docs/previews/slide-en-1.png" width="260" alt="English slide"> | <img src="docs/previews/slide-zh-1.png" width="260" alt="Chinese slide"> |
| Notes | <img src="docs/previews/notes-en.png" width="260" alt="English notes"> | <img src="docs/previews/notes-zh.png" width="260" alt="Chinese notes"> |
| Handout | <img src="docs/previews/handout-en.png" width="260" alt="English handout"> | <img src="docs/previews/handout-zh.png" width="260" alt="Chinese handout"> |
| Exercises | <img src="docs/previews/exercises-en.png" width="260" alt="English exercises"> | <img src="docs/previews/exercises-zh.png" width="260" alt="Chinese exercises"> |
| Poster | <img src="docs/previews/poster-en.png" width="260" alt="English poster"> | <img src="docs/previews/poster-zh.png" width="260" alt="Chinese poster"> |

</details>

[MIT](LICENSE) · [Rosé Pine](https://rosepinetheme.com)

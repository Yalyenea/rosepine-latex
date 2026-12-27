# rosepine-latex

[English](README.md) · [中文](README_zh.md)

用 [Rosé Pine](https://rosepinetheme.com) 配色写书、排论文或做演示。八类模板均支持 LaTeX 和 Typst，提供中英文示例。生成的项目自带主题，离开这个仓库也能编译。

| 书籍 | 学位论文 | 论文 | 课程笔记 |
|:---:|:---:|:---:|:---:|
| <img src="docs/previews/book-zh.png" width="190" alt="书籍"> | <img src="docs/previews/thesis-zh.png" width="190" alt="学位论文"> | <img src="docs/previews/paper-zh.png" width="190" alt="论文"> | <img src="docs/previews/notes-zh.png" width="190" alt="课程笔记"> |
| [LaTeX](docs/previews/book-zh.png) · [Typst](docs/previews/typst-book-zh.png) | [LaTeX](docs/previews/thesis-zh.png) · [Typst](docs/previews/typst-thesis-zh.png) | [LaTeX](docs/previews/paper-zh.png) · [Typst](docs/previews/typst-paper-zh.png) | [LaTeX](docs/previews/notes-zh.png) · [Typst](docs/previews/typst-notes-zh.png) |

| 习题 | 幻灯片 | 四合一讲义 | 海报 |
|:---:|:---:|:---:|:---:|
| <img src="docs/previews/exercises-zh.png" width="190" alt="习题"> | <img src="docs/previews/slide-zh-1.png" width="190" alt="幻灯片"> | <img src="docs/previews/handout-zh.png" width="190" alt="四合一讲义"> | <img src="docs/previews/poster-zh.png" width="190" alt="海报"> |
| [LaTeX](docs/previews/exercises-zh.png) · [Typst](docs/previews/typst-exercises-zh.png) | [LaTeX](docs/previews/slide-zh-1.png) · [Typst](docs/previews/typst-slide-zh.png) | [LaTeX](docs/previews/handout-zh.png) · [Typst](docs/previews/typst-handout-zh.png) | [LaTeX](docs/previews/poster-zh.png) · [Typst](docs/previews/typst-poster-zh.png) |

## 快速开始

先安装 [`just`](https://github.com/casey/just) 和 Python 3。中文模板还需要华文中宋（`STZhongsong`）。

```bash
git clone https://github.com/Yalyenea/rosepine-latex.git
cd rosepine-latex
```

### LaTeX

macOS 安装 BasicTeX 后，在仓库根目录执行以下命令。英文使用 pdfLaTeX，中文使用 XeLaTeX。

```bash
just install
just slide ~/Projects/talk zh
cd ~/Projects/talk
just build
```

打开 `main.pdf`。在 `main.tex` 中编辑标题和作者，在 `frames/` 中编辑幻灯片。

`just install` 按[宏包和构建工具清单](docs/tex-packages.txt)检查环境，用 `kpsewhich` 查找文件，用 `PATH` 查找程序。缺包时调用 `tlmgr install`，需要写入系统目录时会通过 `sudo` 请求管理员权限。字体需另行安装。可指定镜像，例如运行 `just install https://mirrors.tuna.tsinghua.edu.cn/CTAN/systems/texlive/tlnet`。

### Typst

安装 Typst CLI 后，从仓库根目录开始。Typst 自带 New Computer Modern 西文字体，可以跳过 `just install`。

```bash
just typst slide ~/Projects/typst-talk zh
cd ~/Projects/typst-talk
just build
```

编辑 `main.typ`，打开 `build/main.pdf`。运行 `just watch` 后，每次保存都会重新编译。

## 选择模板

在仓库根目录运行 `just 类型 目标目录 [语言]` 创建 LaTeX 项目，或用 `just typst 类型 目标目录 [语言]` 创建 Typst 项目。目标目录必须尚未创建。语言可选 `zh` 或 `en`，默认中文。`paper` 默认使用 `bi`，同时生成中英文两份论文。

| 类型 | 用途 | LaTeX 正文位置 | LaTeX 输出 |
|---|---|---|---|
| `book` | 书籍 | `manuscript/chapters/` | `build/main.pdf` |
| `thesis` | 学位论文 | `manuscript/chapters/` | `build/main.pdf` |
| `paper` | 论文 | `inputs/`、`inputs_zh/` | `build/<目录名>-en.pdf`、`build/<目录名>-zh.pdf` |
| `slide` | 16∶9 幻灯片 | `frames/` | `main.pdf` |
| `handout` | 横版 A4 四合一讲义 | `frames/` | `main.pdf` |
| `notes` | 课程笔记 | `lectures/` | `main.pdf` |
| `exercises` | 习题与解答 | `problems/` | `main.pdf` |
| `poster` | A0 海报 | `main.tex` | `main.pdf` |

- **书籍和学位论文**　在 `manuscript/main.tex` 填封面，在 `manuscript/chapters.tex` 登记正文章节。学位论文的参考文献在 `manuscript/refs.bib`。
- **LaTeX 论文**　英文入口为 `main.tex`，中文为 `main_zh.tex`，共用 `refs.bib`。`just build` 编译已有入口，也可以用 `just build-en` 或 `just build-zh` 单独编译。目录名含中文时，英文标题暂用 `Project Title`，请在英文入口中修改。
- **Typst 项目**　单语项目统一使用 `main.typ`。双语论文的中文入口为 `main_zh.typ`，输出到 `build/main_zh.pdf`。运行 `just watch main_zh` 可以只监听中文版。

## 调整外观

默认幻灯片和正文使用白底，书籍和学位论文的日间封面保留暖色底。修改后运行 `just build`。

| Beamer 日间 | Beamer 夜间 | Typst 日间 | Typst 夜间 |
|:---:|:---:|:---:|:---:|
| <img src="docs/previews/slide-zh-1.png" width="190" alt="Beamer 日间"> | <img src="docs/previews/slide-zh-night.png" width="190" alt="Beamer 夜间"> | <img src="docs/previews/typst-slide-zh.png" width="190" alt="Typst 日间"> | <img src="docs/previews/typst-slide-zh-night.png" width="190" alt="Typst 夜间"> |

| 设置 | LaTeX | Typst |
|---|---|---|
| 夜间模式 | 在入口文件加载导言区之前，取消 `\def\RosePineNight{}` 这一行的注释 | 将 `style(...)` 中的 `night: false` 改为 `night: true` |
| 四合一讲义 | 用 `just handout` 创建项目，复用幻灯片的 `frames/` 和相应的引入顺序 | 在 `#deck` 中设 `handout: true` |
| 竖版海报 | 在 `\input{preamble}` 前将 `\posterlandscapetrue` 改成 `\posterlandscapefalse` | 在 `#poster` 中设 `landscape: false` |

## 修改主题与验证

仓库的 `rosepine/` 存放共享主题，`starters/` 存放模板。`scripts/scaffold.sh` 在创建项目时复制对应的主题文件。已有项目不会自动更新，升级前请先比对项目中的 `rosepine/`，保留自己的修改。

- `just` 列出命令。`just test` 检查 34 种项目生成组合，无需运行编译器。
- `just previews` 编译 LaTeX 示例并更新 `docs/previews/`，需要 Poppler 的 `pdftoppm`。`just previews typst` 生成八类 Typst 样张。

[MIT](LICENSE) · [Rosé Pine](https://rosepinetheme.com)

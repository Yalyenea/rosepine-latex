# rosepine-latex

[English](README.md) · [中文](README_zh.md)

八类 [Rosé Pine](https://rosepinetheme.com) 核心模板，支持中英文、LaTeX 和 Typst。创建时选择内容预设，编译时选择输出版本。生成的项目自带主题，离开这个仓库也能编译。

| 书籍 | 论文 | 通用文稿 | 幻灯片 |
|:---:|:---:|:---:|:---:|
| <img src="docs/previews/book-zh.png" width="190" alt="书籍"> | <img src="docs/previews/paper-zh.png" width="190" alt="论文"> | <img src="docs/previews/article-zh.png" width="190" alt="通用文稿"> | <img src="docs/previews/slide-zh-1.png" width="190" alt="幻灯片"> |
| [LaTeX](docs/previews/book-zh.png) · [Typst](docs/previews/typst-book-zh.png) | [LaTeX](docs/previews/paper-zh.png) · [Typst](docs/previews/typst-paper-zh.png) | [LaTeX](docs/previews/article-zh.png) · [Typst](docs/previews/typst-article-zh.png) | [LaTeX](docs/previews/slide-zh-1.png) · [Typst](docs/previews/typst-slide-zh.png) |

| 题集 | 速查表 | 海报 | 简历 |
|:---:|:---:|:---:|:---:|
| <img src="docs/previews/exercises-zh.png" width="190" alt="题集"> | <img src="docs/previews/cheatsheet-zh.png" width="190" alt="速查表"> | <img src="docs/previews/poster-zh.png" width="190" alt="海报"> | <img src="docs/previews/cv-zh.png" width="190" alt="简历"> |
| [LaTeX](docs/previews/exercises-zh.png) · [Typst](docs/previews/typst-exercises-zh.png) | [LaTeX](docs/previews/cheatsheet-zh.png) · [Typst](docs/previews/typst-cheatsheet-zh.png) | [LaTeX](docs/previews/poster-zh.png) · [Typst](docs/previews/typst-poster-zh.png) | [LaTeX](docs/previews/cv-zh.png) · [Typst](docs/previews/typst-cv-zh.png) |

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

## 创建项目

在仓库根目录运行 `just 类型 目录 [语言] [预设]`，Typst 项目在类型前加 `typst`。目录必须尚未创建。语言选 `zh` 或 `en`，默认中文。`paper` 默认 `bi`，一份项目同时包含中英文文稿。

```bash
just book ~/Projects/textbook zh textbook
just typst article ~/Projects/lab en report
just exercises ~/Projects/quiz zh
just cv ~/Projects/resume zh
just typst cv ~/Projects/academic-cv zh academic
```

| 核心模板 | 预设 | 示例 | 样张 |
|---|---|---|---|
| `book` | `textbook` | 教材，含学习目标、例题和章末练习 | [LaTeX](docs/previews/textbook-zh.png) · [Typst](docs/previews/typst-textbook-zh.png) |
| `book` | `thesis` | 学位论文，含学位、导师、摘要和参考文献 | [LaTeX](docs/previews/thesis-zh.png) · [Typst](docs/previews/typst-thesis-zh.png) |
| `article` | `notes` | 课程笔记，含定理和证明 | [LaTeX](docs/previews/notes-zh.png) · [Typst](docs/previews/typst-notes-zh.png) |
| `article` | `report` | 技术报告，含指标和图表 | [LaTeX](docs/previews/report-zh.png) · [Typst](docs/previews/typst-report-zh.png) |
| `article` | `essay` | 随笔，含题记和引文 | [LaTeX](docs/previews/essay-zh.png) · [Typst](docs/previews/typst-essay-zh.png) |
| `cv` | `academic` | 学术简历，含研究、发表和教学经历 | [LaTeX](docs/previews/academic-zh.png) · [Typst](docs/previews/typst-academic-zh.png) |

不选预设时，`book` 创建普通书籍，`article` 创建通用文稿，`cv` 创建求职简历（`job`）。以前的 `just thesis`、`just notes` 和 `just report` 分别改用 `just book DEST zh thesis`、`just article DEST zh notes`、`just article DEST zh report`。原有独立工程仍使用自己的命令。

### 编辑简历

求职简历和学术简历的示例各排在一张 A4 纸上，人物和经历均为虚构。请先替换页首的姓名与联系方式。编辑 `main.tex` 中的 `\cventry` 或 `main.typ` 中的 `#entry` 时，日期写在标题之前，排版时自动靠右。单位可省略。技能、语言等不带日期的条目使用 `\cvdetail` 或 `#detail`。

## 编译版本

四合一讲义和留白笔记共用幻灯片源文件。在幻灯片项目中运行 `just build handout` 或 `just build notes` 即可生成。

在生成的项目中运行 `just formats` 查看可选项。`just build` 生成默认版，`just build all` 生成当前模板的所有版式。每种版式都可以在最后加 `night`。只切换主题时用 `just build night` 或 `just build day`。

```bash
just build slide night
just build handout
just build notes
just build all night
```

| 项目 | 默认 | 其他编译选项 |
|---|---|---|
| `paper` | `single` 单栏 | `double` 双栏。双语项目可用 `en` 或 `zh` 单独编译一种语言 |
| `slide` | `slide` 演示 | `handout` 横版 A4 四合一，`notes` 竖版 A4 左侧幻灯片、右侧书写区 |
| `exercises` | `student` 无答案 | `solutions` 含解答，`teacher` 加评分提示，`exam` 试卷，`key` 试卷答案 |
| `cheatsheet` | `3` 栏 | `2` 或 `4` 栏 |
| `poster` | `landscape` 横版 | `portrait` 竖版 |

| 双栏论文 | 四合一 | 留白笔记 | 试卷 |
|:---:|:---:|:---:|:---:|
| [LaTeX](docs/previews/paper-double-zh.png) · [Typst](docs/previews/typst-paper-double-zh.png) | [LaTeX](docs/previews/handout-zh.png) · [Typst](docs/previews/typst-handout-zh.png) | [LaTeX](docs/previews/slide-notes-zh.png) · [Typst](docs/previews/typst-slide-notes-zh.png) | [LaTeX](docs/previews/exam-zh.png) · [Typst](docs/previews/typst-exam-zh.png) |

## 编辑与输出

- LaTeX 书籍在 `manuscript/main.tex` 编辑封面，在 `manuscript/chapters.tex` 登记章节。输出为 `build/main.pdf`。
- LaTeX 论文使用 `main.tex`、`main_zh.tex` 和 `refs.bib`，输出到 `build/<目录名>-en.pdf` 或 `build/<目录名>-zh.pdf`。中文目录下请在英文入口修改 `Project Title`。
- 其他 LaTeX 项目使用根目录的 `main.tex` 和 `main.pdf`。幻灯片、课程笔记和题集分别在 `frames/`、`lectures/` 和 `problems/` 编辑。
- Typst 使用 `main.typ` 和 `build/main.pdf`。双语论文另有 `main_zh.typ` 和 `build/main_zh.pdf`，可用 `just watch main_zh` 监听中文入口。
- 不同版式分别保存，如 `handout.pdf`、`notes.pdf`、`exam.pdf` 和 `key.pdf`。命令行选择夜间时文件名加 `-night`。手动启用夜间可在导言区之前定义 `\def\RosePineNight{}`，或在 Typst 中设置 `night: true`。

| Beamer 日间 | Beamer 夜间 | Typst 日间 | Typst 夜间 |
|:---:|:---:|:---:|:---:|
| <img src="docs/previews/slide-zh-1.png" width="190" alt="Beamer 日间"> | <img src="docs/previews/slide-zh-night.png" width="190" alt="Beamer 夜间"> | <img src="docs/previews/typst-slide-zh.png" width="190" alt="Typst 日间"> | <img src="docs/previews/typst-slide-zh-night.png" width="190" alt="Typst 夜间"> |

## 修改主题与验证

仓库的 `rosepine/` 存放共享主题，`starters/` 存放模板。`scripts/scaffold.sh` 在创建项目时复制对应的主题文件。已有项目不会自动更新，升级前请先比对项目中的 `rosepine/`，保留自己的修改。

- `just` 列出命令。`just test` 检查 58 种项目生成组合，无需运行编译器。
- `just previews` 编译 LaTeX 示例并更新 `docs/previews/`，需要 Poppler 的 `pdftoppm`。`just previews typst` 生成八类 Typst 模板及其预设的样张。

[MIT](LICENSE) · [Rosé Pine](https://rosepinetheme.com)

set shell := ["bash", "-lc"]

scripts := justfile_directory() / "scripts"
scaffold := quote(scripts / "scaffold.sh")

default:
  @just --list

# Install missing BasicTeX packages with tlmgr. Optionally pass a CTAN mirror.
install repository="":
  @bash {{quote(scripts / "install.sh")}} {{quote(repository)}}

# Book presets: textbook, thesis.
[no-cd]
book dest lang="zh" preset="":
  @bash {{scaffold}} book {{quote(dest)}} {{quote(lang)}} latex {{quote(preset)}}

# Single or bilingual paper. Select columns at build time.
[no-cd]
paper dest lang="bi":
  @bash {{scaffold}} paper {{quote(dest)}} {{quote(lang)}}

# Article presets: notes, report, essay.
[no-cd]
article dest lang="zh" preset="":
  @bash {{scaffold}} article {{quote(dest)}} {{quote(lang)}} latex {{quote(preset)}}

# Slide deck with four-up and lined print layouts.
[no-cd]
slide dest lang="zh":
  @bash {{scaffold}} slide {{quote(dest)}} {{quote(lang)}}

# One problem set for homework, exams and answer keys.
[no-cd]
exercises dest lang="zh":
  @bash {{scaffold}} exercises {{quote(dest)}} {{quote(lang)}}

[no-cd]
cheatsheet dest lang="zh":
  @bash {{scaffold}} cheatsheet {{quote(dest)}} {{quote(lang)}}

[no-cd]
poster dest lang="zh":
  @bash {{scaffold}} poster {{quote(dest)}} {{quote(lang)}}

# CV presets: job, academic.
[no-cd]
cv dest lang="zh" preset="job":
  @bash {{scaffold}} cv {{quote(dest)}} {{quote(lang)}} latex {{quote(preset)}}

# Use the same kinds and presets with Typst.
[no-cd]
typst kind dest lang="" preset="":
  @bash {{scaffold}} {{quote(kind)}} {{quote(dest)}} {{quote(lang)}} typst {{quote(preset)}}

# Render the LaTeX or Typst gallery into docs/previews/.
previews engine="latex":
  @bash {{quote(scripts / "previews.sh")}} {{quote(engine)}}

# Check both engines, eight kinds and their presets, and bilingual papers.
test:
  @bash {{quote(scripts / "test.sh")}}

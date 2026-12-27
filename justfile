set shell := ["bash", "-lc"]

scripts := justfile_directory() / "scripts"
scaffold := quote(scripts / "scaffold.sh")

default:
  @just --list

# Install missing BasicTeX packages with tlmgr. Optionally pass a CTAN mirror.
install repository="":
  @bash {{quote(scripts / "install.sh")}} {{quote(repository)}}

# New project at DEST (relative to $PWD, or absolute).
[no-cd]
book dest lang="zh":
  @bash {{scaffold}} book {{quote(dest)}} {{quote(lang)}}

[no-cd]
thesis dest lang="zh":
  @bash {{scaffold}} thesis {{quote(dest)}} {{quote(lang)}}

[no-cd]
paper dest lang="bi":
  @bash {{scaffold}} paper {{quote(dest)}} {{quote(lang)}}

[no-cd]
slide dest lang="zh":
  @bash {{scaffold}} slide {{quote(dest)}} {{quote(lang)}}

[no-cd]
notes dest lang="zh":
  @bash {{scaffold}} notes {{quote(dest)}} {{quote(lang)}}

[no-cd]
handout dest lang="zh":
  @bash {{scaffold}} handout {{quote(dest)}} {{quote(lang)}}

[no-cd]
exercises dest lang="zh":
  @bash {{scaffold}} exercises {{quote(dest)}} {{quote(lang)}}

[no-cd]
poster dest lang="zh":
  @bash {{scaffold}} poster {{quote(dest)}} {{quote(lang)}}

# Typst project of the same kind. Language defaults match the LaTeX starters.
[no-cd]
typst kind dest lang="":
  @bash {{scaffold}} {{quote(kind)}} {{quote(dest)}} {{quote(lang)}} typst

# Render the LaTeX gallery or Typst slides into docs/previews/.
previews engine="latex":
  @bash {{quote(scripts / "previews.sh")}} {{quote(engine)}}

# Check both engines, all eight kinds, and bilingual papers.
test:
  @bash {{quote(scripts / "test.sh")}}

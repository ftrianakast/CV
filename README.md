# CV

Multi-language Curriculum Vitae for Felipe Triana Castañeda

## Available Languages

- **English** (`english/cv.tex`)
- **Spanish** (`español/cv.tex`)
- **German** (`deutsch/cv.tex`)

## Requirements

- MacTeX (full TeX Live distribution) or BasicTeX
- XeLaTeX compiler

## Installation

Install MacTeX via Homebrew:

```bash
brew install --cask mactex
```

After installation, update your PATH:

```bash
eval "$(/usr/libexec/path_helper)"
```

Or add to your `~/.zshrc`:

```bash
export PATH="/Library/TeX/texbin:$PATH"
```

## Generating PDFs

### Compile all versions at once

```bash
./build.sh
```

### Compile a single version

```bash
# English
cd english && xelatex cv.tex

# Spanish
cd español && xelatex cv.tex

# German
cd deutsch && xelatex cv.tex
```

### Using full path (if PATH not configured)

```bash
cd english && /Library/TeX/texbin/xelatex cv.tex
```

## Structure

Each language directory contains:
- `cv.tex` - Main CV document
- `resume.cls` - LaTeX class file with formatting (identical in all three folders)
- `cv.pdf` - Generated PDF output

`fonts/` holds static instances of Fraunces, Inter and Macondo (SIL Open Font License, see `OFL-*.txt`), the same typefaces as ftrianakast.github.io.

## Features

- Matches the look of ftrianakast.github.io: Fraunces + Inter, warm greys and one terracotta accent, FT monogram
- Editorial layout: numbered section labels on the left, content on the right, hairline separators
- A4 paper
- Improved page break handling to prevent sections from being cut off
- Consistent formatting across all languages
- ATS-friendly format

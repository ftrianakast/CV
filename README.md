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

### Compile all versions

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
- `resume.cls` - LaTeX class file with formatting
- `cv.pdf` - Generated PDF output

## Features

- Clean, minimalist black and white design
- Improved page break handling to prevent sections from being cut off
- Consistent formatting across all languages
- ATS-friendly format

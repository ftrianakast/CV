%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Felipe Triana Castañeda — CV class
%
% Styled to match ftrianakast.github.io: warm paper tones, Fraunces for
% display type, Inter for text, one terracotta accent, editorial rows
% (label on the left, content on the right) separated by hairlines.
%
% Compile with XeLaTeX. Fonts are loaded from ../fonts (SIL OFL 1.1).
%
% Based on the "Medium Length Professional CV" class by Trey Hunner
% (http://www.LaTeXTemplates.com). Copying and distribution of this file,
% with or without modification, are permitted in any medium without
% royalty provided the copyright notice and this notice are preserved.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\ProvidesClass{resume}[2026/12/01 v4.0 Site-matched resume class]

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass[10pt]{article}

%----------------------------------------------------------------------------------------
%	PACKAGES
%----------------------------------------------------------------------------------------

\RequirePackage[parfill]{parskip}
\RequirePackage{array}
\RequirePackage{ifthen}
\RequirePackage{needspace}
\RequirePackage[dvipsnames]{xcolor}
\RequirePackage{fontspec}
\RequirePackage{ragged2e}
\RequirePackage[a4paper, top=15mm, bottom=18mm, footskip=8mm, left=17mm, right=17mm]{geometry}

\setlength{\emergencystretch}{2.5em} % Avoid overfull lines, especially without hyphenation patterns
\tolerance=800

%----------------------------------------------------------------------------------------
%	COLORS (same tokens as the website)
%----------------------------------------------------------------------------------------

\definecolor{ink}{HTML}{161514}
\definecolor{muted}{HTML}{6B665E}
\definecolor{clay}{HTML}{9A4A24}
\definecolor{line}{HTML}{E4DED3}
\definecolor{dash}{HTML}{C8C0B2}
\definecolor{body}{HTML}{3A3632}

%----------------------------------------------------------------------------------------
%	FONTS
%----------------------------------------------------------------------------------------

\defaultfontfeatures{Ligatures=TeX}

\setmainfont{Inter-Regular.ttf}[
	Path = ../fonts/,
	BoldFont = Inter-Medium.ttf,
	ItalicFont = Inter-Italic.ttf,
	BoldItalicFont = Inter-SemiBold.ttf,
	Scale = 0.94,
]
\setsansfont{Inter-Regular.ttf}[Path = ../fonts/, BoldFont = Inter-SemiBold.ttf, ItalicFont = Inter-Italic.ttf, Scale = 0.94]

\newfontfamily\displayfont{Fraunces-Regular.ttf}[Path = ../fonts/, ItalicFont = Fraunces-LightItalic.ttf]
\newfontfamily\serifitalic{Fraunces-Italic.ttf}[Path = ../fonts/]
\newfontfamily\mediumfont{Inter-Medium.ttf}[Path = ../fonts/, Scale = 0.94]
\newfontfamily\labelfont{Inter-Medium.ttf}[Path = ../fonts/, Scale = 0.94, LetterSpace = 12]
\newfontfamily\monogramfont{Macondo-Regular.ttf}[Path = ../fonts/]

\AtBeginDocument{\color{body}\RaggedRight}

% Bold and emphasis as used throughout the content files
\renewcommand{\bf}{\displayfont\fontsize{11}{13}\selectfont\color{ink}}
\renewcommand{\em}{\normalfont\small\color{muted}}

% Links: terracotta text
\newcommand{\weblink}[2]{\href{#1}{\textcolor{clay}{#2}}}

%----------------------------------------------------------------------------------------
%	HEADER: NAME, ROLE, CONTACT
%----------------------------------------------------------------------------------------

\def\@name{}
\def\@nameaccent{}
\def\@role{}
\newcommand{\name}[1]{\def\@name{#1}}
\newcommand{\nameaccent}[1]{\def\@nameaccent{#1}}
\newcommand{\role}[1]{\def\@role{#1}}

\newcommand{\addressSep}{\hspace{0.55em}{\color{dash}\textbullet}\hspace{0.55em}}
% Separator for inline lists: never breaks before the dot, may break after it
\newcommand{\interestsep}{\unskip\nobreak\hspace{0.55em}{\color{dash}\textbullet}\hspace{0.55em plus 0.2em}\penalty0\relax}

\let\@addressone\relax
\let\@addresstwo\relax
\let\@addressthree\relax
\newcommand{\address}[1]{%
	\@ifundefined{@addressone}{\def\@addressone{#1}}{%
		\@ifundefined{@addresstwo}{\def\@addresstwo{#1}}{\def\@addressthree{#1}}}%
}

\newcommand{\printaddress}[1]{%
	\begingroup
		\def\\{\par}%
		#1\par
	\endgroup
}

\newcommand{\printheader}{%
	\noindent
	\begin{minipage}[b]{0.66\textwidth}
		{\displayfont\fontsize{31}{33}\selectfont\color{ink}\@name\ifx\@nameaccent\empty\else\ {\itshape\color{clay}\@nameaccent}\fi}\par
		\vspace{8pt}
		\ifx\@role\empty\else{\mediumfont\small\color{ink}\@role}\par\fi
	\end{minipage}%
	\hfill
	\begin{minipage}[b]{0.32\textwidth}
		\RaggedLeft\footnotesize\color{muted}\linespread{1.25}\selectfont
		\@ifundefined{@addressone}{}{\printaddress{\@addressone}}%
		\@ifundefined{@addresstwo}{}{\printaddress{\@addresstwo}}%
		\@ifundefined{@addressthree}{}{\printaddress{\@addressthree}}%
	\end{minipage}
	\par\vspace{12pt}%
}

%----------------------------------------------------------------------------------------
%	FOOTER: small monogram, name and page number
%----------------------------------------------------------------------------------------

\RequirePackage{lastpage}
\def\ps@cvfooter{%
	\let\@oddhead\@empty\let\@evenhead\@empty
	\def\@oddfoot{\footnotesize\color{muted}%
		{\monogramfont\color{clay}FT}\hspace{0.6em}\@name\ifx\@nameaccent\empty\else\ \@nameaccent\fi
		\hfill{\addfontfeatures{Numbers=Monospaced}\thepage\,/\,\pageref*{LastPage}}}%
	\let\@evenfoot\@oddfoot
}
\pagestyle{cvfooter}

\let\ori@document=\document
\renewcommand{\document}{%
	\ori@document
	\printheader
}

%----------------------------------------------------------------------------------------
%	SECTIONS: editorial rows (label | content) separated by hairlines
%----------------------------------------------------------------------------------------

\newlength{\labelcolumn}
\setlength{\labelcolumn}{3.2cm}
\newcounter{rsection}

\newcommand{\sectionlabel}[1]{%
	\smash{\parbox[t]{\dimexpr\labelcolumn-0.4cm\relax}{\raggedright
		\labelfont\fontsize{7.2}{9.5}\selectfont
		{\color{clay}\ifnum\value{rsection}<10 0\fi\arabic{rsection}}\hspace{0.5em}{\color{muted}\MakeUppercase{#1}}}}%
}

\newenvironment{rSection}[1]{%
	\stepcounter{rsection}%
	\needspace{5\baselineskip}%
	\par\vspace{6pt}%
	{\color{line}\hrule height 0.5pt}%
	\vspace{9pt}%
	\begin{list}{{\color{dash}---}}{%
		\setlength{\leftmargin}{\labelcolumn}%
		\setlength{\labelwidth}{\dimexpr\labelcolumn-0.4cm\relax}%
		\setlength{\labelsep}{0.4cm}%
		\setlength{\topsep}{0pt}%
		\setlength{\partopsep}{0pt}%
		\setlength{\itemsep}{1.5pt}%
		\setlength{\parsep}{2pt}%
		\renewcommand{\makelabel}[1]{\hfil##1}%
	}
	\item[\sectionlabel{#1}]\RaggedRight%
}{%
	\end{list}%
	\vspace{2pt}%
}

%----------------------------------------------------------------------------------------
%	SUBSECTIONS: roles and projects
%----------------------------------------------------------------------------------------

% {company}{dates}{title}{location}
\newenvironment{rSubsection}[4]{%
	\needspace{4\baselineskip}%
	{\displayfont\fontsize{12}{14}\selectfont\color{ink}#1}\hfill{\small\color{muted}#2}%
	\ifthenelse{\equal{#3}{}}{}{%
		\\[1pt]{\serifitalic\color{muted}#3}\hfill{\small\color{muted}#4}%
	}%
	\nopagebreak
	\begin{list}{{\color{dash}---}}{%
		\setlength{\leftmargin}{1.5em}%
		\setlength{\labelwidth}{1.2em}%
		\setlength{\labelsep}{0.3em}%
		\setlength{\topsep}{3pt}%
		\setlength{\itemsep}{1pt}%
		\setlength{\parsep}{0pt}%
		\renewcommand{\makelabel}[1]{##1\hfil}%
	}
}{%
	\end{list}%
	\vspace{6pt}%
}

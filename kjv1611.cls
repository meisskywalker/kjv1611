\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{kjv1611}[2025/08/27 KJV 1611 Bible Style]

\LoadClass[12pt,a4paper]{book}

% ====================
% Package
% ====================
\RequirePackage{paracol}       % dua kolom dengan margin per kolom
\RequirePackage{fancyhdr}      % header/footer
\RequirePackage{fontspec}      % untuk font KJV style
\RequirePackage{microtype}     % better spacing
\RequirePackage{lettrine}      % drop caps
\RequirePackage{titlesec}      % custom chapter style
\RequirePackage{geometry}      % page layout
\RequirePackage{changepage}    % untuk cek halaman ganjil/genap
\RequirePackage{everypage}
\RequirePackage{graphicx}
\RequirePackage{ifthen}

% ====================
% Layout
% ====================
\geometry{
  top=2cm,
  bottom=2cm,
  inner=3cm,
  outer=3cm,
  headsep=0.8cm,
  marginparwidth=1.75cm,
  marginparsep=0.25cm
}

% ===================
% Font
% ===================
\setmainfont{Alegreya}
\newfontfamily{\initialft}{Goudy Initialen}
\newfontfamily{\summaryft}{Linux Libertine O}
\newfontfamily\symbolfont{Junicode}
\newcommand{\cross}{\textdagger}
\newcommand{\crossstar}{*}
\newcommand{\crossline}{||}

% ====================
% Header/Footer
% ====================
\setlength{\headheight}{15.2pt}
\pagestyle{fancy}
\fancyhf{}
\renewcommand{\headrulewidth}{0pt}
\newcommand{\setpageheader}[3]{%
  \fancyhead[LE,LO]{\bfseries #1}%
  \fancyhead[CE,CO]{\bfseries #2}%
  \fancyhead[RE,RO]{\bfseries #3}%
}
\fancyfoot[C]{\thepage}

% ===================
% Chapter
% ===================

\newcommand{\chapheader}[1]{%
  \begin{center}
    \textbf{CHAP. #1}
  \end{center}
}

% ====================
% Drop cap first verse
% ====================
\newcommand{\firstverse}[3]{%
  \ifstrempty{#3}
    {\lettrine[lines=4]{\initialft #1}{#2}}
    {\lettrine[lines=4]{\initialft #1}{#2}\leavevmode\margref{#3}}
}


% =====================
% Chapter summary
% =====================
\newcommand{\chaptersummary}[1]{%
  \par\smallskip
  \noindent
  {\summaryft #1}%
  \par\medskip
}

% variables
\newboolean{isinright}
\setboolean{isinright}{false}

% ====================
% Margin References
% ====================

\newcommand{\margref}[1]{%
  \ifthenelse{\boolean{isinright}}{%
    \marginpar{\raggedright\footnotesize #1}%
  }{%
    \marginpar[\raggedleft\footnotesize #1]{}%
  }%
}

% ====================
% Chapter title style
% ====================
\titleformat{\chapter}[display]
  {\normalfont\centering\bfseries}
  {}
  {0pt}
  {\Huge}
\titlespacing*{\chapter}{0pt}{0pt}{1cm}

% ===================
% Verse
% ===================
\newcommand{\colverse}[3]{%
  \ifx&#3&%
    \noindent\textbf{#1} #2%
  \else
    \noindent\leavevmode\margref{#3}\textbf{#1} #2%
  \fi
}

\newcommand{\changecolumn}{%
  \ifthenelse{\boolean{isinright}}{
      \switchcolumn[0]
      \setboolean{isinright}{false}
  }{
      \switchcolumn[1]
      \setboolean{isinright}{true}
  }
}

% ====================
% Environment
% ====================
\newenvironment{kjvcolumns}{%
  \begin{paracol}{2}%
  \sloppy
}{%
  \end{paracol}%
}

% A LaTeX template for Thesis submissions to Instituto Politécnico Nacional (IPN)
% José Luis Castro García (https://github.com/JoseLuisC99/IPN-thesis-template)
% Last Revision: September 2023

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ipn}[2023/09/30 IPN thesis submission class]

\LoadClass[12pt, oneside]{book}
% \RequirePackage[utf8]{inputenc}
% --- Codificación / Fuentes ---
\RequirePackage{iftex}

\ifPDFTeX
  % pdfLaTeX: fuente tipo Times (muy similar)
  \RequirePackage[utf8]{inputenc}
  \RequirePackage[T1]{fontenc}
  \RequirePackage{newtxtext}
  \RequirePackage{newtxmath}
\else
  % XeLaTeX o LuaLaTeX: Times New Roman real
  \RequirePackage{fontspec}
  \setmainfont{Times New Roman}
\fi


\RequirePackage{xcolor}
\RequirePackage{geometry}
\RequirePackage[export]{adjustbox}
\RequirePackage{titlesec}

\definecolor{pantone_222_c}{RGB}{108, 29, 69}
\definecolor{escom_blue}{HTML}{003366}
\definecolor{black1}{RGB}{17, 17, 14}
\definecolor{gray1}{RGB}{54, 69, 79}
\geometry{
    a4paper,
    left=3cm,
    right=2cm,
    top=2cm,
    bottom=2cm
}

\def\authordos#1{\def\@authordos{#1}}
\def\schoolname#1{\def\@schoolname{#1}}
\def\degree#1{\def\@degree{#1}}
\def\advisor#1{\def\@advisor{#1}}
\def\coadvisor#1{\def\@coadvisor{#1}}
\def\academicyear#1{\def\@academicyear{#1}}
\coadvisor{}

\renewcommand{\maketitle}{
\begin{titlepage}
    \centering
    \begin{adjustbox}{max width=1.2\linewidth, right}
        \begin{minipage}[c][0.99\textheight][t]{0.13\textwidth}
            \centering
            \includegraphics[width=\linewidth]{img/logo-ipn.png} \\
            \vspace{5mm}
            \hskip1pt
            {\color{escom_blue} \vrule width2pt height0.75\textheight} 
            \hskip1pt
            {\color{escom_blue} \vrule width3pt height0.75\textheight} 
            \hskip1pt
            {\color{escom_blue} \vrule width2pt height0.75\textheight} \\
            \vspace{5mm}
            \centerline{\includegraphics[width=1.3\linewidth]{img/logo-school.png}}
        \end{minipage}
        \begin{minipage}[c][0.99\textheight][t]{0.95\textwidth}
            \centering
	   \vspace{35pt}
            {\fontsize{20}{20}\selectfont\textbf{Instituto Politécnico Nacional\\}}
%            \vspace{10pt}
%            \begin{minipage}[t]{0.1\textwidth}
%            \end{minipage}
%            \hfill
%            \begin{minipage}[t]{0.9\textwidth}
%                {\color{pantone_222_c} \hrule width\textwidth height2.5pt}
%            \end{minipage}
%            \begin{minipage}[t]{0.9\textwidth}
%                {\color{black1} \hrule width\textwidth height2.5pt}
%            \end{minipage}
%            \begin{minipage}[t]{0.1\textwidth}
%            \end{minipage}
            
            \vspace{2pt}
            {\fontsize{16}{16}\selectfont\textbf{\@schoolname\\}}
            \vspace{40pt}
            {\fontsize{20}{20}\selectfont \textbf{ESCOM}\\}
	  \vspace{60pt}
            {\fontsize{14}{14}\selectfont \textit{Trabajo Terminal}\\}
            \vspace{30pt}
            {\fontsize{16}{16}\selectfont\textbf{``\@title''\\}}
	  \vspace{10pt}
            {\fontsize{14}{14}\selectfont 2026-B143}

            
            \vspace{60pt}
            {\fontsize{14}{14}\selectfont{\textit{Presentan:}\\}}
            \vspace{10pt}
            {\fontsize{14}{14}\selectfont\textbf{\@author\\}}
	  \vspace{10pt}
            {\fontsize{14}{14}\selectfont\textbf{\@authordos\\}}

            \vspace{60pt}
            {\fontsize{14}{14}\selectfont{\textit{Directores:}\\}}
            \vspace{10pt}
            {\fontsize{14}{14}\selectfont\textbf{\@advisor \quad \@coadvisor}\\}
            \vspace{5pt}

            \vfill
            {\fontsize{12}{12}\selectfont Ciudad de México\\}
            {\fontsize{12}{12}\selectfont \@academicyear\\}
            \vspace{40pt}
        \end{minipage}
    \end{adjustbox}
\end{titlepage}
}

\titleformat{\chapter}[display]
{\bfseries\Large}
{
    \filright
    \textsc{\textcolor{escom_blue}{
        \MakeUppercase{\chaptertitlename}
        \Huge
        \thechapter
    }}
}
{1ex}
{\Huge}
[\vspace{1ex}\titlerule]
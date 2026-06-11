\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{nationalreport}[2026/06/10 National project report template]

\LoadClass[UTF8,zihao=-4,openany,oneside,fontset=fandol]{ctexbook}

\RequirePackage[
  a4paper,
  top=2.54cm,
  bottom=2.54cm,
  left=3.17cm,
  right=3.17cm,
  headheight=0.49cm,
  headsep=0.55cm,
  footskip=1.75cm
]{geometry}
\RequirePackage{graphicx}
\RequirePackage{array}
\RequirePackage{booktabs}
\RequirePackage{longtable}
\RequirePackage{tabularx}
\RequirePackage{multirow}
\RequirePackage{amsmath,amssymb}
\RequirePackage{caption}
\RequirePackage{enumitem}
\RequirePackage{fancyhdr}
\RequirePackage{titlesec}
\RequirePackage{titletoc}
\RequirePackage{xcolor}
\RequirePackage{etoolbox}
\RequirePackage{needspace}
\RequirePackage{setspace}

\newcommand{\reporttitle}[1]{\gdef\nr@title{#1}}
\newcommand{\reportsubtitle}[1]{\gdef\nr@subtitle{#1}}
\newcommand{\reporttype}[1]{\gdef\nr@type{#1}}
\newcommand{\projecttitle}[1]{\gdef\nr@project{#1}}
\newcommand{\topicname}[1]{\gdef\nr@topic{#1}}
\newcommand{\fundingchannel}[1]{\gdef\nr@funding{#1}}
\newcommand{\compileunit}[1]{\gdef\nr@unit{#1}}
\newcommand{\compiledate}[1]{\gdef\nr@date{#1}}
\newcommand{\topicnumber}[1]{\gdef\nr@topicno{#1}}
\newcommand{\disclosurerange}[1]{\gdef\nr@disclosure{#1}}

\reporttitle{报告题名}
\reportsubtitle{}
\reporttype{技术研究报告}
\projecttitle{}
\topicname{}
\fundingchannel{}
\compileunit{}
\compiledate{\today}
\topicnumber{}
\disclosurerange{}

\newcommand{\reportcoverinfo}[2]{%
  \makebox[4.15\ccwd][s]{#1}：&
  \multicolumn{3}{>{\centering\arraybackslash}p{0.78\textwidth}}{\reportcoverunderline{#2}}\\[0.38\baselineskip]
}

\newcommand{\reportcoverunderline}[1]{%
  \parbox[c]{\linewidth}{\centering #1\\[-0.55\baselineskip]\rule{\linewidth}{0.4pt}}%
}

\newcommand{\makereportcover}{%
  \pagenumbering{Roman}%
  \setcounter{page}{1}%
  \begin{titlepage}
    \thispagestyle{empty}
    \setstretch{1.5}
    \vspace*{-0.35cm}
    {\songti\zihao{5}
    \noindent\begin{tabularx}{\textwidth}{@{}l@{\ }l>{\raggedright\arraybackslash}Xr@{\quad}l@{}}
      课题编号： & \nr@topicno & & 公开范围： & \nr@disclosure
    \end{tabularx}
    \par}
    \vspace*{5.55cm}
    \begin{center}
      \begin{minipage}{\textwidth}
        \centering
        {\reportyahei\bfseries\fontsize{18pt}{27pt}\selectfont\nr@title\par}
        \vspace{0pt}
        {\reportyahei\bfseries\fontsize{18pt}{27pt}\selectfont\nr@type\par}
      \end{minipage}
    \end{center}
    \vspace*{4cm}
    \begin{center}
    {\songti\zihao{3}\setstretch{1.5}\selectfont
    \setlength{\tabcolsep}{0pt}
    \begin{tabular}{@{}>{\raggedright\arraybackslash}p{4.65\ccwd}@{}p{0.02\textwidth}@{}p{0.38\textwidth}@{}p{0.38\textwidth}@{}}
      \makebox[4.15\ccwd][s]{所属课题}：&
      \multicolumn{3}{>{\centering\arraybackslash}p{0.78\textwidth}}{\reportcoverunderline{\nr@topic}}\\[0.38\baselineskip]
      \makebox[4.15\ccwd][s]{所属项目}：&
      \multicolumn{3}{>{\centering\arraybackslash}p{0.78\textwidth}}{\reportcoverunderline{\nr@project}}\\[0.38\baselineskip]
      \makebox[4.15\ccwd][s]{支持渠道}：&
      \multicolumn{3}{>{\centering\arraybackslash}p{0.78\textwidth}}{\reportcoverunderline{\nr@funding}}\\[0.38\baselineskip]
      \makebox[4.15\ccwd][s]{编制单位}：&
      \multicolumn{3}{>{\centering\arraybackslash}p{0.78\textwidth}}{\reportcoverunderline{\nr@unit}}\\[0.38\baselineskip]
      \makebox[4.15\ccwd][s]{编制时间}：&
      \multicolumn{3}{>{\centering\arraybackslash}p{0.78\textwidth}}{\reportcoverunderline{\nr@date}}\\
    \end{tabular}
    \par}
    \end{center}
    \vspace*{0.55cm}
  \end{titlepage}
  \setcounter{page}{2}%
}

\newlength{\reportfrontafterskip}
\setlength{\reportfrontafterskip}{0pt}

\newcommand{\reportfronttitle}[1]{%
  \phantomsection
  {\parindent=0pt
   \centering
   \songti\bfseries\zihao{3}\selectfont\interlinepenalty 10000
   #1\par}%
  \nobreak\vspace{\reportfrontafterskip}%
  \markboth{#1}{#1}%
}

\newenvironment{abstractcn}{%
  \reportfronttitle{摘要}
  \addcontentsline{toc}{chapter}{摘要}
}{\clearpage}

\newcommand{\unnumberedchapter}[1]{%
  \chapter*{#1}%
  \addcontentsline{toc}{chapter}{#1}%
  \markboth{#1}{#1}%
}

\newcommand{\keywords}[1]{%
  \par\vspace{1em}\noindent\textbf{关键词：}#1\par
}

\newcommand{\reporttablecaption}[2]{%
  \refstepcounter{table}%
  \label{#2}%
  \addcontentsline{lot}{table}{\protect\numberline{\thetable}#1}%
  \begin{center}\small 表~\thetable\quad #1\end{center}\nopagebreak
}

\newenvironment{docxequation}{%
  \begin{equation}
  \begin{minipage}{0.82\textwidth}
  \centering\small\color{gray}
}{%
  \end{minipage}
  \end{equation}
}

\makeatletter
\newcommand{\reporttableofcontents}{%
  \reportfronttitle{目录}%
  \@starttoc{toc}%
}

\newcommand{\reportlistoffigures}{%
  \reportfronttitle{插图清单}%
  \addcontentsline{toc}{chapter}{插图清单}%
  \begingroup
    \let\addvspace\@gobble
    \let\nr@numberline\numberline
    \renewcommand{\numberline}[1]{\nr@numberline{图~##1}}%
    \@starttoc{lof}%
  \endgroup
}

\newcommand{\reportlistoftables}{%
  \reportfronttitle{附表清单}%
  \addcontentsline{toc}{chapter}{附表清单}%
  \begingroup
    \let\addvspace\@gobble
    \let\nr@numberline\numberline
    \renewcommand{\numberline}[1]{\nr@numberline{表~##1}}%
    \@starttoc{lot}%
  \endgroup
}
\makeatother

\newcommand{\frontlists}{%
  \reporttableofcontents
  \clearpage
}

\newcommand{\postabstractlists}{%
  \reportlistoffigures
  \clearpage
  \reportlistoftables
  \clearpage
}

\InputIfFileExists{report-style.tex}{}{}

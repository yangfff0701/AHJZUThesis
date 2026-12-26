% !TeX encoding = UTF-8
%%
%% 安徽建筑大学硕士学位论文 LaTeX 模板
%% 基于 ctexbook，参考 SJTUThesis 的工程组织方式
%%
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ahjzuthesis}[2026/09/06 v0.4 AHJZU thesis]

\makeatletter

%----------------------------------------------------------------------
% 文档类选项
%----------------------------------------------------------------------
\newif\ifahjzu@doctor
\ahjzu@doctorfalse

\DeclareOption{master}{\ahjzu@doctorfalse}
\DeclareOption{doctor}{\ahjzu@doctortrue}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexbook}}
\ProcessOptions\relax

%----------------------------------------------------------------------
% 底层文档类
%----------------------------------------------------------------------
\LoadClass[
  zihao    = -4,          % 正文小四号
  fontset  = windows,     % 宋体/黑体/仿宋/楷体
  scheme   = chinese,
  UTF8,
  twoside,
  openany,
]{ctexbook}

%----------------------------------------------------------------------
% 宏包
%----------------------------------------------------------------------
\RequirePackage[
  a4paper,
  top        = 30mm,
  bottom     = 25mm,
  inner      = 30mm,
  outer      = 25mm,
  headheight = 8mm,
  headsep    = 5mm,
  footskip   = 7mm,
]{geometry}
\RequirePackage{graphicx}
\RequirePackage{xcolor}
\RequirePackage[normalem]{ulem}   % \uline 下划线，normalem 保持 \emph 原义
\RequirePackage{etoolbox}
\RequirePackage{booktabs}
\RequirePackage{longtable}
\RequirePackage{tabularx}
\RequirePackage{pdflscape}
\RequirePackage{placeins}
\newcolumntype{Y}{>{\centering\arraybackslash}X}
\RequirePackage{multirow}
\RequirePackage{threeparttable}
\RequirePackage{dcolumn}
\RequirePackage{amsmath, amssymb}
\RequirePackage{amsthm}
\RequirePackage{siunitx}
\RequirePackage[ruled, vlined, linesnumbered]{algorithm2e}
\RequirePackage{listings}
\RequirePackage{caption}
\RequirePackage{subcaption}
\RequirePackage{enumitem}
\RequirePackage{tikz}
\RequirePackage{pgfplots}
\pgfplotsset{compat=newest}
\RequirePackage{fancyhdr}
\RequirePackage{tocloft}

% 图/表/参 总数（用于摘要页统计行，两遍编译后自动更新）
\newcount\ahjzu@figc
\newcount\ahjzu@tabc
\newcount\ahjzu@refc
\def\ahjzu@figuretype{figure}%
\def\ahjzu@tabletype{table}%
\g@addto@macro\@floatboxreset{%
  \ifnum\pdfstrcmp{\@captype}{figure}=0\global\advance\ahjzu@figc by 1\relax\fi
  \ifnum\pdfstrcmp{\@captype}{table}=0\global\advance\ahjzu@tabc by 1\relax\fi
}
\newwrite\ahjzu@cntfile
\def\ahjzu@nfig{0}\def\ahjzu@ntab{0}\def\ahjzu@nref{0}
\AtBeginDocument{%
  \InputIfFileExists{\jobname.cnt}{}{}%
}
\AtEndDocument{%
  \immediate\openout\ahjzu@cntfile=\jobname.cnt\relax
  \immediate\write\ahjzu@cntfile{\string\makeatletter}
  \immediate\write\ahjzu@cntfile{\string\gdef\string\ahjzu@nfig{\the\ahjzu@figc}}
  \immediate\write\ahjzu@cntfile{\string\gdef\string\ahjzu@ntab{\the\ahjzu@tabc}}
  \immediate\write\ahjzu@cntfile{\string\gdef\string\ahjzu@nref{\the\ahjzu@refc}}
  \immediate\closeout\ahjzu@cntfile
}

% 图片路径与扩展名
\graphicspath{{figures/}}
\DeclareGraphicsExtensions{.pdf,.png,.jpg,.jpeg,.eps}

%----------------------------------------------------------------------
% 字体与行距
%----------------------------------------------------------------------
\newcommand{\ahjzu@setbaselineskip}[1]{%
  \setlength{\baselineskip}{#1}%
  \setlength{\lineskip}{1pt}%
  \setlength{\lineskiplimit}{1pt}%
}
\ahjzu@setbaselineskip{20pt}   % 正文行距 20 磅

% 宋体无粗体时，使用伪粗体（宋体加粗）
\xeCJKsetup{AutoFakeBold=true}

%----------------------------------------------------------------------
% 拉丁字母与符号字体（规范：英文、罗马字符采用 Times New Roman 正体）
%----------------------------------------------------------------------
\setmainfont{Times New Roman}
\setsansfont{Arial}
\setmonofont{Courier New}
\newCJKfontfamily\ahjzucoverboldsong[FakeBold=1.5]{SimSun}

% 学位类型相关文字
\ifahjzu@doctor
  \def\ahjzu@degreezh{博士学位论文}
  \def\ahjzu@degreeen{Doctor}
\else
  \def\ahjzu@degreezh{硕士学位论文}
  \def\ahjzu@degreeen{Master}
\fi
\def\ahjzu@headertitle{安徽建筑大学\ahjzu@degreezh}

%----------------------------------------------------------------------
% 信息字段
%----------------------------------------------------------------------
\ExplSyntaxOn
\tl_new:N \l_ahjzu_zh_title_tl
\tl_new:N \l_ahjzu_zh_subtitle_tl
\tl_new:N \l_ahjzu_en_title_tl
\tl_new:N \l_ahjzu_en_subtitle_tl
\tl_new:N \l_ahjzu_zh_keywords_tl
\tl_new:N \l_ahjzu_en_keywords_tl
\tl_new:N \l_ahjzu_classification_tl
\tl_new:N \l_ahjzu_secret_tl
\tl_new:N \l_ahjzu_unit_code_tl
\tl_new:N \l_ahjzu_student_id_tl
\tl_new:N \l_ahjzu_zh_degree_tl
\tl_new:N \l_ahjzu_zh_discipline_tl
\tl_new:N \l_ahjzu_zh_subdiscipline_tl
\tl_new:N \l_ahjzu_zh_author_tl
\tl_new:N \l_ahjzu_en_author_tl
\tl_new:N \l_ahjzu_zh_supervisor_tl
\tl_new:N \l_ahjzu_en_supervisor_tl
\tl_new:N \l_ahjzu_date_tl

\keys_define:nn { ahjzu }
  {
    info .meta:nn = { ahjzu/info } {#1},
  }
\keys_define:nn { ahjzu/info }
  {
    zh-title         .tl_set:N = \l_ahjzu_zh_title_tl,
    zh-subtitle      .tl_set:N = \l_ahjzu_zh_subtitle_tl,
    en-title         .tl_set:N = \l_ahjzu_en_title_tl,
    en-subtitle      .tl_set:N = \l_ahjzu_en_subtitle_tl,
    zh-keywords      .tl_set:N = \l_ahjzu_zh_keywords_tl,
    en-keywords      .tl_set:N = \l_ahjzu_en_keywords_tl,
    classification   .tl_set:N = \l_ahjzu_classification_tl,
    secret-level     .tl_set:N = \l_ahjzu_secret_tl,
    unit-code        .tl_set:N = \l_ahjzu_unit_code_tl,
    student-id       .tl_set:N = \l_ahjzu_student_id_tl,
    zh-degree        .tl_set:N = \l_ahjzu_zh_degree_tl,
    zh-discipline    .tl_set:N = \l_ahjzu_zh_discipline_tl,
    zh-subdiscipline .tl_set:N = \l_ahjzu_zh_subdiscipline_tl,
    zh-author        .tl_set:N = \l_ahjzu_zh_author_tl,
    en-author        .tl_set:N = \l_ahjzu_en_author_tl,
    zh-supervisor    .tl_set:N = \l_ahjzu_zh_supervisor_tl,
    en-supervisor    .tl_set:N = \l_ahjzu_en_supervisor_tl,
    date             .tl_set:N = \l_ahjzu_date_tl,
  }

\tl_set:Nn \l_ahjzu_secret_tl { 公\quad 开 }

\NewDocumentCommand \ahjzusetup { m } { \keys_set:nn { ahjzu } {#1} }

\cs_new:Npn \ahjzuzhtitle       { \l_ahjzu_zh_title_tl }
\cs_new:Npn \ahjzuzhsubtitle    { \l_ahjzu_zh_subtitle_tl }
\cs_new:Npn \ahjzuzhtitleen     { \l_ahjzu_en_title_tl }
\cs_new:Npn \ahjzuzhsubtitleen  { \l_ahjzu_en_subtitle_tl }
\cs_new:Npn \ahjzuzhkeywords    { \l_ahjzu_zh_keywords_tl }
\cs_new:Npn \ahjzuenkeywords    { \l_ahjzu_en_keywords_tl }
\cs_new:Npn \ahjzuclass         { \l_ahjzu_classification_tl }
\cs_new:Npn \ahjzusecret        { \l_ahjzu_secret_tl }
\cs_new:Npn \ahjzuunitcode      { \l_ahjzu_unit_code_tl }
\cs_new:Npn \ahjzustudentid     { \l_ahjzu_student_id_tl }
\cs_new:Npn \ahjzudegree        { \l_ahjzu_zh_degree_tl }
\cs_new:Npn \ahjzudiscipline    { \l_ahjzu_zh_discipline_tl }
\cs_new:Npn \ahjzusubdiscipline { \l_ahjzu_zh_subdiscipline_tl }
\cs_new:Npn \ahjzuauthor        { \l_ahjzu_zh_author_tl }
\cs_new:Npn \ahjzuauthoren      { \l_ahjzu_en_author_tl }
\cs_new:Npn \ahjzusupervisor    { \l_ahjzu_zh_supervisor_tl }
\cs_new:Npn \ahjzusupervisoren  { \l_ahjzu_en_supervisor_tl }
\cs_new:Npn \ahjzudate          { \l_ahjzu_date_tl }
\NewDocumentCommand{\ahjzuifzhsubtitle}{+m +m}
  { \tl_if_empty:NTF \l_ahjzu_zh_subtitle_tl {#1}{#2} }
\NewDocumentCommand{\ahjzuifensubtitle}{+m +m}
  { \tl_if_empty:NTF \l_ahjzu_en_subtitle_tl {#1}{#2} }
\ExplSyntaxOff

%----------------------------------------------------------------------
% 标题格式（黑体、按级字号、段前段后 1 行）
%----------------------------------------------------------------------
\ctexset{
  chapter = {
    format      = {\zihao{3}\heiti\centering},
    name        = {第,章},
    number      = \chinese{chapter},
    aftername   = \quad,
    beforeskip  = -15pt plus 2pt minus 2pt,
    afterskip   = 20pt plus 2pt minus 2pt,
  },
  section = {
    format      = {\zihao{4}\heiti\raggedright},
    beforeskip  = 20pt plus 2pt minus 2pt,
    afterskip   = 20pt plus 2pt minus 2pt,
  },
  subsection = {
    format      = {\zihao{-4}\heiti\raggedright},
    beforeskip  = 20pt plus 2pt minus 2pt,
    afterskip   = 20pt plus 2pt minus 2pt,
  },
  subsubsection = {
    format      = {\zihao{-4}\heiti\raggedright},
    beforeskip  = 12pt plus 2pt minus 2pt,
    afterskip   = 12pt plus 2pt minus 2pt,
  },
}

% 目录列到三级标题
\setcounter{secnumdepth}{3}
\setcounter{tocdepth}{3}

% 目录：各层级统一行距，并使用点引导线连接至页码
\renewcommand{\cftchapleader}{\cftdotfill{\cftdotsep}}
\renewcommand{\cftchapfont}{\normalfont}
\renewcommand{\cftchappagefont}{\normalfont}
\setlength{\cftbeforechapskip}{0pt}
\setlength{\cftbeforesecskip}{0pt}
\setlength{\cftbeforesubsecskip}{0pt}
\setlength{\cftbeforesubsubsecskip}{0pt}
\setlength{\cftchapnumwidth}{4em}
\setlength{\cftsecnumwidth}{3em}
\setlength{\cftsubsecnumwidth}{4em}
\setlength{\cftsubsubsecnumwidth}{5em}

% 目录标题：宋体三号加粗，标题与目录项之间留一行 9 磅间距
\newcommand{\ahjzu@tableofcontents}{%
  \if@twocolumn
    \@restonecoltrue\onecolumn
  \else
    \@restonecolfalse
  \fi
  \vspace*{20pt}%
  {\centering\zihao{3}\ahjzucoverboldsong\setlength{\baselineskip}{15.75pt}%
    目\hspace{0.5em}录\par}%
  \markboth{\contentsname}{\contentsname}%
  \vspace{9pt}%
  \@starttoc{toc}%
  \if@restonecol\twocolumn\fi
}
\newcommand{\ahjzu@listof}[3]{%
  \phantomsection
  \if@twocolumn
    \@restonecoltrue\onecolumn
  \else
    \@restonecolfalse
  \fi
  \vspace*{20pt}%
  {\centering\zihao{3}\ahjzucoverboldsong\setlength{\baselineskip}{15.75pt}%
    #1\par}%
  \markboth{#1}{#1}%
  \addcontentsline{toc}{chapter}{#3}%
  \vspace{9pt}%
  \@starttoc{#2}%
  \if@restonecol\twocolumn\fi
}
\newcommand{\ahjzu@listoffigures}{\ahjzu@listof{图\hspace{0.5em}录}{lof}{图录}}
\newcommand{\ahjzu@listoftables}{\ahjzu@listof{表\hspace{0.5em}录}{lot}{表录}}
% tocloft 在 \begin{document} 时重定义目录命令，故在其后覆盖。
\AtBeginDocument{%
  \let\tableofcontents\ahjzu@tableofcontents
  \let\listoffigures\ahjzu@listoffigures
  \let\listoftables\ahjzu@listoftables
}

%----------------------------------------------------------------------
% 公式编号：按章，(1-1)(1-2)……
%----------------------------------------------------------------------
\numberwithin{equation}{chapter}
\renewcommand{\theequation}{\thechapter-\arabic{equation}}

%----------------------------------------------------------------------
% 定理环境
%----------------------------------------------------------------------
\theoremstyle{plain}
\newtheorem{theorem}{定理}[chapter]
\newtheorem{lemma}[theorem]{引理}
\newtheorem{corollary}[theorem]{推论}
\newtheorem{proposition}[theorem]{命题}
\theoremstyle{definition}
\newtheorem{definition}{定义}[chapter]
\newtheorem{example}{例}[chapter]
\theoremstyle{remark}
\newtheorem{remark}{注}[chapter]

%----------------------------------------------------------------------
% 图表标题：五号黑体
%----------------------------------------------------------------------
\DeclareCaptionFont{ahjzucaption}{\zihao{5}\heiti}
\captionsetup{
  font        = ahjzucaption,
  labelfont   = ahjzucaption,
  textfont    = ahjzucaption,
  labelsep    = quad,
  skip        = 6bp,
  justification = centering,
  singlelinecheck = false,
}
\captionsetup[figure]{position=below}
\captionsetup[table]{position=above}

% 图名、图注和来源：图名由 \caption 排版；图注、来源置于图名下方。
\newcommand{\ahjzufigurenote}[1]{%
  \par\vspace{1bp}%
  {\centering\zihao{5}\heiti 注:#1\par}%
}
\newcommand{\ahjzufiguresource}[1]{%
  \par\vspace{1bp}%
  {\centering\zihao{-5}\songti (图片来源:#1)\par}%
}

% 表注居中黑体五号；数据来源使用小五宋体、左对齐且不作两端分散。
\newcommand{\ahjzutablenote}[1]{%
  \par\vspace{2bp}%
  {\centering\zihao{5}\heiti 注:#1\par}%
}
\newcommand{\ahjzutablesource}[1]{%
  \par\vspace{1bp}%
  {\noindent\raggedright\zihao{-5}\songti (数据来源:#1)\par}%
}

%----------------------------------------------------------------------
% 表格内容五号宋体、表注小五号宋体（规范要求）
%----------------------------------------------------------------------
\newif\ifahjzu@tablesmall
\AtBeginEnvironment{table}{\ahjzu@tablesmalltrue}
\AtEndEnvironment{table}{\ahjzu@tablesmallfalse}
\AtBeginEnvironment{longtable}{\global\advance\ahjzu@tabc by 1\relax\ahjzu@tablesmalltrue\zihao{5}\songti}
\AtEndEnvironment{longtable}{\ahjzu@tablesmallfalse}
\AtBeginEnvironment{tabular}{\ifahjzu@tablesmall\zihao{5}\songti\fi}
\AtBeginEnvironment{tabularx}{\ifahjzu@tablesmall\zihao{5}\songti\fi}
\AtBeginEnvironment{tablenotes}{\zihao{5}\heiti}

%----------------------------------------------------------------------
% 页眉页脚
%----------------------------------------------------------------------
\newcommand{\ahjzu@wenwuline}{%
  \hrule\@height 1.2pt\@width\headwidth
  \vskip 1pt
  \hrule\@height 0.4pt\@width\headwidth
}

\fancypagestyle{ahjzupre}{%
  \fancyhf{}%
  \fancyhead[L]{\zihao{5}\songti\ahjzu@headertitle}%
  \fancyfoot[C]{\zihao{5}\songti\thepage}%
  \renewcommand{\headrulewidth}{0.4pt}%
  \renewcommand{\headrule}{\ahjzu@wenwuline}%
}

\fancypagestyle{ahjzumain}{%
  \fancyhf{}%
  \fancyhead[L]{\zihao{5}\songti\ahjzu@headertitle}%
  \fancyhead[R]{\zihao{5}\songti\leftmark}%
  \fancyfoot[C]{\zihao{5}\songti\thepage}%
  \renewcommand{\headrulewidth}{0.4pt}%
  \renewcommand{\headrule}{\ahjzu@wenwuline}%
}

% 从摘要起显示页眉（与 Word 规范示例一致），正文起右侧带章节名
\renewcommand{\frontmatter}{%
  \clearpage
  \@mainmatterfalse
  \pagenumbering{Roman}%
  \ctexset{chapter/pagestyle=ahjzupre}%
  \pagestyle{ahjzupre}%
}
\renewcommand{\mainmatter}{%
  \clearpage
  \@mainmattertrue
  \pagenumbering{arabic}%
  \ctexset{chapter/pagestyle=ahjzumain}%
  \pagestyle{ahjzumain}%
}
\renewcommand{\backmatter}{%
  \clearpage
  \@mainmatterfalse
  \pagestyle{ahjzumain}%
}

%----------------------------------------------------------------------
% 辅助命令
%----------------------------------------------------------------------
% 下划线空
\newcommand{\ahjzu@blank}[2][9cm]{\underline{\makebox[#1][c]{#2}}}

% 无编号章（进入目录并更新页眉标记）
\newcommand{\ahjzu@unnumberedchapter}[1]{%
  \chapter*{#1}%
  \markboth{#1}{#1}%
  \addcontentsline{toc}{chapter}{#1}%
}

%----------------------------------------------------------------------
% 封面
%----------------------------------------------------------------------
\newcommand{\ahjzu@uval}[2]{%
  \underline{\makebox[#1][c]{#2}}%
}
% 封面右上角信息名称：固定列宽、宋体加粗并分散对齐
\newcommand{\ahjzu@toplabel}[1]{{\ahjzucoverboldsong\makebox[22mm][s]{#1}}}
% 信息行：左侧标签分散对齐，右侧为等宽下划线值框
\newcommand{\ahjzu@coverrow}[2]{%
  \par\vspace{2.5mm}%
  \noindent
  {\zihao{3}\ahjzucoverboldsong\makebox[43mm][s]{#1}}\hspace{3mm}%
  {\zihao{3}\songti\uline{\parbox{\dimexpr\linewidth-46mm}{\centering #2}}%
  \par}%
}

\newcommand{\makecover}{%
  \thispagestyle{empty}%
  % 首页版心：四边 30mm（与正文版芯 30/25 不同）
  \newgeometry{left=30mm,right=30mm,top=30mm,bottom=30mm,
    headheight=8mm,headsep=5mm,footskip=7mm}
  \vspace*{0.35cm}
  \begin{center}
    % 顶部信息：成列分布、靠右对齐（五号宋体）
    {\zihao{5}\songti
      \begin{flushright}
        \begin{tabular}{@{}r@{\hspace{4mm}}l@{}}
          \ahjzu@toplabel{分类号：}   & \ahjzu@uval{28mm}{\ahjzuclass} \\
          \ahjzu@toplabel{密级：}     & \ahjzu@uval{28mm}{\ahjzusecret} \\
          \ahjzu@toplabel{单位代码：} & \ahjzu@uval{28mm}{\ahjzuunitcode} \\
          \ahjzu@toplabel{学号：}     & \ahjzu@uval{28mm}{\ahjzustudentid} \\
        \end{tabular}\par
      \end{flushright}
    }
    \vspace{1.7cm}
    \includegraphics[width=115mm]{AHJZU_Logo_col.png}\par
    \vspace{0.35cm}
  {\fontsize{48}{58}\heiti\bfseries\makebox[13.38cm][s]{硕士学位论文}\par}
    \vspace{2.0cm}
  \end{center}

  % 下方信息：靠近页面下部，等宽下划线（论文题目三号加粗宋体，可两行）
  \vspace*{0.7cm}
  {\zihao{3}\songti
     \ahjzu@coverrow{论文题目}{{\bfseries\ahjzuzhtitle}}
     \ahjzuifzhsubtitle{}{\ahjzu@coverrow{}{{\bfseries——\ahjzuzhsubtitle}}}
     \ahjzu@coverrow{申请学位类别}{\ahjzudegree}
     \ahjzu@coverrow{一级学科名称}{\ahjzudiscipline}
     \ahjzu@coverrow{二级学科名称}{\ahjzusubdiscipline}
     \ahjzu@coverrow{作者姓名}{\ahjzuauthor}
     \ahjzu@coverrow{导师姓名}{\ahjzusupervisor}
     \ahjzu@coverrow{完成时间}{\ahjzudate}
  }
  \clearpage
  \restoregeometry
}

%----------------------------------------------------------------------
% 题名页
%----------------------------------------------------------------------
\newcommand{\maketitlepage}{%
  \thispagestyle{empty}%
    \begingroup
      \centering
    \vspace*{1.5cm}
    {\zihao{-2}\songti\ahjzuzhtitle\par}
    \ahjzuifzhsubtitle{}{%
      \vspace{0.5em}{\zihao{-2}\songti ——\ahjzuzhsubtitle\par}%
    }
    \vspace{1.2cm}
    {\zihao{-2}\ahjzuzhtitleen\par}
    \ahjzuifensubtitle{}{%
      \vspace{0.5em}{\zihao{-2} ——\ahjzuzhsubtitleen\par}%
    }
    \endgroup
    \vspace{9.5cm}
    {\zihao{3}\songti
      \ahjzu@coverrow{申请学位类别}{\ahjzudegree}
      \ahjzu@coverrow{一级学科名称}{\ahjzudiscipline}
      \ahjzu@coverrow{二级学科名称}{\ahjzusubdiscipline}
      \ahjzu@coverrow{作者姓名}{\ahjzuauthor}
      \ahjzu@coverrow{导师姓名}{\ahjzusupervisor}
      \ahjzu@coverrow{完成时间}{\ahjzudate}
    }
  \clearpage
}

%----------------------------------------------------------------------
% 答辩委员会专家签名页
%----------------------------------------------------------------------
\newcommand{\committeepage}{%
  \thispagestyle{empty}%
  \vspace*{0.6cm}
  {\zihao{-3}\songti\bfseries\centering 安徽建筑大学\par}
  \vspace{1.4cm}
  {\zihao{4}\songti 本论文经答辩委员会全体委员审查，确认符合安徽建筑大学\ahjzu@degreezh{}质量要求。\par}
  \vspace{0.9cm}
  {\zihao{4}\songti\bfseries\centering 答辩委员会签名\par}
  \vspace{1.4cm}
  {\zihao{4}\songti
    主席：\par\vspace{2.2em}
    委员：\par\vspace{4.4em}
    导师：\par
  }
  \clearpage
}

%----------------------------------------------------------------------
% 独创性声明与版权使用授权书
%----------------------------------------------------------------------
\newcommand{\ahjzu@signatureblock}{%
  \noindent\makebox[15em][l]{学位论文作者签名：}%
  \makebox[15em][l]{签字日期：\quad 年\quad 月\quad 日}\par
  \vspace{2em}
  \noindent\makebox[15em][l]{导师签名：}%
  \makebox[15em][l]{签字日期：\quad 年\quad 月\quad 日}\par
}
\newcommand{\copyrightpage}{%
  \thispagestyle{empty}%
  {\zihao{-2}\songti\bfseries\centering 独\quad 创\quad 性\quad 声\quad 明\par}
  \vspace{1.2em}
  {\zihao{4}\fangsong
    本人声明所呈交的学位论文是本人在导师指导下进行的研究工作及取得的研究成果。
    尽我所知，除了文中特别加以标注和致谢的地方外，论文中不包含其他人已经发表或
    撰写过的研究成果，也不包含为获得~安徽建筑大学~或其他教育机构的学位或证书而
    使用过的材料。与我一同工作的同志对本研究所做的任何贡献均已在论文中作了明确
    的说明并表示谢意。\par
  }
  \vspace{3em}
  {\zihao{4}\fangsong\ahjzu@signatureblock}
  \vspace{2.5em}
  {\zihao{-2}\songti\bfseries\centering 学位论文版权使用授权书\par}
  \vspace{1.2em}
  {\zihao{4}\fangsong
    本学位论文作者完全了解~安徽建筑大学~有保留、使用学位论文的规定，即：研究生在
    校攻读学位期间论文工作的知识产权单位属于~安徽建筑大学~。学校有权保留并向国家
    有关部门或机构送交论文的复印件和磁盘，允许论文被查阅和借阅。本人授权~安徽建
    筑大学~可以将学位论文的全部或部分内容编入有关数据库进行检索，可以采用影印、
    缩印或扫描等复制手段保存、汇编学位论文。（保密的学位论文在解密后适用本授权
    书）\par
  }
  \vspace{3em}
  {\zihao{4}\fangsong\ahjzu@signatureblock}
  \clearpage
}

%----------------------------------------------------------------------
% 摘要
%----------------------------------------------------------------------
\newif\ifahjzu@abstracten
\newenvironment{abstract}[1][zh]{%
  \ifstrequal{#1}{en}{%
    \ahjzu@abstractentrue
    \ahjzu@unnumberedchapter{Abstract}%
  }{%
    \ahjzu@abstractenfalse
    \ahjzu@unnumberedchapter{摘　　要}%
  }%
}{%
  \par
  \vspace{1.5em}
  \ifahjzu@abstracten
    {\zihao{-4} Figure~\ahjzu@nfig\quad
     table~\ahjzu@ntab\quad
     reference~\ahjzu@nref\par}%
    \vspace{0.8em}%
    {\zihao{-4}\heiti KeyWords：}\zihao{-4}\ahjzuenkeywords\par
  \else
    {\zihao{-4} 图~\ahjzu@nfig\quad
     表~\ahjzu@ntab\quad
     参~\ahjzu@nref\par}%
    \vspace{0.8em}%
    {\zihao{-4}\heiti 关键词：}\zihao{-4}\ahjzuzhkeywords\par
    \vspace{0.6em}%
    {\zihao{-4} 分类号：\ahjzuclass\par}%
  \fi
  \par
}

%----------------------------------------------------------------------
% 致谢
%----------------------------------------------------------------------
\newenvironment{acknowledgements}[1][致　谢]{%
  \ahjzu@unnumberedchapter{#1}%
}{}

%----------------------------------------------------------------------
% 作者简介及读研期间主要科研成果
%----------------------------------------------------------------------
\newenvironment{achievements}[1][作者简介及读研期间主要科研成果]{%
  \ahjzu@unnumberedchapter{#1}%
}{}

% 手动编号的成果列表（GB/T 7714 格式）
\newenvironment{bibliolist}[1]{%
  \begin{list}{\@biblabel{\@arabic\c@enumiv}}{%
    \settowidth\labelwidth{\@biblabel{#1}}%
    \leftmargin\labelwidth
    \advance\leftmargin\labelsep
    \@openbib@code
    \usecounter{enumiv}%
    \let\p@enumiv\@empty
    \renewcommand\theenumiv{\@arabic\c@enumiv}%
  }%
  \sloppy\clubpenalty4000\widowpenalty4000
  \sfcode`\.\@m
}{\def\@noitemerr{\@latex@warning{Empty `bibliolist' environment}}\end{list}}

%----------------------------------------------------------------------
% 参考文献标题（biblatex 用）
%----------------------------------------------------------------------
\renewcommand{\bibname}{参考文献}

\makeatother

\endinput

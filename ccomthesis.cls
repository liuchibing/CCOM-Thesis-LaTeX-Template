% ccomthesis.cls — 中央音乐学院研究生学位论文模版
% 依赖：ctexbook、biblatex + ccom.bbx/ccom.cbx（本目录），XeLaTeX 或 LuaLaTeX
%
% 用法：\documentclass[master]{ccomthesis}   % 或 doctor
%
% 提供：
%   \maketitlepage         — 封面
%   \makedeclarationpage   — 原创性声明 + 授权书（备签空页）
%   abstract 环境          — 中文摘要
%   \keywords{…}           — 关键词（置于 abstract 结尾）
%   abstracten 环境        — 英文摘要（视唱练耳方向不要求，按导师意见决定）
%   \keywordsen{…}         — 英文关键词
%   \printccombibliography — 参考文献（由 ccom.bbx 定义）
%   \printbibliography     — 无选项时同上；带选项时按 biblatex 原语义

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ccomthesis}[2026/11/27 v0.2 CCOM thesis class by LIU Chibing]

%------------------------------------------------------------------
% 1. 类选项
%------------------------------------------------------------------
\newif\if@doctor
\DeclareOption{doctor}{\@doctortrue}
\DeclareOption{master}{\@doctorfalse}
\ExecuteOptions{master}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexbook}}
\ProcessOptions\relax

\LoadClass[twoside,zihao=-4,UTF8]{ctexbook}

%------------------------------------------------------------------
% 2. 版面（规范：左3.2 右3.2 上2.8 下2.5，页眉高15pt，页脚距1.1cm）
%------------------------------------------------------------------
\RequirePackage[
  left=3.2cm, right=3.2cm,
  top=2.8cm,  bottom=2.5cm,
  headheight=15pt, footskip=1.1cm
]{geometry}

%------------------------------------------------------------------
% 3. 行距：固定20磅
%------------------------------------------------------------------
\RequirePackage{leading}
\leading{20pt}

%------------------------------------------------------------------
% 4. 字体：英文 Times New Roman，LuaLaTeX 加特殊符号回退
%------------------------------------------------------------------
\RequirePackage{iftex}
\ifXeTeX
\RequirePackage{fontspec}
\setmainfont{Times New Roman}
\setsansfont{Arial}
\fi
\ifLuaTeX
\RequirePackage{fontspec}
\directlua{
  luaotfload.add_fallback("SymbolsFallback",{
    "Apple Symbols:mode=harf;",
    "Apple Color Emoji:mode=harf;",
    "Songti SC:mode=node;",
  })
}
\setmainfont{Times New Roman}[RawFeature={fallback=SymbolsFallback}]
\setsansfont{Arial}[RawFeature={fallback=SymbolsFallback}]
\fi

%------------------------------------------------------------------
% 5. 章节标题格式（规范 p.68/69）
%
%   有编号章：宋体三号居中（第X章 标题）
%   有编号节：宋体小三号居中（第X节 标题）
%   条（subsection）：宋体四号，左缩进两字
%
%   无编号特殊章（绪论/结论/参考文献/后记/目录/摘要）：
%     规范：黑体小二号居中，题头字间空两个半角字符
%     → 由下方 \ccom@unnumberedchapter 负责，chapter* 路径不走 ctexset
%------------------------------------------------------------------
\ctexset{
  contentsname = {目\quad 录},
  chapter = {
    format      = \centering\songti\zihao{3},
    name        = {第,章},
    number      = \chinese{chapter},
    beforeskip  = {24pt},
    % 规范：篇章名与其后正文间距空两行（2 × 20pt）。实测 30pt 约合 40pt 视觉空白
    afterskip   = {30pt},
  },
  section = {
    format      = \centering\songti\zihao{-3},
    name        = {第,节},
    number      = \chinese{section},
    beforeskip  = {18pt},
    afterskip   = {12pt},
  },
  subsection = {
    format      = \songti\zihao{4},
    indent      = \parindent,
    hang        = false,
    name        = {,、},
    number      = \chinese{subsection},
    tocline     = {\csname CTEXthe#1\endcsname#2},
    beforeskip  = {12pt},
    afterskip   = {6pt},
  },
  subsubsection = {
    format      = \songti\zihao{4},
    indent      = \parindent,
    hang        = false,
    name        = {（,）},
    number      = \chinese{subsubsection},
    tocline     = {\csname CTEXthe#1\endcsname#2},
    beforeskip  = {12pt},
    afterskip   = {6pt},
  },
  paragraph = {
    format      = \songti\zihao{-4},
    indent      = \parindent,
    hang        = false,
    name        = {,.},
    number      = \arabic{paragraph},
    tocline     = {\csname CTEXthe#1\endcsname#2},
    beforeskip  = {0pt},
    afterskip   = {0pt},
    runin       = false,
  },
  subparagraph = {
    format      = \songti\zihao{-4},
    indent      = \parindent,
    hang        = false,
    name        = {（,）},
    number      = \arabic{subparagraph},
    tocline     = {\csname CTEXthe#1\endcsname#2},
    beforeskip  = {0pt},
    afterskip   = {0pt},
    runin       = false,
  },
  secnumdepth = 5,
}
\ifXeTeX
\ctexset{subsection/aftername={}}
\fi
\ifLuaTeX
% 使用LuaLaTeX时，ctex默认设置会导致序号标点后多一个空格，清空aftername又会导致标题文字紧贴标点右侧，都不符合正常习惯。
% 设置成\enspace之后，最终外观反而符合正常习惯。
\ctexset{
  subsection/aftername={\enspace},
  subsubsection/aftername={\enspace},
  % paragraph的aftername清空效果更好。
  paragraph/aftername={},
  subparagraph/aftername={},
}
\fi

% 每章另起右页（双面打印要求）
\ctexset{chapter/break=\cleardoublepage}

%------------------------------------------------------------------
% 6. 无编号特殊章：黑体小二号居中，章名字间距两个半角字符
%    规范原文："字间空两个半角字符"
%    用法：\specialchapter{绪\quad 论}
%------------------------------------------------------------------
\newcommand{\specialchapter}[1]{%
  \cleardoublepage          % A1/C7：从右页起
  \thispagestyle{plain}%
  {%
    \centering
    \heiti\zihao{-2}\bfseries #1\par
  }%
  \vspace{18pt}%
  \phantomsection
  \addcontentsline{toc}{chapter}{#1}%
}

%------------------------------------------------------------------
% 7. 页码样式（plain：只有页脚中间页码）
%------------------------------------------------------------------
\pagestyle{plain}
% 双面排版的空白页不印页码（\cleardoublepage 插入的空白页）
\RequirePackage{emptypage}

%------------------------------------------------------------------
% 8. 脚注：带圈阿拉伯数字，每页重新计数，宋体小五号
%------------------------------------------------------------------
\RequirePackage{circledtext}
\renewcommand{\footnotesize}{\zihao{-5}}
\RequirePackage{scrextend}
\RequirePackage[perpage]{footmisc} % footmisc必须在scrextend的deffootnote之前加载，否则scrextend为正文中脚注标记和脚注中编号分别设置格式的功能无法生效。
\deffootnote[1em]{0em}{2\ccwd}{\makebox[1em][l]{\textsuperscript{\circledtext[charf=\zihao{8}]{\thefootnotemark}}}}
\deffootnotemark{\textsuperscript{\raisebox{0.5ex}{\circledtext[charf=\zihao{8}]{\thefootnotemark}}}}


%------------------------------------------------------------------
% 9. 浮动体：谱例（score）环境；图/表/谱例编号 章-序
%
%   规范：
%   - 谱例名：小四号黑体，置于谱例左上方，左缩进两汉字    → A2
%   - 图题：小四号黑体，图下方居中
%   - 表题：小四号黑体，表格上方居中                        → C9
%------------------------------------------------------------------
\RequirePackage{newfloat}

\DeclareFloatingEnvironment[
  fileext  = los,
  listname = {谱例目录},
  name     = {谱例},
  placement= htbp,
  within   = chapter
]{score}

\renewcommand{\thefigure}{\thechapter-\arabic{figure}}
\renewcommand{\thetable}{\thechapter-\arabic{table}}
\renewcommand{\thescore}{\thechapter-\arabic{score}}

\RequirePackage{caption}
% 注意：caption 的 font/labelfont 不能直接写"字面代码"形式
%   \captionsetup{font = {\zihao{4}}}
% 在 TeX Live 2026（LaTeX2e 2026-11-01 内核 + caption v3.6o）下，这种写法
% 会走 xkeyval 的未知键路径：放在导言区报 "Missing \begin{document}"，
% 放进 \AtBeginDocument 则改报 "Bad space factor (0)"（LuaLaTeX）
% 或 "Missing \endcsname inserted"（XeLaTeX），编译中止。
% 正确做法：用 \DeclareCaptionFont 先声明字体键，再按键名引用。
\DeclareCaptionFont{ccomcaption}{\heiti\zihao{-4}}
\DeclareCaptionFont{ccomlabel}{\sffamily\heiti\zihao{-4}}
% 中文冒号作为labelsep。
\DeclareCaptionLabelSeparator{zhcolon}{：}

% 通用题名：小四号黑体
\captionsetup{
  font      = ccomcaption,
  labelfont = ccomlabel,
  labelsep  = zhcolon,
}%
% 表题：表格上方 (position=above)
\captionsetup[table]{position=above}%
% 图题：图下方 (position=below，默认，明确写出)
\captionsetup[figure]{position=below}%
% 谱例题名：左上方，左缩进两汉字，小四号黑体          A2
\captionsetup[score]{
  position        = above,
  singlelinecheck = false,
  justification   = raggedright,
  margin          = {2em, 0pt},
  font            = ccomcaption,
  labelfont       = ccomlabel,
  labelsep        = zhcolon,
}%

%------------------------------------------------------------------
% 10. 常用宏包
%------------------------------------------------------------------
% Tabularray适配
\RequirePackage{tabularray}
\UseTblrLibrary{counter} % 解决表格内脚注计数问题
% Tabularray 汉化
\DefTblrTemplate{conthead-text}{default}{（续表）}
\DefTblrTemplate{contfoot-text}{default}{接下页}
\RequirePackage{graphicx}
\RequirePackage{changepage}

%------------------------------------------------------------------
% 11. PDF 超链接（无边框，书签带编号）
%------------------------------------------------------------------
\RequirePackage[pdfborder={0 0 0},bookmarksnumbered=true]{hyperref}
\RequirePackage{bookmark}
% 题头里的字距命令（\quad/\enspace）在 PDF 书签中只保留普通空格，
% 避免 hyperref "Token not allowed in a PDF string" 警告
\pdfstringdefDisableCommands{\def\quad{ }\def\enspace{ }}

%------------------------------------------------------------------
% 12. 参考文献：biblatex + ccom 样式
%     A3：\printccombibliography 传入 sorting=nyt（按拼音排序）
%------------------------------------------------------------------
\RequirePackage[
  backend    = biber,
  style      = ccom,
  gbnamefmt  = fullname,
  sortlocale = zh__pinyin,
  sorting    = nyt,
]{biblatex}

% 兼容一般用法：\printbibliography 不带选项时转发到 \printccombibliography
% （规范分节 + 跨小类连续编号）；带选项（keyword、check、title…）时保持
% biblatex 原语义，原样透传。注意：空选项 [] 也视为"不带选项"。
\let\ccom@stdprintbibliography\printbibliography
\renewcommand*{\printbibliography}[1][]{%
  \ifblank{#1}
  {\printccombibliography}
{\ccom@stdprintbibliography[#1]}}

%------------------------------------------------------------------
% 13. 封面信息存储命令
%------------------------------------------------------------------
\newcommand*{\studentid}[1]{\gdef\ccom@studentid{#1}}
\newcommand*{\department}[1]{\gdef\ccom@department{#1}}
\newcommand*{\major}[1]{\gdef\ccom@major{#1}}
\newcommand*{\supervisor}[1]{\gdef\ccom@supervisor{#1}}
\newcommand*{\submitdate}[1]{\gdef\ccom@submitdate{#1}}
\studentid{}\department{}\major{}\supervisor{}\submitdate{}

%------------------------------------------------------------------
% 14. 封面（\maketitlepage）
%     B6：封面信息表字号——规范附件4图样约为小四号，此处保留原始论文
%     的小二号设置，可据导师/研究生部样稿核实后改 \zihao{-4}
%------------------------------------------------------------------
\newcommand{\maketitlepage}{%
  \begin{titlepage}
    \centering
    \includegraphics[width=78.69mm]{ccom_logo.jpg}

    \vspace{2cm}
    {\fontsize{31.54bp}{37.848bp}\selectfont\heiti\bfseries
    \if@doctor 博士学位论文\else 硕士学位论文\fi}

    \vspace{1.5cm}
    \begin{adjustwidth}{-1cm}{-1cm}
      \centering
      {\zihao{-1}\heiti\bfseries \@title}
    \end{adjustwidth}

    \vspace{2cm}
    \NewDocumentCommand{\titlepagecontentbox}{m}{%
    \underline{\makebox[5cm][l]{\quad##1}}}
    \zihao{-4}
    \begin{tblr}{column{2}={cmd=\titlepagecontentbox}}
      作者姓名： & \@author \\
      学\qquad 号： & \ccom@studentid \\
      所在院系： & \ccom@department \\
      研究方向： & \ccom@major \\
      导师姓名： & \ccom@supervisor \\
      提交时间： & \ccom@submitdate \\
    \end{tblr}
  \end{titlepage}
  \thispagestyle{empty}\setcounter{page}{2}%
}

%------------------------------------------------------------------
% 15. 声明页（\makedeclarationpage）
%------------------------------------------------------------------
\newcommand{\makedeclarationpage}{%
  \cleardoublepage
  \setlength\parindent{2\ccwd}%
  \thispagestyle{empty}%
  \begin{center}
    {\heiti\zihao{-3}\bfseries 中央音乐学院博（硕）士学位论文原创性声明}
  \end{center}
  \vspace{1em}
  本人郑重声明：此处所提交的博（硕）士学位论文《\@title》，
  是本人在导师指导下，在中央音乐学院攻读博（硕）士学位期间独立进行研究工作所取得的成果。
  据本人所知，论文中除已注明部分外不包含他人已发表或撰写过的研究成果。
  对本文的研究工作做出重要贡献的个人和集体，均已在文中以明确方式注明并表示了谢意。
  本声明的法律结果将完全由本人承担。

  \vspace{2em}
  \hfill 作者签名：\makebox[4cm]{}

  \vspace{1em}
  \hfill 年\quad\quad 月\quad\quad 日

  \vspace{2em}
  \begin{center}
    % 规范附件2/3 用"使用授权书Ⅰ/Ⅱ"。U+2160/U+2161 在 Times New Roman
    % 与系统宋体（Songti SC）中均无字形，故用等宽的拉丁大写 I/II 排印。
    {\heiti\zihao{-3}\bfseries 中央音乐学院博（硕）士学位论文使用授权书I}
  \end{center}
  \vspace{1em}
  《\@title》系本人在中央音乐学院攻读博（硕）士学位期间在导师指导下完成的博（硕）士学位论文。
  本人完全了解中央音乐学院关于保存、使用学位论文的规定，同意学校保留并向有关部门送交论文的复印件和电子版本，
  允许论文被查阅和借阅。

  \vspace{1.5em}
  \begin{tblr}{width=\linewidth,column{1}={wd=0.45\linewidth},column{2}={wd=0.45\linewidth}}
    作者签名：\makebox[3cm]{} & 导师签名：\makebox[3cm]{} \\[2em]
    年\quad 月\quad 日 & 年\quad 月\quad 日 \\
  \end{tblr}

  \vspace{2em}
  \begin{center}
    {\heiti\zihao{-3}\bfseries 中央音乐学院博（硕）士学位论文使用授权书II}
  \end{center}
  \vspace{1em}
  本人授权中央音乐学院，可以将本论文提交中国学术期刊（光盘版）电子杂志社（即“知网”）发表，
  可以采用影印、缩印或扫描等复制手段保存学位论文。

  \vspace{1.5em}
  \begin{tblr}{width=\linewidth,column{1}={wd=0.45\linewidth},column{2}={wd=0.45\linewidth}}
    作者签名：\makebox[3cm]{} & 导师签名：\makebox[3cm]{} \\[2em]
    年\quad 月\quad 日 & 年\quad 月\quad 日 \\
  \end{tblr}
  \cleardoublepage
}

%------------------------------------------------------------------
% 16. 中文摘要环境
%     B4：视唱练耳专业硕士摘要 300–500 字（规范 p.70）
%     题头"论文摘要"，黑体小二号居中，字间空两个半角字符
%     C7：\cleardoublepage 保证从右页起
%------------------------------------------------------------------
\newenvironment{abstract}{%
  \cleardoublepage
  \thispagestyle{plain}%
  {%
    \centering
    \heiti\zihao{-2}\bfseries 论文摘要\par
  }%
  \vspace{18pt}%
  \phantomsection
  \addcontentsline{toc}{chapter}{论文摘要}%
}{%
  \cleardoublepage
}

% 关键词（置于 abstract 结尾）
% 示例：\keywords{视唱练耳；当代音乐；姚晨}
% 规范：关键词前三字黑体小四号加宋体冒号，词用宋体小四号，分号分隔
\newcommand{\keywords}[1]{%
  \vspace{1em}\noindent
  {\heiti\zihao{-4} 关键词：}{\songti\zihao{-4} #1}%
}

%------------------------------------------------------------------
% 17. 英文摘要环境
%     B5：视唱练耳专业硕士不要求英文摘要，按导师要求决定是否加入。
%     若加入：题头 Abstract，Times New Roman 加粗小二号居中。
%------------------------------------------------------------------
\newenvironment{abstracten}{%
  \cleardoublepage
  \thispagestyle{plain}%
  {%
    \centering
    \bfseries\zihao{-2} Abstract\par
  }%
  \vspace{18pt}%
  \phantomsection
  \addcontentsline{toc}{chapter}{Abstract}%
}{%
  \cleardoublepage
}

% 英文关键词
\newcommand{\keywordsen}[1]{%
  \vspace{1em}\noindent
  {\bfseries\zihao{-4} Key Words: }{\zihao{-4} #1}%
}

%------------------------------------------------------------------
% 18. 目录
%     ctexset 已将 contentsname 设为 {目\quad 录}；\tableofcontents
%     会自动输出，章节走 ctexbook 的编号格式：
%       章级：第X章 / 绪论 / 结论 …
%       节级：第X节 …
%       条级：X、… （tocline 已在 ctexset subsection 中设置）
%------------------------------------------------------------------

%------------------------------------------------------------------
% 19. 附录：\appendixchapter{附录一}{标题}
%     规范（p.74）：
%       - "附录"二字居中排版，小二号黑体
%       - "附录一""附录二"用小三号黑体，左顶格排列，并写明附录名称
%     "附　录"页首题头只在第一个附录前输出一次，其后各附录只出各自题头。
%------------------------------------------------------------------
\newif\if@ccom@appendixhead
\@ccom@appendixheadtrue
\newcommand{\appendixchapter}[2]{%
  \cleardoublepage
  \thispagestyle{plain}%
  \if@ccom@appendixhead
  {\centering\heiti\zihao{-2}\bfseries 附\quad 录\par}%
  \vspace{18pt}%
  \global\@ccom@appendixheadfalse
  \fi
  \noindent{\heiti\zihao{-3}\bfseries #1：#2\par}%
  \vspace{12pt}%
  \phantomsection
  \addcontentsline{toc}{chapter}{#1\quad #2}%
}

%------------------------------------------------------------------
% 20. 后记（\backmatterchapter{后\quad 记}）
%     规范：题头"后记（或致谢）"，黑体小二号居中，字间空两个半角字符
%------------------------------------------------------------------
\newcommand{\backmatterchapter}[1]{%
  \cleardoublepage
  \thispagestyle{plain}%
  {%
    \centering
    \heiti\zihao{-2}\bfseries #1\par
  }%
  \vspace{18pt}%
  \phantomsection
  \addcontentsline{toc}{chapter}{#1}%
}

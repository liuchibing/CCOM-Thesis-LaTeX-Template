# ccomthesis — 中央音乐学院研究生学位论文 LaTeX 模版

按《中央音乐学院研究生学位论文写作规范》（2026 年 8 月修订）排版的 LaTeX 文档类与参考文献样式。

- `ccomthesis.cls`：论文文档类。封面、原创性声明与授权书、中英文摘要、章节标题、脚注、谱例/图表、附录、后记、页码等版式均已按规范设置。
- `ccom.bbx` / `ccom.cbx`：参考文献样式。脚注全文引用、中文/外文分节文献表、跨小类连续编号、拼音排序。

支持 **XeLaTeX** 与 **LuaLaTeX**。本包暂不发布到 CTAN，通过 GitHub/Gitee 仓库分发。

> **使用方式**：在自己的论文项目里 `\documentclass{ccomthesis}`，本仓库只作为“包”和示例的来源。请不要直接在本仓库里写作——更新模版时容易覆盖你的论文。

---

## 快速开始

```bash
# 1) 新建论文项目，把包文件与示例复制进去
mkdir my-thesis && cd my-thesis
cp /path/to/ccomthesis/{ccomthesis.cls,ccom.bbx,ccom.cbx,ccom_logo.jpg} .
cp /path/to/ccomthesis/template.tex ./main.tex
cp /path/to/ccomthesis/refs.bib .

# 2) 编译
latexmk -xelatex main.tex
```

把 `/path/to/ccomthesis` 换成本仓库在你机器上的位置。

项目里的 4 个包文件让论文项目自包含：换机器、发给同学、上传 Overleaf 都能直接编译，且不改动系统里的任何 TeX 文件。如果打算写多篇论文、不想每篇都复制，也可以选择装到用户私有的 `TEXMFHOME`——它不是发行版目录，详见「一、安装本包」。

---

## 目录结构

| 路径 | 作用 | 部署 |
|---|---|---|
| `ccomthesis.cls` | 论文文档类 | 复制到论文项目（或装入 TEXMFHOME） |
| `ccom.bbx` | 参考文献样式（文献表条目格式、分节） | 同上 |
| `ccom.cbx` | 引用样式（脚注全文引用、页码） | 同上 |
| `ccom_logo.jpg` | 封面校徽（类文件按文件名调用） | 同上 |
| `template.tex` | 论文示例/起始文件 | 复制为项目里的 `main.tex` |
| `refs.bib` | 示例参考文献库，覆盖全部条目类型 | 参考或替换 |
| `latexmkrc` | 示例 latexmk 配置（XeLaTeX、产物目录） | 可选 |
| `biber-pinyin` | 可选：biber 的 workaround 包装脚本（见第五节） | 一般不需要 |
| `tests/` | 参考文献样式的内部测试（开发用） | — |

---

## 一、安装本包：让编译器找到它

LaTeX 通过 kpathsea 查找 `.cls`、`.bbx`、`.cbx` 以及 `\includegraphics` 引用的图片；biber 只读取编译产生的 `.bcf` 和 `.bib`。本包没有发布到 CTAN，只要让下面 4 个文件出现在 LaTeX 能找到的位置即可：

```
ccomthesis.cls  ccom.bbx  ccom.cbx  ccom_logo.jpg
```

注意 `ccom_logo.jpg` 也是必需的：`\maketitlepage` 会按文件名加载校徽，缺图会报 `File 'ccom_logo.jpg' not found`。

### 方式 A：复制到论文项目（推荐）

最简单，也不改动系统里的任何 TeX 文件：把 4 个文件放进论文项目根目录（与 `main.tex` 同级）。

```bash
cp /path/to/ccomthesis/{ccomthesis.cls,ccom.bbx,ccom.cbx,ccom_logo.jpg} /path/to/my-thesis/
```

优点：

- 项目自包含。换机器、发给同学、上传 Overleaf，连同项目一起带走即可；
- 不需要环境变量、不需要管理员权限、不需要刷新文件名数据库；
- 编译命令就是普通的 `latexmk -xelatex main.tex`。

更新模版时，重新复制这 4 个文件即可。检查是否齐全：

```bash
ls ccomthesis.cls ccom.bbx ccom.cbx ccom_logo.jpg
```

若项目里同时残留旧副本，LaTeX 优先使用当前目录中的文件；可用 `kpsewhich -all ccomthesis.cls` 排查。

### 方式 B：安装到 TEXMFHOME（可选，适合写多篇论文）

如果不想在每篇论文里都复制一份，可以装到**用户私有**的 `TEXMFHOME`。

先澄清一个常见担心：**`TEXMFHOME` 不是 TeX Live 的发行版目录**。

- 发行版在 `TEXMFDIST`（macOS 上通常是 `/usr/local/texlive/2026/texmf-dist`），由 `tlmgr` 管理；
- `TEXMFHOME` 是专门给用户放个人宏包的目录（MacTeX 通常为 `~/Library/texmf`，Linux 通常为 `~/texmf`）。

下面的步骤只写入这个私有目录，**不会**运行 `tlmgr`，不会覆盖、修改或删除发行版文件，也不需要 `sudo`。卸载时删掉对应的子目录即可，系统 TeX Live 保持原样。

```bash
# 1) 确认两个目录的位置（TEXMFHOME 应指向你的主目录，而不是 /usr/local/texlive）
kpsewhich -var-value TEXMFHOME
kpsewhich -var-value TEXMFDIST
```

```bash
# 2) 建立包目录并复制文件
mkdir -p "$(kpsewhich -var-value TEXMFHOME)/tex/latex/ccomthesis"
cp /path/to/ccomthesis/{ccomthesis.cls,ccom.bbx,ccom.cbx,ccom_logo.jpg} \
   "$(kpsewhich -var-value TEXMFHOME)/tex/latex/ccomthesis/"
```

```bash
# 3) 只刷新这个私有目录的文件名数据库
mktexlsr "$(kpsewhich -var-value TEXMFHOME)"
```

```bash
# 4) 验证：四条命令都应输出文件路径
kpsewhich ccomthesis.cls
kpsewhich ccom.bbx
kpsewhich ccom.cbx
kpsewhich ccom_logo.jpg
```

若某条命令没有输出：

- 确认复制到了 `.../tex/latex/ccomthesis/` 下，文件名完全一致（区分大小写）；
- 重新运行 `mktexlsr`，或打开一个新终端再试；
- 用 `kpsewhich -all ccomthesis.cls` 查看是否有多份副本。

**更新**：重新复制 4 个文件并再次 `mktexlsr`。
**卸载**：删除 `.../tex/latex/ccomthesis/` 整个目录，再运行一次 `mktexlsr`。

### 方式 C：用 TEXINPUTS 指向本仓库（不复制）

适合本机开发或临时试用：不复制文件，让 LaTeX 直接搜索仓库目录。

```bash
export TEXINPUTS="/path/to/ccomthesis//:${TEXINPUTS:-}"
```

`//` 表示递归搜索子目录，末尾的冒号保留默认搜索路径（Windows 下分隔符为 `;`）。

如果使用 latexmk，可在项目的 `.latexmkrc` 中写：

```perl
ensure_path('TEXINPUTS', '/path/to/ccomthesis//');
```

这种方式依赖仓库的固定路径；把项目发给别人时对方也要有同样路径，因此**不建议作为协作方式**。手动运行 `biber` 时，请在 `.bcf` 所在目录执行（如 `biber main`，或 `biber build/main`），确保能找到 `.bcf` 与 `.bib`。

### 方式 D：直接在本仓库里写作（不推荐）

仓库根目录同时放着包文件和 `template.tex`，因此 `latexmk template.tex` 能直接编译。但这只适合测试模版本身；正式写作请新建项目，否则 `git pull` 更新模版时可能与论文内容冲突。

### Overleaf

1. 把 `ccomthesis.cls`、`ccom.bbx`、`ccom.cbx`、`ccom_logo.jpg` 上传到 Overleaf 项目根目录；
2. 上传或新建 `main.tex`、`refs.bib`；
3. 在 Menu → Compiler 中选择 **XeLaTeX**。

若日志提示找不到 `Times New Roman`（Overleaf 默认不提供该字体），可在导言区、`\documentclass` 之后加一行改用度量兼容的替代字体：

```latex
\setmainfont{TeX Gyre Termes}
```

这会使字形与规范指定的 Times New Roman 略有差异，正式提交前建议在本机用原字体编译核对。

### 依赖

- **TeX Live 2026**（开发和测试所用版本）；XeLaTeX 或 LuaLaTeX。
- `biblatex` + `biber`；`biblatex-gb7714-2015`（提供 `chinese-cajhss` 基础样式，TeX Live 自带，可用 `tlmgr install biblatex-gb7714-2015` 安装）。
- 其他宏包：`ctex`、`fontspec`、`geometry`、`leading`、`circledtext`、`footmisc`、`newfloat`、`caption`、`tabularray`、`graphicx`、`changepage`、`emptypage`、`hyperref`、`bookmark`、`xstring`。
- 字体：英文 Times New Roman（Windows/macOS 一般已有；Linux 需自行安装微软核心字体，或在导言区用 `\setmainfont` 覆盖）。中文由 `ctex` 自动选择（Windows 宋体/黑体、macOS Songti SC/Heiti SC、Linux Fandol）；也可用 `\documentclass[master,fontset=fandol]{ccomthesis}` 指定字体集。

---

## 二、新建论文项目

### 2.1 从示例起步

```bash
mkdir my-thesis
cd my-thesis

# 包文件（若已按「方式 A」复制到项目，可跳过这一行）
cp /path/to/ccomthesis/{ccomthesis.cls,ccom.bbx,ccom.cbx,ccom_logo.jpg} .

# 示例论文与文献库
cp /path/to/ccomthesis/template.tex ./main.tex
cp /path/to/ccomthesis/refs.bib .
```

打开 `main.tex`，至少修改以下几项：

```latex
\documentclass[master]{ccomthesis}   % 博士：doctor
\title{论文题目}
\author{姓名}
\studentid{学号}
\department{所在院系}
\major{研究方向}
\supervisor{导师姓名\enspace 教授}
\submitdate{20\enspace\enspace 年\enspace\enspace 月}
\addbibresource{refs.bib}            % 换成自己的 .bib
```

`refs.bib` 可以整个替换为自己的文献库，也可以保留作格式参考。

### 2.2 编译

XeLaTeX（默认推荐）：

```bash
latexmk -xelatex main.tex
```

LuaLaTeX（使用 `lyluatex` 内嵌 LilyPond 谱例时必须）：

```bash
latexmk -lualatex main.tex
```

latexmk 会自动识别 `biblatex` 并调用 `biber`，通常无需手动跑多次。

如果希望固定编译器和产物目录，在项目里新建 `.latexmkrc`：

```perl
$pdf_mode = 5;          # 5 = XeLaTeX；LuaLaTeX 改为 4
$out_dir = 'build';     # 产物集中到 build/；不需要可删
```

之后直接运行：

```bash
latexmk main.tex
```

清理辅助文件：

```bash
latexmk -c
```

不用 latexmk 时，手动顺序为：

```bash
xelatex main
biber main
xelatex main
xelatex main
```

若设置了 `$out_dir`，手动编译需相应加 `-output-directory=build`，并让 biber 指向 `build/main`。

### 2.3 使用 LuaLaTeX 与内嵌谱例

`lyluatex` 只能在 LuaLaTeX 下工作。在 `main.tex` 导言区取消注释：

```latex
\usepackage[tmpdir=build/tmp-ly-\jobname]{lyluatex}
```

并用 `latexmk -lualatex main.tex` 编译（或在 `.latexmkrc` 中设 `$pdf_mode = 4`）。正文中的用法：

```latex
\begin{score}[htbp]
  \caption{谱例名称}
  \lilypondfile{example.ly}
\end{score}
```

不用 LilyPond 时，也可以在 `score` 环境中用 `\includegraphics{example-score.pdf}` 插入现成谱例图片。

---

## 三、文档类 `ccomthesis.cls`

### 3.1 类选项

| 选项 | 说明 |
|---|---|
| `master` | 硕士学位论文（默认） |
| `doctor` | 博士学位论文 |
| 其他 | 原样传给底层的 `ctexbook`，例如 `fontset=fandol` |

```latex
\documentclass[master]{ccomthesis}
\documentclass[doctor]{ccomthesis}
\documentclass[master,fontset=fandol]{ccomthesis}
```

### 3.2 封面信息命令

| 命令 | 含义 |
|---|---|
| `\title{…}` | 论文题目（封面、声明页、授权书中自动出现） |
| `\author{…}` | 作者姓名 |
| `\studentid{…}` | 学号 |
| `\department{…}` | 所在院系 |
| `\major{…}` | 研究方向 |
| `\supervisor{…}` | 导师姓名 |
| `\submitdate{…}` | 提交时间（示例：`20\enspace\enspace 年\enspace\enspace 月`） |

### 3.3 全文骨架

```latex
\documentclass[master]{ccomthesis}
% ……封面信息、\addbibresource……

\begin{document}

\pagenumbering{Alph}
\maketitlepage          % 封面
\makedeclarationpage    % 原创性声明 + 授权书 I/II

\frontmatter            % 罗马数字页码
\begin{abstract}
  中文摘要正文。
  \keywords{关键词1；关键词2；关键词3}
\end{abstract}

% \begin{abstracten}
%   English abstract.
%   \keywordsen{Keyword 1; Keyword 2; Keyword 3}
% \end{abstracten}

\tableofcontents
% \listof{score}{谱例目录}

\specialchapter{绪\quad 论}
绪论正文……

\mainmatter             % 阿拉伯数字页码，从第 1 章起为第 1 页
\chapter{第一章标题}
\section{第一节标题}
\subsection{第一条标题}
正文……

\specialchapter{结\quad 论}
结论正文……

\backmatter
\specialchapter{参\enspace 考\enspace 文\enspace 献}
\printbibliography

% \appendixchapter{附录一}{附录标题}
% 附录内容……

\backmatterchapter{后\quad 记}
致谢正文……

\end{document}
```

### 3.4 前置部分

| 命令/环境 | 行为 |
|---|---|
| `\maketitlepage` | 生成封面：校徽、学位类型（硕士/博士）、题目、信息表。使用 `titlepage` 环境，不编页码。 |
| `\makedeclarationpage` | 生成原创性声明、使用授权书 I/II，含签名与日期空位。 |
| `abstract` 环境 | 中文摘要。题头“论文摘要”，黑体小二号居中，自动写入目录，从右页起。结尾用 `\keywords{…}` 输出“关键词：”。 |
| `abstracten` 环境 | 英文摘要。题头 Abstract，加粗小二号居中，自动写入目录。结尾用 `\keywordsen{…}` 输出 “Key Words:”。专业硕士是否要求按学院/导师规定。 |
| `\tableofcontents` | 目录。题头由类设置为“目　录”。 |
| `\listof{score}{谱例目录}` | 谱例目录（使用过 `score` 环境时才需要）。 |
| `\specialchapter{…}` | 无编号特殊章：黑体小二号居中，自动写入目录，强制从右页起。用于绪论、结论、参考文献、后记等。 |

摘要与目录均从右页（奇数页）起；`\cleardoublepage` 产生的空白页不印页码。

### 3.5 正文

- 章：`\chapter{…}` → “第一章　……”（中文数字），宋体三号居中，每章从右页起。
- 节：`\section{…}` → “第一节　……”，宋体小三号居中。
- 条：`\subsection{…}` → “一、……”，宋体四号，左缩进两字。
- 正文：宋体小四号，固定行距 20 磅，首行缩进两字。
- 页边距：左/右 3.2 cm，上 2.8 cm，下 2.5 cm；页脚距 1.1 cm。
- 页码：页面底端居中；`\frontmatter` 用小写罗马数字，`\mainmatter` 从 1 起用阿拉伯数字。

脚注自动使用带圈数字（①②③……），每页重新计数，宋体小五号：

```latex
正文中的脚注\footnote{脚注内容}。
```

图表题名中如需脚注，用 `\footnotemark` + `\footnotetext` 组合。

### 3.6 图、表、谱例

图、表、谱例统一按“章-序”编号（1-1、1-2……）。

```latex
\begin{figure}[htbp]
  \centering
  \includegraphics[width=0.8\linewidth]{figure.pdf}
  \caption{图题（图下方居中，小四号黑体）}
  \label{fig:example}
\end{figure}

\begin{table}[htbp]
  \centering
  \begin{tblr}{colspec={ll}}
    ...
  \end{tblr}
  \caption{表题（表格上方居中，小四号黑体）}
  \label{tab:example}
\end{table}

\begin{score}[htbp]
  \caption{谱例名称（左上方，左缩进两字，小四号黑体）}
  \lilypondfile{example.ly}   % 或 \includegraphics{example-score.pdf}
  \label{score:example}
\end{score}
```

- `score` 是由 `newfloat` 定义的独立浮动体，可用 `\listof{score}{谱例目录}` 生成谱例目录。
- 表格推荐使用 `tabularray`（类已加载）。跨页长表格会自动显示“（续表）”和“接下页”。

### 3.7 后置部分

| 命令 | 行为 |
|---|---|
| `\appendixchapter{附录一}{标题}` | 输出附录。“附　录”题头只在第一个附录前出现一次；每个附录以“附录一：标题”小三号黑体左顶格开始，并写入目录。多个附录连续使用该命令。 |
| `\backmatterchapter{后\quad 记}` | 后记/致谢题头，黑体小二号居中，写入目录，从右页起。 |
| `\printbibliography` | 参考文献表，详见第四节。 |

### 3.8 其他版式细节

- PDF 书签带章节编号；题头中的 `\quad`/`\enspace` 在书签里显示为普通空格，不会产生 hyperref 警告。
- 类已加载 `hyperref`、`bookmark`，一般无需重复加载。
- 页眉为空（`plain` 页面样式），页码只在页脚居中。规范未要求页眉；如需添加，可在导言区自行改用 `headings` 并配置。

---

## 四、参考文献样式 `ccom`

### 4.1 加载方式

文档类已经完成以下设置，**不要**在导言区重复 `\usepackage{biblatex}`：

```latex
% 类内部等价设置
\usepackage[
  backend    = biber,
  style      = ccom,
  gbnamefmt  = fullname,
  sortlocale = zh__pinyin,
  sorting    = nyt,
]{biblatex}
```

你只需要在导言区添加文献库：

```latex
\addbibresource{refs.bib}          % 可多次使用，添加多个 .bib
```

参考文献字体由类设为宋体小五号。

> 高级用法：`ccom.bbx` / `ccom.cbx` 本身是标准的 biblatex 样式文件，也可以在非本类的文档中通过 `style=ccom` 加载；但脚注带圈、文献表字体等版式由 `ccomthesis.cls` 设置，脱离本类时需自行补齐。

### 4.2 引用：`\footfullcite` 与 `\fullcite`

正文引用使用**脚注全文引用**，页码写在引用处：

```latex
……如于润洋所论\footfullcite[56]{yu2000}。
……相关讨论见黄翔鹏\footfullcite[10-11]{huang1995}。
……不涉及具体页码时\footfullcite{dahlhaus1978}。
```

需要把整条文献直接排在正文（不放进脚注）时，用 `\fullcite`，参数与 `\footfullcite` 相同，输出样式也完全一致——`\footfullcite` 就是 `\fullcite` 的脚注版，两者共用同一套代码：

```latex
……详见\fullcite[56]{yu2000}。
```

输出规则（两种命令相同）：

| 情形 | 输出 |
|---|---|
| 中文条目 + 页码 | 脚注末为“……，第 56 页。” |
| 中文条目 + 页码范围 | “第 10-11 页。” |
| 英文条目 + 单页 | `p.12` |
| 英文条目 + 页码范围 | `pp.20-35` |
| 中文条目 | 条目末尾补中文句号“。” |
| 英文条目 | 条目末尾补英文句点“.” |

- 页码只写在引用处；文献表中的条目本身不再重复该页码。对图书，建议**不要**在 `.bib` 里写 `pages`，引用时用 `[页码]` 给出即可。
- 脚注编号为带圈数字，每页重新计数。
- 基础样式还提供 `\cite`、`\textcite` 等 biblatex 命令，但本模版按规范只保证 `\footfullcite` 与 `\fullcite` 的排版效果。

### 4.3 文献表

```latex
\backmatter
\specialchapter{参\enspace 考\enspace 文\enspace 献}
\printbibliography
```

- `\printbibliography` **不带选项**（含空选项 `[]`）时，自动转发到 `\printccombibliography`，输出规范分节版式。
- 带选项时（如 `keyword=…`、`title=…`、`check=…`）保持 biblatex 原语义，可用于生成专题文献表。
- 也可直接调用 `\printccombibliography`。
- “参考文献”这四个字的题头需要自己用 `\specialchapter{参\enspace 考\enspace 文\enspace 献}` 输出（字间各空一个半角字符）；`\printbibliography` 只负责其下的分类标题与条目。

分节结构：

```
一、中文参考文献
  （一）著作      专著、编著、译著、论文集
  （二）论文      期刊、析出文献、词条、学位论文、报纸
  （三）古籍      entrysubtype = {classic}
  （四）其他      电子文献、报告、手册、杂项
二、外（英）文参考文献
```

- 中文四小类**连续编号**；外文部分**重新从 1 起**。
- 某类没有条目时，该类标题自动隐藏；整个中文或外文部分为空时，对应一级标题也隐藏。
- 序号标签栏宽度按该节最大序号自动量取，文献数量超过 99 条也不会错位。

### 4.4 条目类型与字段约定

| 情形 | 写法 | 输出要点 |
|---|---|---|
| 中文条目 | `language = {chinese}`（推荐）；也可写 `userd = {chinese}` | 决定标点、页码格式与所属分节。基础样式会由 `language` 自动生成 `userd`。 |
| 英文条目 | 不写 `language`（或写 `english`） | 名姓全称（`gbnamefmt=fullname`），页码 `p.` / `pp.`。 |
| 译著 | `translator = {顾连理 and 张洪岛 and …}` | 译者全列，不截断；“译”后不加句点。 |
| 译著校订者 | `editor = {杨燕迪}, editortype = {校订}` | 输出“杨燕迪校订”。 |
| 期刊论文 | `@article` + `journaltitle` + `year` + `number` + `pages` | 中文“1995年第3期”；英文 `2003, 47(2), pp.151-179`。 |
| 析出文献 | `@incollection` + `booktitle` + `editor` + `pages` | “载于田联韬编《民族音乐论文集》”；编者与书名之间不加标点。 |
| 学位论文 | `@thesis` + `type = {硕士学位论文}` + `institution` + `address` + `year` | 类型文字原样输出。 |
| 报纸 | `@newspaper` + `journaltitle` + `date` + `number`（期）+ `pages`（版次） | “2002年11月21日第46期第3版”。 |
| 古籍 | `@book` + `entrysubtype = {classic}` | 归入“（三）古籍”；版次位置按规范调整。 |
| 国籍 / 朝代 | `author+an:nation = {1="汉"}` | 在作者名前输出〔汉〕；注解值必须用双引号，多作者写作 `{1="唐"; 2="宋"}`。 |
| 电子文献 | `@online` + `url` + `urldate` | 中文“访问于 2023年8月15日”；英文 `accessed …`。 |
| 词典词条 | `@inreference` + `title` + `booktitle` + `editor` + `edition`（整数）+ `volume` + `pages` | `"Violoncello", in Stanley Sadie (edited), The New Grove … (Second edition), London: …, 2001, vol. 26, p.750.` |

几个容易出错的例子：

```bibtex
% 译著：国籍标注、译者、校订者
@book{lang2001,
  author           = {保罗·亨利·朗},
  author+an:nation = {1="美"},
  title            = {西方文明中的音乐},
  translator       = {顾连理 and 张洪岛 and 杨燕迪 and 汤亚汀},
  editor           = {杨燕迪},
  editortype       = {校订},
  address          = {贵阳},
  publisher        = {贵州人民出版社},
  year             = {2001},
  language         = {chinese},
}

% 报纸：number = 期号，pages = 版次
@newspaper{shi2002,
  author       = {史君良},
  title        = {围绕旋律婉转歌唱},
  journaltitle = {音乐周报},
  date         = {2002-11-21},
  number       = {46},
  pages        = {3},
  language     = {chinese},
}

% 古籍：朝代标注
@book{sima1974,
  author           = {司马迁},
  author+an:nation = {1="汉"},
  title            = {史记},
  address          = {北京},
  publisher        = {中华书局},
  year             = {1974},
  entrysubtype     = {classic},
  language         = {chinese},
}

% 英文词典词条
@inreference{violoncello2001,
  title     = {Violoncello},
  booktitle = {The New Grove Dictionary of Music and Musicians},
  editor    = {Sadie, Stanley},
  edition   = {2},
  address   = {London},
  publisher = {Macmillan Publishers Ltd.},
  year      = {2001},
  volume    = {26},
  pages     = {750},
}
```

完整示例（覆盖中文著作/期刊/古籍/析出/报纸、英文著作/论文/词条、电子文献、学位论文）见仓库中的 `refs.bib`。

#### 国籍 / 朝代标注

规范要求译著在作者名前标注国籍、清代以前的作者标注朝代，均用六角括号：〔美〕保罗·亨利·朗、〔汉〕司马迁。样式用 biblatex 的[数据注解](https://mirrors.ctan.org/macros/latex/contrib/biblatex/doc/biblatex.pdf)（data annotation）表达，不把括号写进姓名：

```bibtex
author           = {司马迁},
author+an:nation = {1="汉"},          % 1 = 第 1 位作者
```

- 注解值必须用**双引号**（字面注解）。写成 `1=汉` 会被当作关键字注解，不会输出。
- 多作者逐个标注：`author+an:nation = {1="唐"; 2="宋"}`，输出“〔唐〕王甲乙、〔宋〕李丙丁”。
- 只对注明了 `nation` 的人名输出〔〕；编者、译者不受影响。
- 姓名本身保持干净，排序（拼音）、姓名哈希与消歧都不受标注影响。旧写法 `author = {{〔汉〕司马迁}}` 仍能照常输出，但排序键会带上括号，不建议继续使用。

### 4.5 知网（CNKI）导出的条目

知网导出的 BibTeX 可以原样粘贴进 `.bib`，不必手工改写。学位论文导出形如：

```bibtex
@mastersthesis{1023705654.nh,
  author = {周婧怡},
  title  = {姚晨"新文人音乐"创作技法研究},
  school = {江西师范大学},
  year   = {2023}
}
```

样式对此的处理：

- `@mastersthesis`、`@phdthesis` 自动转为 `@thesis`，分别输出“硕士学位论文”“博士学位论文”；`school` 自动转为 `institution`（培养单位）。
- 知网期刊条目的 `journal` 自动转为 `journaltitle`，`address` 自动转为 `location`。
- 未写 `language` 时，按题名（其次是作者）中的汉字自动判定为中文条目，排入中文部分。
- 题名中的成对直引号 `"……"` 若引号内含汉字，自动转为中文引号 `“……”`；外文题名中的直引号不受影响。
- 学位论文不必手工补 `type = {硕士学位论文}`；如需覆盖，自行添加 `type` 域即可。

### 4.6 排序与编号

- 排序：`sortlocale = zh__pinyin`、`sorting = nyt`（姓名—年—题名），中文按拼音排序。
- 编号：样式自定义计数器，只给实际输出的条目编号；中文四小类连续，外文独立。
- 若需要临时改变排序或其它 biblatex 选项，可在导言区用 `\ExecuteBibliographyOptions{…}`，但一般无需改动。

### 4.7 常见问题

| 现象 | 原因与处理 |
|---|---|
| 引用显示 `[?]` 或“未定义” | 尚未运行 biber，或 `.bbl` 为空。按 `xelatex → biber → xelatex → xelatex` 顺序编译。 |
| 参考文献表为空、`.bbl` 为 0 字节 | 先看 `.blg` 日志；若提示 `Unicode::Collate::CJK::Pinyin` 或 `zh_pin.pl` 找不到，见第五节。 |
| 中文条目排到了外文部分 | 缺少 `language = {chinese}`（或 `userd = {chinese}`）。 |
| 编译报 `File 'ccom_logo.jpg' not found` | 校徽没有装进搜索路径；把 `ccom_logo.jpg` 与类文件放在一起，或放进项目根目录。 |
| 报 `Times New Roman` 找不到 | 系统缺字体；安装字体，或在导言区 `\setmainfont{…}` 覆盖。 |
| 更新模版后仍是旧版式 | `kpsewhich -all ccomthesis.cls` 检查是否有多份副本；项目目录中的旧文件会优先。 |

---

## 五、`biber-pinyin`：可选 workaround

**只有在 biber 报错时才需要这一节。** 正常情况下请直接使用 `biber`，不要启用本包装脚本。

### 症状

在 macOS + TeX Live 2026 的单文件 PAR 版 biber 2.22 上，可能出现：

- biber 报错找不到 `Unicode/Collate/CJK/Pinyin.pm`，或提示 `zh_pin.pl` 无法加载；
- `.bbl` 生成为 0 字节，参考文献表为空；
- 正文引用显示为未定义。

原因是该版 biber 打包时把 `Unicode/Collate/CJK` 目录写成了 `CJK;lib/Unicode/Collate/CJK`，分号被当作路径分隔符，导致 `sortlocale=zh__pinyin` 所需的拼音排序模块加载失败。

### 解决

1. 把仓库中的 `biber-pinyin` 复制到论文项目根目录（或任意可写目录），并赋予执行权限：

```bash
cp /path/to/ccomthesis/biber-pinyin .
chmod +x biber-pinyin
```

2. 在项目的 `.latexmkrc` 中让 latexmk 改用该包装脚本：

```perl
$biber = './biber-pinyin %O %S';
```

如果脚本放在别处，写绝对路径：

```perl
$biber = '/path/to/biber-pinyin %O %S';
```

3. 之后照常 `latexmk -xelatex main.tex`。

手动编译时：

```bash
./biber-pinyin main
```

### 说明

- 脚本首次运行会在**自身所在目录**建立 `.biber-cache/`，把 biber 的 PAR 缓存导向该目录，并自动修正错误的 CJK 路径；之后复用已修复的缓存，操作是幂等的。
- 该缓存只在本机有效，请加入 `.gitignore`，不要提交：

```gitignore
.biber-cache/
```

- 可用环境变量 `BIBER_CACHE_DIR` 指定其他缓存位置：

```bash
BIBER_CACHE_DIR="$HOME/.cache/biber-pinyin" ./biber-pinyin main
```

- 这是针对特定 biber 打包问题的 workaround。更新 biber / TeX Live 后问题若已消失，请移除 `.latexmkrc` 中的 `$biber` 一行，恢复使用系统自带的 `biber`。

---

## 六、样式测试（开发用）

`tests/` 下是参考文献样式的独立测试套件，不依赖 `ccomthesis.cls`：

```bash
cd tests
zsh build.sh
zsh check.sh
```

`build.sh` 会编译 `test.tex`、`test-empty.tex`、`test-120.tex`，`check.sh` 用 24 项断言对照规范检查输出（中文著作/期刊/古籍/析出/报纸、英文著作/论文/词条、电子文献、空类隐藏、编号与标签宽度等）。测试脚本需要 zsh（macOS 自带），并把上一级目录加入 `TEXINPUTS` 以找到 `ccom.bbx` / `ccom.cbx`。

---

## 七、与规范的对应情况

<details>
<summary>已实现（点击展开）</summary>

| 规范要求 | 实现 |
|---|---|
| 封面：校徽、学位类型、题目、信息表 | `\maketitlepage` |
| 原创性声明 + 授权书（备签） | `\makedeclarationpage` |
| 中文摘要题头：黑体小二号居中 | `abstract` 环境 |
| 摘要字数提示（视唱练耳：300–500 字） | 模版注释 |
| 正文：宋体小四号，行距固定 20 磅 | 类文件 |
| 有编号章：宋体三号居中 | `\chapter` |
| 有编号节：宋体小三号居中 | `\section` |
| 条：宋体四号左缩进 | `\subsection` |
| 无编号特殊章：黑体小二号居中，从右页起 | `\specialchapter` |
| 页码：宋体小四号阿拉伯数字，底端居中 | `plain` 页面样式 |
| 脚注：带圈数字，每页重新计数 | `circledtext` + `footmisc` |
| 图/表/谱例编号：章-序（1-1、1-2…） | 类文件重定义 |
| 谱例环境 + 编号 | `score` 浮动体 |
| 谱例题名：左上方，左缩进两字，小四号黑体 | `caption` 配置 |
| 图题：图下方居中，小四号黑体 | `caption` 配置 |
| 表题：表格上方居中，小四号黑体 | `caption` 配置 |
| 参考文献：分节、连续编号、拼音排序 | `ccom.bbx` |
| 参考文献题头：字间各空一个半角字符 | `参\enspace 考\enspace 文\enspace 献` |
| 参考文献大类/子类标题：小四号 | `ccom.bbx` 的 `\ccom@bibhead` |
| 附录：“附录”小二居中；“附录一”小三左顶格并写名称 | `\appendixchapter` |
| 绪论编罗马数字页码（正文从第一章起第 1 页） | 模版置于 `\frontmatter` |
| 章题与其后正文间距空两行 | `afterskip=30pt`（实测约 42pt） |
| 脚注引用：中文末尾句号，页码“第×页” | `ccom.cbx` |
| XeLaTeX / LuaLaTeX 双引擎 | 类文件条件分支 |

</details>

<details>
<summary>仍需人工核对 / 按学院要求调整（点击展开）</summary>

| 项目 | 说明 |
|---|---|
| 封面信息行字号 | 按规范附件 4 图样取小四号（`\zihao{-4}`）；如研究生部样稿另有要求再调。 |
| 双面打印首页右置 | `\cleardoublepage` 已加入各前置环境；实际打印时确认中英文摘要、目录的首页从右页起。 |
| 页眉 | 规范未明确要求内容，模版使用 `plain`（无页眉）；如需加页眉，改用 `\pagestyle{headings}` 并配置。 |
| 图表题名中脚注 | 需用 `\footnotemark` + `\footnotetext` 封装。 |
| 授权书 I/II | 规范附件 2/3 使用“使用授权书Ⅰ/Ⅱ”；U+2160/U+2161 在 Times New Roman 与 Songti SC 中缺字形，现用拉丁大写 I/II 排印。 |

</details>

---

## 参考

- 《中央音乐学院研究生学位论文写作规范》2026 年 8 月修订版。该文件版权归学院所有，本仓库不转载，请至学院官网研究生部公告栏查找原文。
- [biblatex-gb7714-2015](https://github.com/hushidong/biblatex-gb7714-2015)（`chinese-cajhss` 基础样式）

---

## 作者

LIU Chibing — 设计、实现与维护。部分代码、文档与测试在AI协助下完成。

---

## 许可

本仓库的 LaTeX 代码以 [LaTeX Project Public License 1.3c](https://www.latex-project.org/lppl.txt)（或以后版本）发布，见 `LICENSE.txt`。允许使用、修改和再分发，要求修改后的文件改名，以免与他人版本混淆。

校徽 `ccom_logo.jpg` 与规范 PDF 不在该许可范围内，版权归中央音乐学院所有，见 `NOTICE`。

如果你在论文里用了本模版并公开发布了论文，欢迎在致谢或文末提一句模版来源；这不是许可要求。

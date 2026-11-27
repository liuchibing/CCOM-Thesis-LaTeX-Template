# latexmkrc — ccomthesis 示例配置
#
# 本文件用于在仓库根目录编译 template.tex，也可复制到自己的论文项目。
# 如果 ccomthesis 已复制到项目根目录或安装到 TEXMFHOME，自己的项目通常只需要：
#
#   $pdf_mode = 5;        # XeLaTeX；LuaLaTeX（lyluatex）改为 4
#   $out_dir = 'build';
#
$pdf_mode = 5;

# 产物集中到 build/，保持项目根目录整洁；不需要可删除本行
$out_dir = 'build';

# 仓库根目录的 ccomthesis.cls / ccom.bbx / ccom.cbx 与本文件同级，
# 需把当前目录加入搜索路径。包文件已复制到本项目根目录或安装到 TEXMFHOME 时可删除本行。
ensure_path('TEXINPUTS', './');

# 可选：仅当 biber 报 Unicode::Collate::CJK 缺失、.bbl 为 0 字节时启用
# （见 README 第五节）。把 biber-pinyin 放在项目根目录后取消注释：
# $biber = './biber-pinyin %O %S';

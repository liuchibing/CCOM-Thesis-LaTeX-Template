# 在 tests/ 下用 latexmk 编译时使用：
#   cd tests && latexmk test.tex
#
# 样式文件（ccom.bbx/ccom.cbx）在项目根，把上一级加入搜索路径
$ENV{'TEXINPUTS'} = '../:' . ($ENV{'TEXINPUTS'} || '');

# 使用项目本地的 biber-pinyin wrapper，修复 TeX Live 2026 biber PAR 包的
# Unicode::Collate::CJK 路径 bug，使 sortlocale=zh__pinyin 正常工作。
$biber = '../biber-pinyin %O %S';

# XeLaTeX 编译器（ctex + fontspec 必需）
$pdf_mode = 5;

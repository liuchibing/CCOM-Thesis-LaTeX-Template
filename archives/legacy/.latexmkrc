# 使用项目本地的 biber-pinyin wrapper，修复 TeX Live 2026 biber PAR 包的
# Unicode::Collate::CJK 路径 bug，使 sortlocale=zh__pinyin 正常工作。
$biber = './biber-pinyin %O %S';

# XeLaTeX 编译器（视需要取消注释）
# $pdf_mode = 5;  # xelatex -> .xdv -> .pdf
# $xelatex = 'xelatex -interaction=nonstopmode %O %S';

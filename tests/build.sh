#!/bin/zsh
# 编译 tests/ 下的测试用例，并在 tests/ 生成 check.sh 断言的 .txt
# 样式文件在项目根，需把上一级加入 TEXINPUTS
export TEXINPUTS="..:${TEXINPUTS}"
BIBER=../biber-pinyin

build() {  # build <jobname>
  xelatex -interaction=nonstopmode "$1.tex" >/dev/null 2>&1
  $BIBER "$1" >/dev/null 2>&1
  xelatex -interaction=nonstopmode "$1.tex" >/dev/null 2>&1
  xelatex -interaction=nonstopmode "$1.tex" >/dev/null 2>&1
  [ -f "$1.pdf" ] && pdftotext -layout "$1.pdf" "$1.txt"
}

# 主用例（全文献类型 + 脚注 + 文献表）
build test

if [ -f test.pdf ]; then
  sed -n '/脚注/,$p' test.txt | head -60
else
  grep -n "^!" -A5 test.log | head -30
fi

# 空类用例（古籍、其他两类为空时不应输出标题）
build test-empty

# 知网导出用例（@mastersthesis/@phdthesis + school + 直引号）
build test-cnki

# 题名内书名号用例（外层《》内的《》应改单书名号〈〉）
build test-bookmarks

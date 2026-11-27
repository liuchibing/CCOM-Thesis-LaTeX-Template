#!/bin/zsh
# 编译各文科样式并抽取文本
cd "$(dirname "$0")"
set -e
styles=(
  "chinese-css|,gbfootbib=true,gbfnperpage=true"
  "chinese-css|,"
  "chinese-cajhss|,"
  "chinese-cajhssay|,"
  "chinese-erj|,"
  "chinese-jmw|,"
  "chinese-molc|,"
  "gb7714-2015|,"
)
for item in $styles; do
  style="${item%%|*}"
  opts="${item#*|}"
  tag="${style}-${opts//[^a-z]/}"
  tag="${tag%-}"
  dir="build-${tag}"
  mkdir -p "$dir"
  cp test.bib "$dir/"
  cat > "$dir/main.tex" <<EOF
\\def\\stylename{${style}}
\\def\\styleopts{${opts}}
\\input{../template.tex}
EOF
  ( cd "$dir" && xelatex -interaction=nonstopmode main.tex >/dev/null 2>&1 || true
    biber main >/dev/null 2>&1 || true
    xelatex -interaction=nonstopmode main.tex >/dev/null 2>&1 || true
    xelatex -interaction=nonstopmode main.tex >/dev/null 2>&1 || true )
  if [ -f "$dir/main.pdf" ]; then
    pdftotext -layout "$dir/main.pdf" "$dir/main.txt" 2>/dev/null || true
    echo "=== ${style} ${opts} ==="
    sed -n '/一、正文引注测试/,$p' "$dir/main.txt" | head -40
    echo
  else
    echo "!!! ${style} ${opts} failed"
    tail -20 "$dir/main.log" 2>/dev/null
  fi
done
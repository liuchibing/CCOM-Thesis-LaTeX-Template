#!/bin/zsh
cd "$(dirname "$0")"
styles=(
  "chinese-css|,gbfootbib=true,gbfnperpage=true,sortlocale=en_US"
  "chinese-cajhss|,sortlocale=en_US"
  "chinese-cajhssay|,sortlocale=en_US"
  "chinese-erj|,sortlocale=en_US"
  "chinese-jmw|,sortlocale=en_US"
  "chinese-molc|,sortlocale=en_US"
  "gb7714-2015|,"
)
for item in $styles; do
  style="${item%%|*}"
  opts="${item#*|}"
  tag="${style}${${opts//,/-}//=/_}"
  dir="out-${tag}"
  mkdir -p "$dir"
  cp test.bib "$dir/"
  cat > "$dir/main.tex" <<EOF
\\def\\stylename{${style}}
\\def\\styleopts{${opts}}
\\input{../template.tex}
EOF
  ( cd "$dir"
    xelatex -interaction=nonstopmode main.tex >/dev/null 2>&1 || true
    biber main >/dev/null 2>&1 || true
    xelatex -interaction=nonstopmode main.tex >/dev/null 2>&1 || true
    xelatex -interaction=nonstopmode main.tex >/dev/null 2>&1 || true )
  if [ -f "$dir/main.pdf" ]; then
    pdftotext -layout "$dir/main.pdf" "$dir/main.txt" 2>/dev/null || true
    echo "== $style $opts : bbl $(wc -c < $dir/main.bbl 2>/dev/null) bytes, txt ok"
  else
    echo "== $style FAILED"
  fi
done
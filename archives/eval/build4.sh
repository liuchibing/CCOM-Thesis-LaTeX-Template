#!/bin/zsh
cd "$(dirname "$0")"
styles=(
  "chinese-css|,gbfootbibfmt=true,sortlocale=en_US"
  "chinese-css|,gbfootbib=true,gbfnperpage=true,sortlocale=en_US"
  "chinese-cajhss|,sortlocale=en_US"
  "chinese-jmw|,sortlocale=en_US"
  "chinese-molc|,sortlocale=en_US"
)
for item in $styles; do
  style="${item%%|*}"
  opts="${item#*|}"
  tag="${style}${${opts//,/-}//=/_}"
  dir="r3-${tag}"
  mkdir -p "$dir"
  cp test.bib "$dir/"
  cat > "$dir/main.tex" <<EOF
\\def\\stylename{${style}}
\\def\\styleopts{${opts}}
\\input{../template3.tex}
EOF
  ( cd "$dir"
    xelatex -interaction=nonstopmode main.tex >/dev/null 2>&1 || true
    biber main >/dev/null 2>&1 || true
    xelatex -interaction=nonstopmode main.tex >/dev/null 2>&1 || true
    xelatex -interaction=nonstopmode main.tex >/dev/null 2>&1 || true )
  if [ -f "$dir/main.pdf" ]; then
    pdftotext -layout "$dir/main.pdf" "$dir/main.txt" 2>/dev/null || true
    echo "== $style $opts ok"
  else
    echo "== $style FAILED"
  fi
done
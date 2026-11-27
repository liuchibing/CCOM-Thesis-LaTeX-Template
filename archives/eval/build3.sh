#!/bin/zsh
cd "$(dirname "$0")"
styles=(
  "chinese-css|,gbfootbib=true,gbfnperpage=true,sortlocale=en_US,gbnamefmt=fullname"
  "chinese-cajhss|,sortlocale=en_US,gbnamefmt=fullname"
  "chinese-jmw|,sortlocale=en_US,gbnamefmt=fullname"
  "chinese-cajhss|,sortlocale=en_US,sorting=gb7714-2015"
)
for item in $styles; do
  style="${item%%|*}"
  opts="${item#*|}"
  tag="${style}${${opts//,/-}//=/_}"
  dir="r2-${tag}"
  mkdir -p "$dir"
  cp test2.bib "$dir/"
  cat > "$dir/main.tex" <<EOF
\\def\\stylename{${style}}
\\def\\styleopts{${opts}}
\\input{../template2.tex}
EOF
  ( cd "$dir"
    xelatex -interaction=nonstopmode main.tex >/dev/null 2>&1 || true
    biber main >/dev/null 2>&1 || true
    xelatex -interaction=nonstopmode main.tex >/dev/null 2>&1 || true
    xelatex -interaction=nonstopmode main.tex >/dev/null 2>&1 || true )
  if [ -f "$dir/main.pdf" ]; then
    pdftotext -layout "$dir/main.pdf" "$dir/main.txt" 2>/dev/null || true
    echo "== $style $opts : bbl $(wc -c < $dir/main.bbl 2>/dev/null)"
  else
    echo "== $style FAILED"
  fi
done
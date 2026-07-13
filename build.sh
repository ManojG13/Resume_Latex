#!/bin/bash
# Compile both resumes and remove all build artifacts, keeping only .tex and .pdf

compile() {
  local dir="$1"
  local file="$2"
  echo "Building: $file"
  cd "$dir"
  latexmk -pdf -silent "$file"
  latexmk -c "$file"
  rm -f *.fls *.fdb_latexmk *.synctex.gz *.dvi *.ps *.nav *.snm *.vrb *.lof *.lot *.idx *.ind *.ilg *.bcf *.run.xml *.xdv
  cd - > /dev/null
  echo "Done: $file"
}

BASE="/Users/manojgogu/Documents/Resume_Latex"

compile "$BASE/Manoj-Product Manager-Resume" "Manoj-Product Manager-Resume.tex"
compile "$BASE/Manoj-Software Engineer-Resume" "Manoj-Software Engineer-Resume.tex"

echo "Both resumes built successfully."

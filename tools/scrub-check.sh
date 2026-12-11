#!/bin/sh
# scrub-check.sh <file>
# Checks a shared note for private content. POSIX sh; macOS and Linux.
# Exit 1 and print each offending line if it finds: emails, URLs, @handles,
# #channel names, digits, currency (symbols, MXN/USD/EUR), or runs of 2+
# Capitalized words not at sentence start (heuristic, printed as a warning).
# Exit 0 and print "limpio" otherwise.

[ -f "$1" ] || { echo "uso: tools/scrub-check.sh <archivo>" >&2; exit 2; }
f=$1
bad=0

# check <label> <pattern>: print each matching line (with number) under label.
check() {
  out=$(grep -nE -- "$2" "$f")
  if [ -n "$out" ]; then
    printf '%s\n%s\n' "$1" "$out"
    bad=1
  fi
}

check "correo:"   '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}'
check "enlace:"   'https?://|www\.'
check "@usuario:" '(^|[^A-Za-z0-9])@[A-Za-z0-9_]+'
check "canal:"    '(^|[^A-Za-z0-9&])#[A-Za-z][A-Za-z0-9_-]*'
check "dígitos:"  '[0-9]'
check "moneda:"   '[$€£]|MXN|USD|EUR'

# Capitalized-word runs. Drop Markdown markers and the first word of each
# sentence/line, then look for two or more Capitalized words in a row.
cap=$(sed -E 's/^[[:space:]]*([-*#>]+[[:space:]]+)*//' "$f" |
  awk '
    { line=$0; out=""; start=1
      n=split(line, w, " ")
      for (i=1;i<=n;i++) {
        if (start) { start=0 } else { out = out " " w[i]; }
        if (w[i] ~ /[.!?:]$/) start=1
      }
      print out }' |
  grep -nE '(^| )[A-ZÁÉÍÓÚÑ][a-záéíóúñ]+ [A-ZÁÉÍÓÚÑ][a-záéíóúñ]+')
if [ -n "$cap" ]; then
  printf 'advertencia, posibles nombres propios (heurística):\n%s\n' "$cap"
  bad=1
fi

if [ $bad -eq 0 ]; then echo "limpio"; exit 0; fi
exit 1

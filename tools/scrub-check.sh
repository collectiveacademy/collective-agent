#!/bin/sh
# scrub-check.sh <file>
# Tripwire for a human reviewing a proposed shared team note (Spanish).
# POSIX sh; macOS and Linux; no python/jq. Exit 1 and print each offending
# line (number:text) under a label when it finds: emails, URLs, bare domains,
# @handles, #channels, digits, number words (dos..mil, two..million; un/una/uno
# are allowed), month and weekday names, currency (symbols and words), file
# extensions, quotes, or Capitalized words mid-sentence (names; warning, still
# exit 1), a missing or malformed header line, or more than 15 lines. Exit 0 and print
# "limpio" otherwise.
# Known misses: lowercase names ("ángel núñez"), a first word that is a name,
# and plain-word channel names ("canal cuentas-norte").

[ -f "$1" ] || { echo "uso: tools/scrub-check.sh <archivo>" >&2; exit 2; }
f=$1
bad=0

# Note shape (see skills/team-playbook/notes/README.md): at most 15 lines, and line 2 is the
# header "actualizado: AAAA-MM-DD · confirmaciones: N". The header is the only place digits
# are allowed, so it is validated here and blanked before the content checks.
lines=$(wc -l < "$f" | tr -d ' ')
if [ "$lines" -gt 15 ]; then echo "largo: la nota tiene $lines líneas, el máximo es 15"; bad=1; fi
body=$(mktemp); trap 'rm -f "$body"' EXIT
if sed -n 2p "$f" | grep -Eq '^actualizado: [0-9]{4}-[0-9]{2}-[0-9]{2} · confirmaciones: [0-9]+$'; then
  sed '2s/.*//' "$f" > "$body"
else
  echo "encabezado: la línea 2 debe ser «actualizado: AAAA-MM-DD · confirmaciones: N»"; bad=1
  cp "$f" "$body"
fi
f=$body

# UTF-8 locale so accents, ¿ and « are single characters.
if locale -a 2>/dev/null | grep -qi '^en_US\.utf-\{0,1\}8$'; then
  LC_ALL=en_US.UTF-8
else
  LC_ALL=C.UTF-8
fi
export LC_ALL

# check <label> <pattern> [grep flag]: print each matching line under label.
check() {
  out=$(grep -nE ${3:+"$3"} -- "$2" "$f")
  if [ -n "$out" ]; then
    printf '%s\n%s\n' "$1" "$out"
    bad=1
  fi
}

# W = a character that is not part of a word (word boundary for -E, portable).
W='[^[:alnum:]_]'

check "correo:"   '[[:alnum:]._%+-]+@[[:alnum:].-]+\.[[:alpha:]]{2,}'
check "enlace:"   '[[:alpha:]]+://|www\.'
check "dominio:"  '[[:alnum:]_-]+(\.[[:alnum:]_-]+)*\.(com|org|net|io|so|to|co|mx|es|app|dev|ai|me|us|edu|gov|info|biz|ly|invalid)([^[:alnum:]_-]|$)|[[:alnum:]_-]+\.[[:alpha:]]{2,}/' -i
check "@usuario:" '(^|[^[:alnum:]])@[[:alnum:]_]+'
check "canal:"    '(^|[^[:alnum:]&#])#[[:alpha:]][[:alnum:]_-]*'
check "dígitos:"  '[0-9]'
check "número:"   "(^|$W)(dos|tres|cuatro|cinco|seis|siete|ocho|nueve|diez|once|doce|trece|catorce|quince|dieci[[:alpha:]]+|veinte|veinti[[:alpha:]]+|treinta|cuarenta|cincuenta|sesenta|setenta|ochenta|noventa|cien|ciento|cientos|mil|miles|mill[oó]n|millones|two|three|four|five|six|seven|eight|nine|ten|eleven|twelve|thirteen|fourteen|fifteen|sixteen|seventeen|eighteen|nineteen|twenty|thirty|forty|fifty|sixty|seventy|eighty|ninety|hundred|hundreds|thousand|thousands|million|millions|billion|one)($W|$)" -i
check "mes:"      "(^|$W)(enero|febrero|marzo|abril|mayo|junio|julio|agosto|septiembre|setiembre|octubre|noviembre|diciembre)($W|$)|(^|$W)(January|February|March|April|May|June|July|August|September|October|November|December)($W|$)" -i
check "día:"      "(^|$W)(lunes|martes|mi[eé]rcoles|jueves|viernes|s[aá]bado|domingo|Monday|Tuesday|Wednesday|Thursday|Friday|Saturday|Sunday)($W|$)" -i
check "moneda:"   "[\$€£]|(^|$W)(pesos|d[oó]lares|euros?|MXN|USD|EUR)($W|$)" -i
check "archivo:"  '\.(pptx|docx|xlsx|pdf|key|csv|ppt|doc|xls)([^[:alnum:]_]|$)' -i
check "comillas:" '["“”«»]'

# Capitalized words. Drop Markdown markers and the first word of each line,
# then drop Capitalized words after . ! ? : or - or # or ¿ ¡ (sentence starts).
# Any Capitalized word left is a likely name. Output is 1:1 with input lines,
# so numbers from grep -n point at the original lines.
nums=$(sed -E \
  -e 's/^[[:space:]]*(([-*>]+|#+|[0-9]+\.)[[:space:]]+)*//' \
  -e 's/^[^[:space:]]+//' \
  -e 's/([.!?:]|[[:space:]]-|[[:space:]]#+)[[:space:]]+[¿¡]*[[:upper:]][[:alpha:]]*/\1/g' \
  -e 's/[¿¡]+[[:upper:]][[:alpha:]]*//g' "$f" |
  grep -nE '[^[:alnum:]][[:upper:]]' | cut -d: -f1)
if [ -n "$nums" ]; then
  echo "advertencia, posibles nombres propios (heurística):"
  for n in $nums; do printf '%s:%s\n' "$n" "$(sed -n "${n}p" "$f")"; done
  bad=1
fi

if [ $bad -eq 0 ]; then echo "limpio"; exit 0; fi
exit 1

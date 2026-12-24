# need.sh -- sourced by the test scripts: check for every tool before the first test, and stop
# with one message instead of a screen of FAILs.   . ./need.sh; need git ssh-keygen ...
need() {
  miss=
  for t in "$@"; do t=${t%% *}; command -v "$t" >/dev/null 2>&1 || miss="$miss $t"; done
  [ -z "$miss" ] || { echo "${0##*/}: not found on PATH:$miss -- nothing was tested" >&2; exit 2; }
}

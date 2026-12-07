#!/bin/sh
# Nomme une window « <repo>-<n> » : n = premier numéro libre pour ce repo dans la session.
# Repo = racine git du dossier (une window ouverte dans frontend/ compte pour son repo),
# sans le préfixe « <session>_ » (session « projet » : projet_api → api). Appelé par les hooks after-new-window / after-new-session.
# Les windows créées avec un nom explicite gardent ce nom.
sock=$1 sess=$2 win=$3 dir=$4
t() { tmux -S "$sock" "$@"; }

# Window nommée explicitement (-n, ex. profils tmuxinator) : tmux y a mis automatic-rename=off en local → on n'y touche pas
[ "$(t show -wv -t "$win" automatic-rename)" = off ] && exit 0

top=$(git -C "$dir" rev-parse --show-toplevel 2>/dev/null) || top=$dir
repo=$(basename "$top")
repo=${repo#"$sess"_}

pris=$(t list-windows -t "=$sess" -F '#{window_id} #W' | awk -v w="$win" -v p="$repo-" '
  $1 != w && index($2, p) == 1 { s = substr($2, length(p) + 1); if (s ~ /^[0-9]+$/) print s }')
n=1
while printf '%s\n' "$pris" | grep -qx "$n"; do n=$((n + 1)); done
t rename-window -t "$win" "$repo-$n"

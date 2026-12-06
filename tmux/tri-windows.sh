#!/bin/sh
# Trie les windows de la session par nom, en ordre naturel (gec-2 avant gec-10).
# La window active reste active. Usage : tri-windows.sh <socket> <session>
sock=$1 sess=$2
t() { tmux -S "$sock" "$@"; }

active=$(t list-windows -t "=$sess" -f '#{window_active}' -F '#{window_id}')
t move-window -r -t "=$sess"                       # numéros contigus d'abord
base=$(t show -gv base-index)
i=$base
t list-windows -t "=$sess" -F '#W	#{window_id}' | sort -V | cut -f2 | while read -r id; do
  t swap-window -d -s "$id" -t "=$sess:$i"
  i=$((i + 1))
done
t select-window -t "$active"                        # la window active suit son contenu

#!/usr/bin/env sh
set -eu
color=$([ -n "${NO_COLOR:-}" ] && printf "" || printf "\033[33m")
printf "host,expires\n"
grep -oE 'server_name[[:space:]]+[^;]+' | awk '{print $2}' | sort -u | while read -r h; do
  exp=$(openssl s_client -servername "$h" -connect "$h:443" </dev/null 2>/dev/null | openssl x509 -noout -enddate | cut -d= -f2)
  printf "%s%s,%s\n" "$color" "$h" "${exp:-unknown}"
done | sort
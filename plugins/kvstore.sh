#!/bin/bash
db_file="$1"
action="$2"
key="$3"
value="$4"

case "$action" in
set)
    grep -v "^${key}=" "$db_file" > "${db_file}.tmp" 2>/dev/null || true
    echo "${key}=${value}" >> "${db_file}.tmp"
    mv "${db_file}.tmp" "$db_file"
    ;;
get)
    val=$(grep "^${key}=" "$db_file" 2>/dev/null | cut -d'=' -f2-)
    if [ -z "$val" ]; then exit 1; fi
    echo "$val"
    ;;
del)
    grep -v "^${key}=" "$db_file" > "${db_file}.tmp" 2>/dev/null || true
    mv "${db_file}.tmp" "$db_file"
    ;;
list)
    cat "$db_file" 2>/dev/null || true
    ;;
*)
    exit 1
    ;;
esac

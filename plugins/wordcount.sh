#!/bin/bash
# wordcount: 统计文件或 stdin 的行数、单词数、字符数
# 输出格式: lines=<L> words=<W> chars=<C>

if [[ $# -gt 0 ]]; then
    file="$1"
    if [[ ! -f "$file" ]]; then
        echo "Error: file not found: $file" >&2
        exit 1
    fi
    input="$file"
else
    input="/dev/stdin"
fi

# 使用 wc 统计
read -r L W C _ <<< "$(wc -l -w -c "$input" 2>/dev/null)"

echo "lines=$L words=$W chars=$C"

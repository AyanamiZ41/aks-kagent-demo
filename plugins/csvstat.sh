#!/bin/bash
# csvstat - 统计 CSV 文件行数、列数和表头

if [[ $# -ne 1 ]]; then
    echo "Usage: csvstat <file>" >&2
    exit 1
fi

file="$1"

if [[ ! -f "$file" ]]; then
    echo "Error: File not found: $file" >&2
    exit 1
fi

# 读取首行作为表头
IFS= read -r header < "$file" || { echo "Error: Empty file" >&2; exit 1; }

# 计算列数（逗号分隔数 + 1）
cols=$(echo "$header" | awk -F',' '{print NF}')

# 计算数据行数（总行数 - 1）
rows=$(($(wc -l < "$file") - 1))

echo "rows=$rows cols=$cols headers=$header"

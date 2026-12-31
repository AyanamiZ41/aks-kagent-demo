#!/bin/bash
# 测试 csvstat 脚本

set -e

csvstat="/data/workspace/plugins/csvstat.sh"

# 测试 1: 创建临时 CSV 文件并测试正常情况
tmpfile=$(mktemp)
printf "name,age,city\n" > "$tmpfile"
echo "alice,30,beijing" >> "$tmpfile"
echo "bob,25,shanghai" >> "$tmpfile"

output=$("$csvstat" "$tmpfile")
expected="rows=2 cols=3 headers=name,age,city"
if [[ "$output" != "$expected" ]]; then
    echo "FAIL: Normal CSV test"
    echo "Expected: $expected"
    echo "Got: $output"
    exit 1
fi
rm "$tmpfile"

# 测试 2: 文件不存在应返回非 0
if "$csvstat" "/nonexistent/file.csv" 2>/dev/null; then
    echo "FAIL: Non-existent file test"
    exit 1
fi

echo "All tests passed"
exit 0

#!/bin/bash
# 单测: wordcount.sh 的文件输入与 stdin 输入

set -e

SCRIPT="/data/workspace/plugins/wordcount.sh"
TEST_DIR="/tmp/wordcount_test_$$"
mkdir -p "$TEST_DIR"

cleanup() { rm -rf "$TEST_DIR"; }
trap cleanup EXIT

# 测试 1: 文件输入
echo -e "hello world\nfoo bar baz" > "$TEST_DIR/test.txt"
result=$("$SCRIPT" "$TEST_DIR/test.txt")
echo "$result" | grep -qE '^lines=2 words=5 chars=' || { echo "FAIL: file input"; exit 1; }

# 测试 2: stdin 输入
result=$(echo -e "hello world\nfoo bar baz" | "$SCRIPT")
echo "$result" | grep -qE '^lines=2 words=5 chars=' || { echo "FAIL: stdin input"; exit 1; }

# 测试 3: 空文件
touch "$TEST_DIR/empty.txt"
result=$("$SCRIPT" "$TEST_DIR/empty.txt")
echo "$result" | grep -qE '^lines=0 words=0 chars=' || { echo "FAIL: empty file"; exit 1; }

# 测试 4: 单词间多个空格
echo "a   b    c" > "$TEST_DIR/spaces.txt"
result=$("$SCRIPT" "$TEST_DIR/spaces.txt")
echo "$result" | grep -qE '^lines=1 words=3 chars=' || { echo "FAIL: multiple spaces"; exit 1; }

echo "ALL TESTS PASSED"
exit 0

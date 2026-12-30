#!/bin/bash
# Test suite for logfilter.sh
set -e

SCRIPT="/data/workspace/plugins/logfilter.sh"
TEST_LOG=$(mktemp)
trap "rm -f $TEST_LOG" EXIT

# Create test log file
cat > "$TEST_LOG" << 'EOF'
[INFO] Starting application
[DEBUG] Loading config
[ERROR] Connection failed
[WARN] Low memory
[INFO] Retrying connection
EOF

echo "Test 1: File input with ERROR level"
result=$("$SCRIPT" ERROR "$TEST_LOG")
expected="[ERROR] Connection failed"
if [[ "$result" == "$expected" ]]; then
    echo "PASS"
else
    echo "FAIL: expected '$expected', got '$result'"
    exit 1
fi

echo "Test 2: Stdin input with INFO level"
result=$(cat "$TEST_LOG" | "$SCRIPT" INFO)
expected="[INFO] Starting application
[INFO] Retrying connection"
if [[ "$result" == "$expected" ]]; then
    echo "PASS"
else
    echo "FAIL: expected '$expected', got '$result'"
    exit 1
fi

echo "Test 3: Missing argument exits non-zero"
if ! "$SCRIPT" 2>/dev/null; then
    echo "PASS"
else
    echo "FAIL: expected non-zero exit"
    exit 1
fi

echo "All tests passed"
exit 0

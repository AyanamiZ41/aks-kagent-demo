#!/bin/bash
set -e

PLUGINS_DIR="/data/workspace/plugins"
mkdir -p "$PLUGINS_DIR"

cat > "$PLUGINS_DIR/hello.sh" << 'PLUGIN_EOF'
#!/bin/bash
echo "Hello from hello plugin"
PLUGIN_EOF
chmod +x "$PLUGINS_DIR/hello.sh"

cd /data/workspace

output=$(bin/kit --list 2>&1)
if [[ "$output" != "hello" ]]; then
    echo "FAIL: --list expected 'hello', got '$output'" >&2
    exit 1
fi

output=$(bin/kit hello)
if [[ "$output" != "Hello from hello plugin" ]]; then
    echo "FAIL: plugin execution failed, got '$output'" >&2
    exit 1
fi

if bin/kit 2>/dev/null; then
    echo "FAIL: no args should exit non-zero" >&2
    exit 1
fi

if bin/kit unknown 2>/dev/null; then
    echo "FAIL: unknown plugin should exit non-zero" >&2
    exit 1
fi

echo "All tests passed"
exit 0

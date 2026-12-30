#!/bin/bash
set -e
db="/tmp/test_kvstore.db"
rm -f "$db"

# Test set
bash /data/workspace/plugins/kvstore.sh "$db" set foo bar
val=$(bash /data/workspace/plugins/kvstore.sh "$db" get foo)
[ "$val" = "bar" ] || exit 1

# Test set overwrite
bash /data/workspace/plugins/kvstore.sh "$db" set foo newval
val=$(bash /data/workspace/plugins/kvstore.sh "$db" get foo)
[ "$val" = "newval" ] || exit 1

# Test get missing key (should fail)
bash /data/workspace/plugins/kvstore.sh "$db" get missing && exit 1 || true

# Test list
bash /data/workspace/plugins/kvstore.sh "$db" set key1 val1
bash /data/workspace/plugins/kvstore.sh "$db" set key2 val2
list=$(bash /data/workspace/plugins/kvstore.sh "$db" list)
echo "$list" | grep -q "key1=val1" || exit 1
echo "$list" | grep -q "key2=val2" || exit 1

# Test del
bash /data/workspace/plugins/kvstore.sh "$db" del foo
bash /data/workspace/plugins/kvstore.sh "$db" get foo && exit 1 || true

# Test del missing (should succeed)
bash /data/workspace/plugins/kvstore.sh "$db" del nonexistent || exit 1

rm -f "$db"
exit 0

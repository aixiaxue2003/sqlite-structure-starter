#!/usr/bin/env bash
# 导出当前库的结构到 docs/schema.sql，便于用 Git 追踪表结构变化
# 用法：bash scripts/dump_schema.sh [db路径]
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DB="${1:-$ROOT/data/app.db}"
OUT="$ROOT/docs/schema.sql"

[ -f "$DB" ] || { echo "数据库不存在：$DB"; exit 1; }
mkdir -p "$ROOT/docs"

sqlite3 "$DB" .schema > "$OUT"
echo "已导出结构：$OUT"

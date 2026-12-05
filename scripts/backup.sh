#!/usr/bin/env bash
# 一致性备份：VACUUM INTO 生成单文件快照，可在线执行
# 用法：bash scripts/backup.sh [db路径]
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DB="${1:-$ROOT/data/app.db}"
OUT_DIR="$ROOT/backups"
mkdir -p "$OUT_DIR"

[ -f "$DB" ] || { echo "数据库不存在：$DB"; exit 1; }

TS="$(date +%Y%m%d-%H%M%S)"
OUT="$OUT_DIR/app-$TS.db"
sqlite3 "$DB" "VACUUM INTO '$OUT';"

echo "备份完成：$OUT"
ls -lh "$OUT"

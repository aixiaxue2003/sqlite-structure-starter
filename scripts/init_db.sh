#!/usr/bin/env bash
# 初始化数据库：按文件名顺序执行 sql/*.sql
# 用法：bash scripts/init_db.sh [db路径]
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DB="${1:-$ROOT/data/app.db}"
mkdir -p "$(dirname "$DB")"

command -v sqlite3 >/dev/null 2>&1 || { echo "未找到 sqlite3，请先安装并加入 PATH"; exit 1; }

if [ -f "$DB" ]; then
  echo "数据库已存在：$DB"
  read -r -p "重建会清空数据，继续？(y/N) " ans
  case "$ans" in [yY]*) rm -f "$DB" "$DB-wal" "$DB-shm" ;; *) echo "已取消"; exit 0 ;; esac
fi

for f in "$ROOT"/sql/*.sql; do
  [ -e "$f" ] || continue
  echo ">> 执行 $(basename "$f")"
  sqlite3 "$DB" < "$f"
done

# 记录已执行的迁移
for f in "$ROOT"/sql/*.sql; do
  name="$(basename "$f")"
  ver="${name%%_*}"
  ver="${ver#0}"
  sqlite3 "$DB" "INSERT OR IGNORE INTO schema_migrations(version, filename) VALUES (${ver:-0}, '$name');"
done

echo "完成：$DB"
sqlite3 "$DB" ".tables"

# ============================================================
# 001_init.sql —— 初始化表结构
# 说明：所有 DDL 集中在这里，按文件名顺序执行 sql/*.sql
# ============================================================

PRAGMA foreign_keys = ON;

-- 记录已执行的 SQL 文件，避免重复执行初始化脚本
CREATE TABLE IF NOT EXISTS schema_migrations (
    version     INTEGER PRIMARY KEY,
    filename    TEXT NOT NULL UNIQUE,
    applied_at  TEXT NOT NULL DEFAULT (datetime('now', 'localtime'))
);

-- 业务示例表：按需替换成你自己的模型
CREATE TABLE IF NOT EXISTS items (
    id          INTEGER PRIMARY KEY AUTOINCREMENT,
    title       TEXT    NOT NULL,
    body        TEXT,
    status      TEXT    NOT NULL DEFAULT 'todo'
                        CHECK (status IN ('todo', 'doing', 'done')),
    created_at  TEXT    NOT NULL DEFAULT (datetime('now', 'localtime')),
    updated_at  TEXT    NOT NULL DEFAULT (datetime('now', 'localtime'))
);

CREATE INDEX IF NOT EXISTS idx_items_status ON items (status);

-- 自动维护 updated_at
CREATE TRIGGER IF NOT EXISTS trg_items_updated_at
AFTER UPDATE ON items
FOR EACH ROW
BEGIN
    UPDATE items
       SET updated_at = datetime('now', 'localtime')
     WHERE id = NEW.id;
END;

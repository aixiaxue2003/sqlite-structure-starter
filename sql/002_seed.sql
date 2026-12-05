-- ============================================================
-- 002_seed.sql —— 示例数据（可选，正式环境不要跑）
# ============================================================

INSERT INTO items (title, body, status) VALUES
    ('跑通 sqlite3 命令行', '执行 .tables / .schema 验证', 'done'),
    ('接入 Git 版本控制',  'SQL 入库，.db 不入库',        'doing'),
    ('写第一条业务查询',   'SELECT * FROM items;',        'todo');

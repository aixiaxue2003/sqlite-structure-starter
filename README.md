# sqlite-project

Windows 下的 SQLite 练习/项目骨架：**结构用 SQL 管理并入 Git，数据库文件不入库**。

## 目录

```
sqlite-project/
├── sql/            表结构与种子数据（入库）
│   ├── 001_init.sql
│   └── 002_seed.sql
├── scripts/        初始化 / 备份 / 导出结构（入库）
├── data/           运行时的 .db 文件（gitignore，不入库）
├── docs/           导出的 schema.sql（入库，可 diff）
├── backups/        备份产物（gitignore）
└── README.md
```

## 常用命令

```bash
# 初始化（重建）数据库 → data/app.db
bash scripts/init_db.sh

# 打开交互式 shell
sqlite3 data/app.db

# 一致性备份（生成 backups/app-YYYYmmdd-HHMMSS.db）
bash scripts/backup.sh

# 导出当前结构到 docs/schema.sql，然后用 git diff 看表结构改了什么
bash scripts/dump_schema.sh
```

PowerShell 里等价写法（没有 bash 时）：

```powershell
Get-ChildItem sql\*.sql | ForEach-Object { sqlite3 data\app.db ".read $_" }
```

## 为什么 .db 不进 Git

- SQLite 是二进制单文件，每次改动都产生整文件差异，仓库会迅速变大；
- 多人/多机同时改同一个 .db 必然冲突，且**无法合并**；
- 正确做法：**只提交建表与变更 SQL**，任何人 clone 后跑 `init_db.sh` 就能得到一致的库。

如果确实需要留一份可 diff 的结构快照，用 `dump_schema.sh` 把 `.schema` 导出成 `docs/schema.sql` 提交。

## 修改表结构的流程

1. 新建 `sql/00N_xxx.sql`（N 递增，不要改已有的历史 SQL）；
2. 本地执行并验证；
3. `dump_schema.sh` 刷新 `docs/schema.sql`；
4. `git add sql/ docs/ && git commit -m "feat(db): ..."`，push。

## 首次接入远程仓库

```bash
git remote add origin https://github.com/aixiaxue2003/sqlite-structure-starter.git
git branch -M main
git push -u origin main
```

## 许可

个人非商用免费：**PolyForm Noncommercial 1.0.0**，见 [LICENSE](LICENSE)。商用需另行付费授权，见 [COMMERCIAL-LICENSE.md](COMMERCIAL-LICENSE.md)。

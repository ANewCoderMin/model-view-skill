# modelViewSkill

用于 Claude Code 的“View 主导开发模式”技能包。

## 安装

克隆后执行：
```bash
git clone <repo-url>
cd modelViewSkill
./install.sh
```

默认安装到：`~/.claude/skills/dev-mode.md`

指定安装目录：
```bash
./install.sh /path/to/project/.claude/skills
```

或指定安装文件：
```bash
./install.sh /path/to/project/.claude/skills/dev-mode.md
```

## 使用

在 Claude Code 提示中加入：
- “请使用 dev-mode skill 的开发模式执行。”

或在项目内 `./.claude/skills/dev-mode.md` 中直接引用。

## 版本

使用 Git tag（如 `v1.0.0`）管理版本。

#!/usr/bin/env bash
set -euo pipefail

skill_name="dev-mode"
script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source_file="$script_dir/$skill_name/SKILL.md"

if [[ ! -f "$source_file" ]]; then
  echo "未找到 $source_file" >&2
  exit 1
fi

if [[ $# -ge 1 && "$1" == *.md ]]; then
  dest_file="$1"
  dest_dir="$(dirname "$dest_file")"
else
  dest_dir="${1:-$HOME/.claude/skills}"
  dest_file="$dest_dir/$skill_name.md"
fi

mkdir -p "$dest_dir"

if [[ -f "$dest_file" ]]; then
  backup_file="$dest_file.bak.$(date +%Y%m%d%H%M%S)"
  cp "$dest_file" "$backup_file"
  echo "已备份旧版本到 $backup_file"
fi

cp "$source_file" "$dest_file"

cat <<MSG
安装完成：$dest_file
使用方式：在 Claude Code 提示中声明使用 dev-mode skill
MSG

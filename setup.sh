#!/usr/bin/env bash
# 用法：./setup.sh 项目名 [放在哪个目录，默认桌面]
set -e
NAME="$1"
if [ -z "$NAME" ]; then echo "用法：./setup.sh 项目名 [目标目录]"; exit 1; fi
HERE="$(cd "$(dirname "$0")" && pwd)"
PARENT="${2:-$HOME/Desktop}"
DEST="$PARENT/$NAME"
if [ -e "$DEST" ]; then echo "已存在：$DEST，没有做任何改动。"; exit 1; fi
mkdir -p "$PARENT"
cp -R "$HERE/template" "$DEST"
find "$DEST" -name ".gitkeep" -delete
echo "已创建：$DEST"
echo "下一步：打开 $DEST/00_README.md 填写项目信息，然后按 WORKFLOW.md 第 1 步收集实物资料。"

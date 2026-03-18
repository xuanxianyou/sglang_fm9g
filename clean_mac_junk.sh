#!/bin/bash
# 删除 macOS 产生的 AppleDouble/资源叉垃圾文件（._* 和 .__*）
# 用法: ./clean_mac_junk.sh [目录，默认当前目录]

DIR="${1:-.}"
if [[ ! -d "$DIR" ]]; then
  echo "Error: not a directory: $DIR"
  exit 1
fi
COUNT=$(find "$DIR" -type f \( -name '._*' -o -name '.__*' \) 2>/dev/null | wc -l)
if [[ "$COUNT" -eq 0 ]]; then
  echo "No macOS junk files (._* / .__*) under $DIR"
  exit 0
fi
echo "Removing $COUNT macOS junk files under $DIR ..."
find "$DIR" -type f \( -name '._*' -o -name '.__*' \) -delete 2>/dev/null
echo "Done."

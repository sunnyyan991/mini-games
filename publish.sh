#!/bin/bash
# 把一个小游戏的网页包发布到这个仓库的子文件夹里。
# 用法：bash publish.sh <网页包所在文件夹> <子文件夹名>
# 例子：bash publish.sh /d/Projects/FloatingBoat/build/web floating-boat
# 第一次发布新游戏后，记得在 index.html 里加一行链接。
set -e
src="$1"; name="$2"
[ -f "$src/index.html" ] || { echo "找不到 $src/index.html，先导出网页包"; exit 1; }
cd "$(dirname "$0")"
git pull -q --rebase origin main
mkdir -p "$name"
rm -f "$name"/*
cp "$src"/* "$name"/
git add -A "$name"
git commit -q -m "Update $name" || { echo "没有变化"; exit 0; }
git push -q origin main
echo "已发布：https://sunnyyan991.github.io/mini-games/$name/"

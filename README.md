# 小游戏试玩

这里只放导出的网页包，不放源码。打开 https://sunnyyan991.github.io/mini-games/ 选游戏。

## 发布一个游戏

1. 在游戏项目里导出网页包（Godot 的 Web 预设要关掉线程支持，不然 GitHub Pages 上打不开）。
2. 运行 `bash publish.sh <网页包文件夹> <子文件夹名>`，例如 `bash publish.sh /d/Projects/FloatingBoat/build/web floating-boat`。
3. 第一次发布的游戏，在 `index.html` 里加一行链接再提交。

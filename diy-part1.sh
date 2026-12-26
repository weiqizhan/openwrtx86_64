#!/bin/bash
# diy-part1.sh —— 在 feeds update 之前执行，用来添加第三方软件源
# 放到仓库根目录，文件名必须与 workflow 里的 DIY_P1_SH 一致

# 1. 取消 Lean 源码中 helloworld 源前面的注释
sed -i 's/^#\(.*helloworld\)/\1/' feeds.conf.default

# 2. 加入 kenzok8 的第三方源，否则 passwall 等 lutci 插件在官方源里找不到
echo 'src-git kenzo https://github.com/kenzok8/openwrt-packages' >> feeds.conf.default
echo 'src-git small https://github.com/kenzok8/small' >> feeds.conf.default

# 3. 需要更多源时按同样格式继续追加，例如：
# echo 'src-git istore https://github.com/linkease/istore' >> feeds.conf.default

#!/bin/bash
# diy-part2.sh —— 在 feeds 安装完、.config 已移入 openwrt 之后执行
# 用来微调默认配置；不需要时把本文件留空也可以（workflow 会跳过缺失的脚本）

# 修改默认 LAN IP（示例：把 192.168.1.1 改成 192.168.1.10）
sed -i 's/192.168.1.1/192.168.1.9/g' package/base-files/files/bin/config_generate

# 修改默认主题为 Argon（需先在 .config 里勾选 luci-theme-argon）
# sed -i 's/luci-theme-bootstrap/luci-theme-argon/' feeds/luci/collections/luci/Makefile

# 修改默认主机名
# sed -i 's/OpenWrt/MyRouter/g' package/base-files/files/bin/config_generate

# 清理与固件无关的多余文件（减小体积，按需启用）
rm -rf ./feeds/luci/applications/luci-app-*示例包

echo "diy-part2 执行完毕"

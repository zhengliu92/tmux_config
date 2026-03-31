#!/bin/bash
# 安装 tmux 配置

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/tmux-powerline"

echo "==> 备份已有配置..."
[ -f ~/.tmux.conf ] && cp ~/.tmux.conf ~/.tmux.conf.bak
[ -d "$CONFIG_DIR" ] && cp -r "$CONFIG_DIR" "${CONFIG_DIR}.bak"

echo "==> 安装 .tmux.conf..."
cp "$SCRIPT_DIR/.tmux.conf" ~/.tmux.conf

echo "==> 安装 tmux-powerline 配置..."
mkdir -p "$CONFIG_DIR/themes" "$CONFIG_DIR/segments"
cp "$SCRIPT_DIR/tmux-powerline/config.sh" "$CONFIG_DIR/"
cp "$SCRIPT_DIR/tmux-powerline/themes/custom.sh" "$CONFIG_DIR/themes/"
cp "$SCRIPT_DIR/tmux-powerline/segments/"*.sh "$CONFIG_DIR/segments/"
[ -f "$SCRIPT_DIR/tmux-powerline/show-help.sh" ] && cp "$SCRIPT_DIR/tmux-powerline/show-help.sh" "$CONFIG_DIR/"
[ -f "$SCRIPT_DIR/tmux-powerline/prefix-hint.sh" ] && cp "$SCRIPT_DIR/tmux-powerline/prefix-hint.sh" "$CONFIG_DIR/"

echo "==> 安装完成！请执行: tmux source-file ~/.tmux.conf"

#!/usr/bin/env bash
# 在 TPM 加载完成后恢复 powerline 状态栏
PL_DIR="$HOME/.tmux/plugins/tmux-powerline"

tmux set-option -g status-left "#($PL_DIR/powerline.sh left)"
tmux set-option -g status-right "#($PL_DIR/powerline.sh right)"

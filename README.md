# Tmux Configuration

基于 tmux-powerline 的自定义 tmux 配置，Catppuccin 风格配色。

## 依赖

- tmux 3.4+
- [TPM](https://github.com/tmux-plugins/tpm)
- [tmux-powerline](https://github.com/erikw/tmux-powerline)
- [JetBrainsMono Nerd Font](https://www.nerdfonts.com/)

## 安装

```bash
# 克隆仓库
git clone git@github.com:zhengliu92/tmux_config.git
cd tmux_config

# 运行安装脚本
./install.sh
```

## 文件说明

- `.tmux.conf` — tmux 主配置
- `tmux-powerline/config.sh` — powerline 全局配置
- `tmux-powerline/themes/custom.sh` — 自定义主题配色
- `tmux-powerline/segments/` — 自定义 segment（CPU、内存、中国日期时间）

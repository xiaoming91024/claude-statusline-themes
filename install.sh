#!/usr/bin/env bash
# Claude Code Statusline Theme Installer
# Usage: bash install.sh

set -e

THEMES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/themes"
TARGET="$HOME/.claude/statusline-command.sh"

# ── 颜色定义 ──────────────────────────────────────────────────
BOLD="\033[1m"
RESET="\033[0m"
GREEN="\033[32m"
CYAN="\033[36m"
YELLOW="\033[33m"
RED="\033[31m"

echo ""
printf "${BOLD}${CYAN}Claude Code Statusline Theme Installer${RESET}\n"
printf "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}\n\n"

# ── 列出所有主题 ───────────────────────────────────────────────
themes=(
    "01  Aurora   极光   极地极光配色，渐变蓝紫绿 (Powerline)"
    "02  Minimal  极简   极简主义，深灰底，无图标"
    "03  Neon     霓虹   赛博朋克，纯黑底，亮彩文字"
    "04  Nord     北极   Nord 配色，冷静沉稳"
    "05  Dracula  暗夜   Dracula 主题，紫黑系"
    "06  Retro    像素   复古终端，绿色磷光屏"
    "07  Mono     水墨   纯灰度，极简水墨"
    "08  Candy    糖果   马卡龙粉彩，可爱活泼"
    "09  Sunset   日落   暖色日落，橙红黄渐变"
    "10  Ocean    深海   深海蓝绿，沉静神秘"
)

theme_files=(
    "01-aurora-极光.sh"
    "02-minimal-极简.sh"
    "03-neon-霓虹.sh"
    "04-nord-北极.sh"
    "05-dracula-暗夜.sh"
    "06-retro-像素.sh"
    "07-mono-水墨.sh"
    "08-candy-糖果.sh"
    "09-sunset-日落.sh"
    "10-ocean-深海.sh"
)

printf "${BOLD}Available themes:${RESET}\n\n"
for i in "${!themes[@]}"; do
    num=$((i + 1))
    printf "  ${BOLD}${CYAN}%2d${RESET}  %s\n" "$num" "${themes[$i]}"
done

echo ""
printf "${BOLD}Enter theme number (1-10):${RESET} "
read -r choice

# ── 验证输入 ───────────────────────────────────────────────────
if ! [[ "$choice" =~ ^[0-9]+$ ]] || [ "$choice" -lt 1 ] || [ "$choice" -gt 10 ]; then
    printf "${RED}Error: Please enter a number between 1 and 10.${RESET}\n"
    exit 1
fi

idx=$((choice - 1))
theme_file="${theme_files[$idx]}"
theme_path="$THEMES_DIR/$theme_file"

if [ ! -f "$theme_path" ]; then
    printf "${RED}Error: Theme file not found: $theme_path${RESET}\n"
    exit 1
fi

# ── 备份现有脚本 ───────────────────────────────────────────────
if [ -f "$TARGET" ]; then
    backup_path="${TARGET}.bak"
    cp "$TARGET" "$backup_path"
    printf "${YELLOW}Backed up existing statusline to: $backup_path${RESET}\n"
fi

# ── 安装主题 ───────────────────────────────────────────────────
cp "$theme_path" "$TARGET"
chmod +x "$TARGET"

echo ""
printf "${GREEN}${BOLD}Successfully installed theme: ${themes[$idx]}${RESET}\n"
printf "${GREEN}Installed to: $TARGET${RESET}\n\n"
printf "${BOLD}Please restart Claude Code for the theme to take effect.${RESET}\n\n"

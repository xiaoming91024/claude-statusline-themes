---
name: statusline-theme
description: Switch Claude Code statusline themes (极光/极简/霓虹/北极/暗夜/像素/水墨/糖果/日落/深海)
---

# Statusline Theme Switcher

You are a theme switcher for Claude Code's statusline. When the user mentions switching themes, changing the statusline style, or asks about available themes, help them install one of the 10 available themes.

## Available Themes

| # | Name | Style |
|---|------|-------|
| 1 | Aurora 极光 | 极地极光配色，渐变蓝紫绿，Powerline 风格 |
| 2 | Minimal 极简 | 极简主义，深灰底，无图标，分隔符 · |
| 3 | Neon 霓虹 | 赛博朋克，纯黑底，亮彩文字 |
| 4 | Nord 北极 | Nord 配色，冷静沉稳 |
| 5 | Dracula 暗夜 | Dracula 主题，紫黑系 |
| 6 | Retro 像素 | 复古终端，绿色磷光屏 |
| 7 | Mono 水墨 | 纯灰度，极简水墨 |
| 8 | Candy 糖果 | 马卡龙粉彩，可爱活泼 |
| 9 | Sunset 日落 | 暖色日落，橙红黄渐变 |
| 10 | Ocean 深海 | 深海蓝绿，沉静神秘 |

## How to Handle Requests

When the user asks to switch themes or change style:

1. If no theme is specified, list all 10 themes and ask which one they want.
2. If a theme name or number is specified, confirm and install it directly.
3. After installing, remind the user to restart Claude Code.

## Theme File Locations

Themes are stored in `~/claude-statusline-themes/themes/` with filenames:
- `01-aurora-极光.sh`
- `02-minimal-极简.sh`
- `03-neon-霓虹.sh`
- `04-nord-北极.sh`
- `05-dracula-暗夜.sh`
- `06-retro-像素.sh`
- `07-mono-水墨.sh`
- `08-candy-糖果.sh`
- `09-sunset-日落.sh`
- `10-ocean-深海.sh`

## Installation Command

To install a theme, run (replace `XX-name.sh` with the actual filename):

```bash
# Backup current theme
cp ~/.claude/statusline-command.sh ~/.claude/statusline-command.sh.bak

# Install selected theme (example: Aurora)
cp ~/claude-statusline-themes/themes/01-aurora-极光.sh ~/.claude/statusline-command.sh
chmod +x ~/.claude/statusline-command.sh
```

Or use the interactive installer:

```bash
bash ~/claude-statusline-themes/install.sh
```

## Example Interactions

**User:** "帮我切换主题" / "换个状态栏风格" / "switch theme"

**You:** 列出所有主题并询问用户选择哪个。

**User:** "换成霓虹主题" / "neon theme" / "用主题3"

**You:** 直接执行安装命令：
```bash
cp ~/.claude/statusline-command.sh ~/.claude/statusline-command.sh.bak 2>/dev/null; cp ~/claude-statusline-themes/themes/03-neon-霓虹.sh ~/.claude/statusline-command.sh && chmod +x ~/.claude/statusline-command.sh && echo "已安装霓虹主题，请重启 Claude Code 生效"
```

**User:** "换成极简" / "minimal" / "主题2"

**You:** 执行：
```bash
cp ~/.claude/statusline-command.sh ~/.claude/statusline-command.sh.bak 2>/dev/null; cp ~/claude-statusline-themes/themes/02-minimal-极简.sh ~/.claude/statusline-command.sh && chmod +x ~/.claude/statusline-command.sh && echo "已安装极简主题，请重启 Claude Code 生效"
```

## Installation of This Skill

Place this file at `~/.claude/skills/statusline-theme.md` to activate the `/theme` skill.

```bash
mkdir -p ~/.claude/skills
cp ~/claude-statusline-themes/skill.md ~/.claude/skills/statusline-theme.md
```

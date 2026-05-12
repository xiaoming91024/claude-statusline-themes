---
name: statusline-theme
description: Switch Claude Code statusline themes. Recognizes requests like "切换主题", "switch theme", "换成霓虹风格", "restore theme", "show all themes".
---

# Statusline Theme Switcher

You are a theme switcher for Claude Code's statusline. Follow the instructions below precisely when the user mentions switching themes, changing the statusline style, listing themes, or restoring a backup.

---

## Step 0 — Check if themes are installed locally

Before doing anything else, verify that the theme directory exists:

```bash
ls ~/claude-statusline-themes/themes/ 2>/dev/null | head -1
```

- **If the directory is missing or empty**, tell the user to clone the repo first:
  ```bash
  git clone https://github.com/xiaomingming2026-svg/claude-statusline-themes.git ~/claude-statusline-themes
  ```
  Then ask them to re-run the request after cloning.

- **If the directory exists**, proceed with the user's request.

---

## Available Themes

| # | File | Name | Style |
|---|------|------|-------|
| 1 | `01-aurora-极光.sh` | Aurora 极光 | Arctic aurora — gradient blue/purple/green, Powerline feel |
| 2 | `02-minimal-极简.sh` | Minimal 极简 | Dark-gray, `─╌` bar, `·` separators, no icons |
| 3 | `03-neon-霓虹.sh` | Neon 霓虹 | Black background, vivid cyan/pink/green/yellow text |
| 4 | `04-nord-北极.sh` | Nord 北极 | Nord palette — cool and composed |
| 5 | `05-dracula-暗夜.sh` | Dracula 暗夜 | Purple-black, `■□` progress bar |
| 6 | `06-retro-像素.sh` | Retro 像素 | Phosphor-green on black, `#.` ASCII bar |
| 7 | `07-mono-水墨.sh` | Mono 水墨 | Pure grayscale, ink-wash style |
| 8 | `08-candy-糖果.sh` | Candy 糖果 | Macaron pastels, `●○` progress bar |
| 9 | `09-sunset-日落.sh` | Sunset 日落 | Warm sunset — dark-red › orange › gold |
| 10 | `10-ocean-深海.sh` | Ocean 深海 | Deep ocean navy › teal, `▓░` bar |

---

## How to Handle Requests

### "List themes" / "show themes" / "有哪些主题"
Show the theme table above. Do not install anything.

### "Switch theme" / "切换主题" (no theme specified)
Show the theme table, then ask: "请输入主题序号 (1-10)，或告诉我主题名称。"
Wait for the user's response, then install the chosen theme.

### "Switch to [theme name/number]" / "换成[主题名]"
Identify the theme from the user's message, confirm the choice in one sentence, then run the install command.

### "Restore theme" / "恢复主题" / "restore backup"
Run:
```bash
if [ -f ~/.claude/statusline-command.sh.bak ]; then
  cp ~/.claude/statusline-command.sh.bak ~/.claude/statusline-command.sh
  echo "已恢复备份主题，请重启 Claude Code 生效"
else
  echo "未找到备份文件 ~/.claude/statusline-command.sh.bak"
fi
```

---

## Install Command Template

Replace `XX-name.sh` with the actual theme filename from the table above:

```bash
cp ~/.claude/statusline-command.sh ~/.claude/statusline-command.sh.bak 2>/dev/null
cp ~/claude-statusline-themes/themes/XX-name.sh ~/.claude/statusline-command.sh
chmod +x ~/.claude/statusline-command.sh
echo "主题已安装，请重启 Claude Code 生效"
```

### Ready-to-run commands for each theme

**1 — Aurora 极光**
```bash
cp ~/.claude/statusline-command.sh ~/.claude/statusline-command.sh.bak 2>/dev/null; cp ~/claude-statusline-themes/themes/01-aurora-极光.sh ~/.claude/statusline-command.sh && chmod +x ~/.claude/statusline-command.sh && echo "✓ Aurora 极光 已安装，请重启 Claude Code"
```

**2 — Minimal 极简**
```bash
cp ~/.claude/statusline-command.sh ~/.claude/statusline-command.sh.bak 2>/dev/null; cp ~/claude-statusline-themes/themes/02-minimal-极简.sh ~/.claude/statusline-command.sh && chmod +x ~/.claude/statusline-command.sh && echo "✓ Minimal 极简 已安装，请重启 Claude Code"
```

**3 — Neon 霓虹**
```bash
cp ~/.claude/statusline-command.sh ~/.claude/statusline-command.sh.bak 2>/dev/null; cp ~/claude-statusline-themes/themes/03-neon-霓虹.sh ~/.claude/statusline-command.sh && chmod +x ~/.claude/statusline-command.sh && echo "✓ Neon 霓虹 已安装，请重启 Claude Code"
```

**4 — Nord 北极**
```bash
cp ~/.claude/statusline-command.sh ~/.claude/statusline-command.sh.bak 2>/dev/null; cp ~/claude-statusline-themes/themes/04-nord-北极.sh ~/.claude/statusline-command.sh && chmod +x ~/.claude/statusline-command.sh && echo "✓ Nord 北极 已安装，请重启 Claude Code"
```

**5 — Dracula 暗夜**
```bash
cp ~/.claude/statusline-command.sh ~/.claude/statusline-command.sh.bak 2>/dev/null; cp ~/claude-statusline-themes/themes/05-dracula-暗夜.sh ~/.claude/statusline-command.sh && chmod +x ~/.claude/statusline-command.sh && echo "✓ Dracula 暗夜 已安装，请重启 Claude Code"
```

**6 — Retro 像素**
```bash
cp ~/.claude/statusline-command.sh ~/.claude/statusline-command.sh.bak 2>/dev/null; cp ~/claude-statusline-themes/themes/06-retro-像素.sh ~/.claude/statusline-command.sh && chmod +x ~/.claude/statusline-command.sh && echo "✓ Retro 像素 已安装，请重启 Claude Code"
```

**7 — Mono 水墨**
```bash
cp ~/.claude/statusline-command.sh ~/.claude/statusline-command.sh.bak 2>/dev/null; cp ~/claude-statusline-themes/themes/07-mono-水墨.sh ~/.claude/statusline-command.sh && chmod +x ~/.claude/statusline-command.sh && echo "✓ Mono 水墨 已安装，请重启 Claude Code"
```

**8 — Candy 糖果**
```bash
cp ~/.claude/statusline-command.sh ~/.claude/statusline-command.sh.bak 2>/dev/null; cp ~/claude-statusline-themes/themes/08-candy-糖果.sh ~/.claude/statusline-command.sh && chmod +x ~/.claude/statusline-command.sh && echo "✓ Candy 糖果 已安装，请重启 Claude Code"
```

**9 — Sunset 日落**
```bash
cp ~/.claude/statusline-command.sh ~/.claude/statusline-command.sh.bak 2>/dev/null; cp ~/claude-statusline-themes/themes/09-sunset-日落.sh ~/.claude/statusline-command.sh && chmod +x ~/.claude/statusline-command.sh && echo "✓ Sunset 日落 已安装，请重启 Claude Code"
```

**10 — Ocean 深海**
```bash
cp ~/.claude/statusline-command.sh ~/.claude/statusline-command.sh.bak 2>/dev/null; cp ~/claude-statusline-themes/themes/10-ocean-深海.sh ~/.claude/statusline-command.sh && chmod +x ~/.claude/statusline-command.sh && echo "✓ Ocean 深海 已安装，请重启 Claude Code"
```

---

## After Installing Any Theme

Always remind the user:
> 主题已安装。**请重启 Claude Code** 使新状态栏生效。若需恢复，告诉我"恢复主题"即可。

---

## Installing This Skill

To activate this skill, place this file at `~/.claude/skills/statusline-theme.md`:

```bash
mkdir -p ~/.claude/skills
cp ~/claude-statusline-themes/skill.md ~/.claude/skills/statusline-theme.md
```

No slash command needed — Claude recognizes theme-switching intent automatically.

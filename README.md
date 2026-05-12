# Claude Code Statusline Themes

10 hand-crafted statusline themes for [Claude Code](https://claude.ai/code). Each theme is a fully self-contained bash script that replaces `~/.claude/statusline-command.sh`.

The statusline displays: **context window progress bar** / **token usage** / **model name** / **username** — right-aligned in your terminal.

---

## Themes

| # | Name | Style |
|---|------|-------|
| 1 | **Aurora** 极光 | Arctic aurora colors — gradient blue/purple/green, Powerline-style |
| 2 | **Minimal** 极简 | Minimalist dark-gray background, no icons, `·` separators |
| 3 | **Neon** 霓虹 | Cyberpunk pure-black background with vivid neon text |
| 4 | **Nord** 北极 | Nord color palette — calm and composed |
| 5 | **Dracula** 暗夜 | Dracula theme — purple-black palette |
| 6 | **Retro** 像素 | Classic terminal phosphor-green on black, `#.` progress bar |
| 7 | **Mono** 水墨 | Pure grayscale, ink-wash minimalism |
| 8 | **Candy** 糖果 | Macaron pastel colors, playful and cute |
| 9 | **Sunset** 日落 | Warm sunset tones — orange, red, golden |
| 10 | **Ocean** 深海 | Deep ocean blue-green, calm and mysterious |

---

## Preview

Each theme renders a right-aligned statusline like this (style varies by theme):

```
[Aurora]   ████████░░  23%   ↑12.3k ↓2.1k    󰧑 Sonnet4.6     xiaoming
[Minimal]  [────────╌╌  23%] · ↑12.3k ↓2.1k · Sonnet4.6 · xiaoming
[Neon]     ~ctx:[▓▓▓░░░░░░░  23%] │ ↑12.3k ↓2.1k │ Sonnet4.6 │ xiaoming
[Retro]    >MEM:[###.......  23%] | ↑12.3k ↓2.1k | Sonnet4.6 | xiaoming
[Candy]    [●●●○○○○○○○  23%]    ↑12.3k ↓2.1k   ♦ Sonnet4.6   ♥ xiaoming
```

> Screenshot placeholder: actual ANSI colors render in terminal only.

---

## Quick Install (Interactive)

```bash
git clone https://github.com/xiaomingming2026-svg/claude-statusline-themes.git ~/claude-statusline-themes
cd ~/claude-statusline-themes
bash install.sh
```

The installer will:
1. List all 10 themes with descriptions
2. Ask you to pick a number
3. Back up your existing `~/.claude/statusline-command.sh` to `.bak`
4. Install the selected theme
5. Prompt you to restart Claude Code

---

## Manual Install

Copy any theme script directly:

```bash
# Example: install the Nord (Arctic) theme
cp ~/claude-statusline-themes/themes/04-nord-北极.sh ~/.claude/statusline-command.sh
chmod +x ~/.claude/statusline-command.sh
```

Restart Claude Code after installing.

---

## Skill Install (use `/theme` command)

Install the skill to switch themes interactively inside Claude Code:

```bash
mkdir -p ~/.claude/skills
cp ~/claude-statusline-themes/skill.md ~/.claude/skills/statusline-theme.md
```

After installing the skill, you can type things like:
- "switch theme" — lists all themes and asks which to install
- "switch to neon theme" — installs theme 3 (Neon) directly
- "换成极简主题" — installs theme 2 (Minimal)

---

## Requirements

- [Claude Code](https://claude.ai/code) with statusline configured in `~/.claude/settings.json`
- `jq` (JSON processor) — usually pre-installed or `brew install jq`
- `bc` (basic calculator) — pre-installed on macOS/Linux
- A terminal with 256-color support (virtually all modern terminals)
- Nerd Fonts (recommended, for themes 1/4/5/9/10 which use Nerd Font icons)

---

## Structure

```
claude-statusline-themes/
├── README.md          # This file
├── install.sh         # Interactive installer
├── skill.md           # Claude Code skill file
└── themes/
    ├── 01-aurora-极光.sh
    ├── 02-minimal-极简.sh
    ├── 03-neon-霓虹.sh
    ├── 04-nord-北极.sh
    ├── 05-dracula-暗夜.sh
    ├── 06-retro-像素.sh
    ├── 07-mono-水墨.sh
    ├── 08-candy-糖果.sh
    ├── 09-sunset-日落.sh
    └── 10-ocean-深海.sh
```

---

## License

MIT

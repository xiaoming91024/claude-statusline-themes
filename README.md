# Claude Code Statusline Themes

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
![Platform](https://img.shields.io/badge/platform-macOS%20%7C%20Linux-blue)
![Claude Code](https://img.shields.io/badge/Claude%20Code-statusline-blueviolet)

10 hand-crafted statusline themes for [Claude Code](https://claude.ai/code). Each theme is a self-contained bash script that replaces `~/.claude/statusline-command.sh`. The statusline displays — right-aligned — a **context window progress bar**, **token usage**, **model name**, and **username**.

---

## Table of Contents

- [What Is a Claude Code Statusline?](#what-is-a-claude-code-statusline)
- [Prerequisites](#prerequisites)
- [Theme Gallery](#theme-gallery)
- [Quick Install](#quick-install)
- [Manual Install](#manual-install)
- [Skill Install](#skill-install--theme-command)
- [Uninstall / Restore](#uninstall--restore)
- [Requirements](#requirements)
- [Platform Support](#platform-support)
- [License](#license)

---

## What Is a Claude Code Statusline?

Claude Code can display a custom status bar at the bottom of your terminal via a shell command. You configure it in `~/.claude/settings.json`:

```json
{
  "statusCommand": "bash ~/.claude/statusline-command.sh"
}
```

Claude Code pipes session data (model, token counts, context usage) as JSON to the command's stdin. The script reads that data and prints a styled, right-aligned status line.

This repo provides 10 ready-to-use theme scripts for that status line.

---

## Prerequisites

1. **Claude Code** installed and running.
2. **Statusline configured** — add the following to `~/.claude/settings.json`:
   ```json
   {
     "statusCommand": "bash ~/.claude/statusline-command.sh"
   }
   ```
3. **jq** — `brew install jq` (macOS) or `apt install jq` (Linux).
4. **bc** — pre-installed on macOS/Linux.
5. A terminal with **256-color support** (all modern terminals qualify).
6. **Nerd Fonts** (optional) — themes 1, 4, 5, 9, 10 use Nerd Font glyphs. Install from [nerdfonts.com](https://www.nerdfonts.com/) and set your terminal to use a Nerd Font. ASCII fallbacks work without them.

---

## Theme Gallery

All themes render a right-aligned status line. Colors are ANSI — they look best in a real terminal.

| # | Name | EN / CN | Style |
|---|------|---------|-------|
| 01 | **Aurora** | 极光 | Arctic aurora — gradient blue › purple › green, Powerline feel |
| 02 | **Minimal** | 极简 | Dark-gray segments, `─╌` progress bar, `·` separators, no icons |
| 03 | **Neon** | 霓虹 | Pure black background, vivid cyan / pink / green / yellow text |
| 04 | **Nord** | 北极 | Nord color palette — cool and composed |
| 05 | **Dracula** | 暗夜 | Dracula purple-black, `■□` progress bar |
| 06 | **Retro** | 像素 | Phosphor-green on black, `#.` ASCII progress bar |
| 07 | **Mono** | 水墨 | Pure grayscale, ink-wash minimalism |
| 08 | **Candy** | 糖果 | Macaron pastels on black text, `●○` progress bar |
| 09 | **Sunset** | 日落 | Warm sunset — dark-red › orange › gold |
| 10 | **Ocean** | 深海 | Deep ocean navy › teal, `▓░` progress bar |

**ASCII preview** (actual colors render in terminal):

```
[Aurora]   ctx:[████████░░  81%]  ↑12.3k ↓2.1k   󰧑 Sonnet4.6    xiaoming
[Minimal]  [────────╌╌  23%] · ↑12.3k ↓2.1k · Sonnet4.6 · xiaoming
[Neon]     ~ctx:[▓▓▓▓░░░░░░  40%] │ ↑8.0k ↓1.2k │ Sonnet4.6 │ xiaoming
[Retro]    >MEM:[####......  40%] | ↑8.0k ↓1.2k | Sonnet4.6 | xiaoming
[Candy]    ctx:[●●●●○○○○○○  40%]  ♦ Sonnet4.6  ♥ xiaoming
[Dracula]  ctx:(■■■■□□□□□□  40%)  ↑8.0k ↓1.2k  󰧑 Sonnet4.6   xiaoming
```

---

## Quick Install

```bash
git clone https://github.com/xiaomingming2026-svg/claude-statusline-themes.git ~/claude-statusline-themes
cd ~/claude-statusline-themes
bash install.sh
```

The installer will:

1. List all 10 themes with descriptions
2. Ask you to pick a number (1–10)
3. Back up your existing `~/.claude/statusline-command.sh` → `.bak`
4. Copy the chosen theme into place
5. Remind you to restart Claude Code

---

## Manual Install

Copy any theme script directly:

```bash
# Back up current statusline (optional but recommended)
cp ~/.claude/statusline-command.sh ~/.claude/statusline-command.sh.bak

# Install a theme — replace the filename with your chosen theme
cp ~/claude-statusline-themes/themes/04-nord-北极.sh ~/.claude/statusline-command.sh
chmod +x ~/.claude/statusline-command.sh
```

Then restart Claude Code.

Available filenames:

```
01-aurora-极光.sh   02-minimal-极简.sh   03-neon-霓虹.sh
04-nord-北极.sh     05-dracula-暗夜.sh   06-retro-像素.sh
07-mono-水墨.sh     08-candy-糖果.sh     09-sunset-日落.sh
10-ocean-深海.sh
```

---

## Skill Install — `/theme` command

Install the bundled Claude Code skill to switch themes interactively inside Claude Code itself.

**Step 1 — copy the skill file:**

```bash
mkdir -p ~/.claude/skills
cp ~/claude-statusline-themes/skill.md ~/.claude/skills/statusline-theme.md
```

**Step 2 — use it in Claude Code:**

Just talk to Claude naturally. Examples:

| What you type | What happens |
|---|---|
| `切换主题` / `switch theme` | Claude lists all 10 themes and asks which to install |
| `换成霓虹主题` / `neon theme` | Claude installs theme 3 (Neon) directly |
| `帮我用 Dracula 风格` | Claude installs theme 5 (Dracula) |
| `恢复默认主题` / `restore theme` | Claude restores your `.bak` backup |
| `show me all themes` | Claude shows the full theme table |

No slash command needed — Claude recognizes intent from natural language.

---

## Uninstall / Restore

To restore a backup:

```bash
cp ~/.claude/statusline-command.sh.bak ~/.claude/statusline-command.sh
```

To remove the skill:

```bash
rm ~/.claude/skills/statusline-theme.md
```

---

## Requirements

| Dependency | Version | Install |
|---|---|---|
| Claude Code | any | [claude.ai/code](https://claude.ai/code) |
| jq | ≥ 1.6 | `brew install jq` / `apt install jq` / WSL: `sudo apt install jq` |
| bc | any | pre-installed on macOS/Linux; WSL: `sudo apt install bc` |
| 256-color terminal | — | any modern terminal |
| Nerd Fonts | any | optional, [nerdfonts.com](https://www.nerdfonts.com/) |

---

## Platform Support

| Platform | Support | Notes |
|---|---|---|
| macOS | ✅ Full | Works out of the box |
| Linux | ✅ Full | Works out of the box |
| Windows — WSL2 | ✅ Full | Recommended for Windows users (see below) |
| Windows — Git Bash | ⚠️ Partial | `bc` often missing; ANSI colors may vary |
| Windows — PowerShell / CMD | ❌ Not supported | No native bash runtime |

### Windows via WSL2 (Recommended)

WSL2 gives you a full Linux environment inside Windows. All themes work identically to Linux.

**1. Install WSL2** (run in PowerShell as Administrator):

```powershell
wsl --install
```

Restart when prompted. Ubuntu is installed by default.

**2. Install dependencies** (inside WSL terminal):

```bash
sudo apt update && sudo apt install -y jq bc
```

**3. Install a Nerd Font** (optional, for themes 1/4/5/9/10):

Download any font from [nerdfonts.com](https://www.nerdfonts.com/), install it on Windows, then set **Windows Terminal → Settings → your WSL profile → Font face** to that font.

**4. Run Claude Code inside WSL** and follow the normal install steps:

```bash
git clone https://github.com/xiaomingming2026-svg/claude-statusline-themes.git ~/claude-statusline-themes
cd ~/claude-statusline-themes
bash install.sh
```

### Windows via Git Bash (Limited)

Git Bash includes bash but is missing `bc` by default, which breaks the token `k`-unit formatting. You can work around it:

```bash
# Install bc via MSYS2 package manager (if using Git for Windows with MSYS2)
pacman -S bc

# Or install jq manually — download the Windows binary from https://jqlang.github.io/jq/
# and place jq.exe somewhere on your PATH
```

Themes **02-Minimal** and **07-Mono** are the most Git Bash-friendly (no Nerd Fonts, simpler bar characters).

> **Tip:** Windows Terminal + WSL2 is the best terminal experience on Windows and fully supports all themes and ANSI 256 colors.

---

## License

MIT — see [LICENSE](LICENSE).

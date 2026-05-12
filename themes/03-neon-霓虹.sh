#!/usr/bin/env bash
# Theme: 03-neon-霓虹 | Neon / Cyberpunk style | 赛博朋克，纯黑底，亮彩文字

input=$(cat)

# ── ANSI 基础 ──────────────────────────────────────────────────
RESET="\033[0m"
BOLD="\033[1m"
BG_BLACK="\033[48;5;16m"

# ── 从 JSON 读取数据 ────────────────────────────────────────────
user=$(whoami)
model=$(echo "$input" | jq -r '.model.display_name // empty')
[ -z "$model" ] && model="Claude"
model_short=$(echo "$model" | sed 's/Claude //;s/ Sonnet/Sonnet/;s/ Opus/Opus/;s/ Haiku/Haiku/')
input_tokens=$(echo "$input" | jq -r '.context_window.current_usage.input_tokens // empty')
output_tokens=$(echo "$input" | jq -r '.context_window.current_usage.output_tokens // empty')
total_input=$(echo "$input" | jq -r '.context_window.total_input_tokens // empty')
total_output=$(echo "$input" | jq -r '.context_window.total_output_tokens // empty')
used_pct=$(echo "$input" | jq -r '.context_window.used_percentage // empty')

format_tokens() {
    local n="$1"
    if [ -z "$n" ] || [ "$n" = "null" ]; then echo "0"; return; fi
    if [ "$n" -ge 1000 ]; then
        printf "%.1fk" "$(echo "scale=1; $n / 1000" | bc)"
    else echo "$n"; fi
}

# ── 主题配色（纯黑底 + 亮彩前景）─────────────────────────────
CTX_LOW="${BG_BLACK}\033[38;5;51m${BOLD}"    # 亮青
CTX_MID="${BG_BLACK}\033[38;5;226m${BOLD}"   # 亮黄
CTX_HIGH="${BG_BLACK}\033[38;5;196m${BOLD}"  # 亮红
TOKEN_COLOR="${BG_BLACK}\033[38;5;201m${BOLD}" # 热粉
MODEL_COLOR="${BG_BLACK}\033[38;5;118m${BOLD}" # 霓虹绿
USER_COLOR="${BG_BLACK}\033[38;5;226m${BOLD}"  # 亮黄

# ── 构建进度条（▓ 已用，░ 空余）──────────────────────────────
BAR_WIDTH=10

build_context_bar() {
    local pct="$1"
    if [ -z "$pct" ] || [ "$pct" = "null" ]; then
        local empty=""
        for i in $(seq 1 $BAR_WIDTH); do empty="${empty}░"; done
        printf "~ctx:[%s  --%%]" "$empty"
        return
    fi
    local used_int
    used_int=$(printf "%.0f" "$pct")
    local filled=$(( used_int * BAR_WIDTH / 100 ))
    [ "$filled" -gt "$BAR_WIDTH" ] && filled=$BAR_WIDTH
    local empty=$(( BAR_WIDTH - filled ))
    local bar_filled=""
    local bar_empty=""
    for i in $(seq 1 $filled); do bar_filled="${bar_filled}▓"; done
    for i in $(seq 1 $empty);  do bar_empty="${bar_empty}░";  done
    printf "~ctx:[%s%s %3d%%]" "$bar_filled" "$bar_empty" "$used_int"
}

# ── Token 显示 ─────────────────────────────────────────────────
token_display=""
if [ -n "$input_tokens" ] && [ "$input_tokens" != "null" ] && [ "$input_tokens" != "0" ]; then
    fmt_in=$(format_tokens "$input_tokens")
    fmt_out=$(format_tokens "$output_tokens")
    token_display="↑${fmt_in} ↓${fmt_out}"
elif [ -n "$total_input" ] && [ "$total_input" != "null" ] && [ "$total_input" != "0" ]; then
    fmt_in=$(format_tokens "$total_input")
    fmt_out=$(format_tokens "$total_output")
    token_display="↑${fmt_in} ↓${fmt_out}"
fi

# ── 选择 ctx 颜色 ──────────────────────────────────────────────
if [ -n "$used_pct" ] && [ "$used_pct" != "null" ]; then
    used_int=$(printf "%.0f" "$used_pct")
    if [ "$used_int" -ge 80 ]; then
        ctx_color="${CTX_HIGH}"
    elif [ "$used_int" -ge 50 ]; then
        ctx_color="${CTX_MID}"
    else
        ctx_color="${CTX_LOW}"
    fi
else
    ctx_color="${CTX_LOW}"
fi

# ── 分隔符：` │ ` ──────────────────────────────────────────────
SEP=" │ "

# ── 组装可见文字（计算宽度）───────────────────────────────────
ctx_plain=$(build_context_bar "$used_pct")
plain_ctx=" ${ctx_plain} "
plain_model=" ${model_short} "
plain_user=" ${user} "

if [ -n "$token_display" ]; then
    plain_token=" ${token_display} "
    plain_total="${plain_ctx}${SEP}${plain_token}${SEP}${plain_model}${SEP}${plain_user}"
else
    plain_total="${plain_ctx}${SEP}${plain_model}${SEP}${plain_user}"
fi

visible_len=$(printf "%s" "$plain_total" | awk '{print length($0)}')
term_width=${COLUMNS:-$(tput cols 2>/dev/null || echo 220)}
padding=$(( term_width - visible_len ))
[ "$padding" -lt 0 ] && padding=0

# ── 输出 ───────────────────────────────────────────────────────
output=""
[ "$padding" -gt 0 ] && output+=$(printf "%${padding}s" "")

output+=$(printf "${ctx_color} %s ${RESET}" "$ctx_plain")
output+="${SEP}"

if [ -n "$token_display" ]; then
    output+=$(printf "${TOKEN_COLOR} %s ${RESET}" "$token_display")
    output+="${SEP}"
fi

output+=$(printf "${MODEL_COLOR} %s ${RESET}" "$model_short")
output+="${SEP}"
output+=$(printf "${USER_COLOR} %s ${RESET}" "$user")

printf "%b" "$output"

#!/data/data/com.termux/files/usr/bin/bash

BRAND="CODEX BD"
TOOL="CODEXBD-IMGVAULT"
DEV="Khokon Talukdar"
VER="v5.2"

G='\033[1;32m'
C='\033[1;36m'
R='\033[1;31m'
Y='\033[1;33m'
M='\033[1;35m'
B='\033[1;34m'
W='\033[1;37m'
D='\033[0;90m'
RST='\033[0m'

# Distinct color palette for each letter of CODEX BD
LETTER_COLORS=("$G" "$C" "$Y" "$M" "$B" "$R" "$W")

# Single unified 42-char sci-fi frame
BOX_W=42
TOP_FRAME="+----------------------------------------+"
SEP_FRAME="+----------------------------------------+"
BOT_FRAME="+----------------------------------------+"

# Futuristic custom shell prompt active only inside codexbd-imgvault
tool_shell_prompt() {
    local idx=$(((RANDOM + 1) % ${#LETTER_COLORS[@]}))
    local pcol="${LETTER_COLORS[$idx]}"
    printf "%b╭─[%b⚡%b]══(%b%s%b::%b%s%b)══[%bACTIVE%b]\n" \
        "$C" "$pcol" "$C" "$pcol" "$BRAND" "$C" "$Y" "$TOOL" "$C" "$G" "$C"
    printf "%b╰─>%b⟁%b " "$C" "$M" "$W"
    printf "%b" "$RST"
}

type_fx() {
    local txt="$1"
    local spd="${2:-0.01}"
    local col="${3:-$G}"
    local i=0
    local n=${#txt}
    printf "%b" "$col"
    while [ "$i" -lt "$n" ]; do
        printf "%s" "${txt:$i:1}"
        sleep "$spd"
        i=$((i + 1))
    done
    printf "%b\n" "$RST"
}

# Print a single line inside the 42-char unified frame
in_box() {
    local content="$1"
    local bcol="${2:-$C}"
    local plain
    plain=$(printf "%b" "$content" | sed -E 's/\x1b\[[0-9;]*m//g')
    local max_inner=$((BOX_W - 4))
    if [ "${#plain}" -gt "$max_inner" ]; then
        plain="${plain:0:$max_inner}"
        content=$(printf "%b" "$content" | cut -c 1-"$max_inner")
    fi
    local pad=$((max_inner - ${#plain}))
    [ "$pad" -lt 0 ] && pad=0
    printf "%b| %b%s%*s %b|\n" "$bcol" "$content" "" "$pad" "" "$bcol"
    printf "%b" "$RST"
}

scan_fx() {
    local lbl="$1"
    local codes=("0x7F" "0xA9" "0xE4" "0x1B" "0x9C" "0x5D")
    printf "%b%s\n" "$C" "$TOP_FRAME"
    local k=0
    while [ "$k" -lt 10 ]; do
        local h="${codes[$((k % 6))]}"
        local col="${LETTER_COLORS[$((k % 7))]}"
        printf "\r%b| %b%-24s %b[%s] %b|" "$C" "$W" "$lbl" "$col" "$h" "$C"
        sleep 0.05
        k=$((k + 1))
    done
    printf "\r%b| %b%-24s %b[OK]   %b|\n" "$C" "$W" "$lbl" "$G" "$C"
    printf "%b%s%b\n" "$C" "$BOT_FRAME" "$RST"
}

bar_fx() {
    local lbl="$1"
    printf "%b%s\n" "$C" "$TOP_FRAME"
    in_box "${W}${lbl}" "$C"
    local pct=0
    while [ "$pct" -le 100 ]; do
        local done_b=$((pct / 5))
        local rem_b=$((20 - done_b))
        local bar=""
        local a=0
        while [ "$a" -lt "$done_b" ]; do
            bar="${bar}#"
            a=$((a + 1))
        done
        local b=0
        while [ "$b" -lt "$rem_b" ]; do
            bar="${bar}."
            b=$((b + 1))
        done
        printf "\r%b| %b[%s] %b%3d%%  %b|" "$C" "$G" "$bar" "$Y" "$pct" "$C"
        sleep 0.025
        pct=$((pct + 10))
    done
    printf "\n%b%s%b\n" "$C" "$BOT_FRAME" "$RST"
}

# CODEX BD side-by-side logo: each letter (C, O, D, E, X, B, D) has its own color & shifts
print_codex_bd() {
    local shift="${1:-0}"
    local lines=(
        "  ██████╗  ██████╗  ██████╗  ███████╗██╗  ██╗    ██████╗ ██████╗ "
        " ██╔════╝ ██╔═══██╗ ██╔══██╗ ██╔════╝╚██╗██╔╝    ██╔══██╗██╔══██╗"
        " ██║      ██║   ██║ ██║  ██║ █████╗   ╚███╔╝     ██████╔╝██║  ██║"
        " ██║      ██║   ██║ ██║  ██║ ██╔══╝   ██╔██╗     ██╔══██╗██║  ██║"
        " ╚██████╗ ╚██████╔╝ ██████╔╝ ███████╗██╔╝╚██╗    ██████╔╝██████╔╝"
        "  ╚═════╝  ╚═════╝  ╚═════╝  ╚══════╝╚═╝  ╚═╝    ╚═════╝ ╚═════╝ "
    )

    letter_at_col() {
        local col="$1"
        if [ "$col" -lt 10 ]; then
            echo 0
        elif [ "$col" -lt 20 ]; then
            echo 1
        elif [ "$col" -lt 30 ]; then
            echo 2
        elif [ "$col" -lt 40 ]; then
            echo 3
        elif [ "$col" -lt 48 ]; then
            echo 4
        elif [ "$col" -lt 57 ]; then
            echo 5
        else
            echo 6
        fi
    }

    local r=0
    while [ "$r" -lt "${#lines[@]}" ]; do
        local line="${lines[$r]}"
        local c=0
        local out=""
        local n=${#line}
        while [ "$c" -lt "$n" ]; do
            local ch="${line:$c:1}"
            if [ "$ch" != " " ]; then
                local l_idx
                l_idx=$(letter_at_col "$c")
                local c_idx=$(((l_idx + shift) % ${#LETTER_COLORS[@]}))
                out="${out}${LETTER_COLORS[$c_idx]}${ch}"
            else
                out="${out} "
            fi
            c=$((c + 1))
        done
        printf "%b%b\n" "$out" "$RST"
        r=$((r + 1))
    done
}

# Single unified sci-fi dashboard (header + menu + detailed guide + warning)
render_dashboard() {
    clear
    local step=0
    while [ "$step" -lt 5 ]; do
        clear
        print_codex_bd "$step"
        sleep 0.08
        step=$((step + 1))
    done

    printf "%b%s\n" "$C" "$TOP_FRAME"
    in_box "${W}BRAND : ${G}${BRAND} ${C}(${VER})" "$C"
    in_box "${W}TOOL  : ${C}${TOOL}" "$C"
    in_box "${W}DEV   : ${Y}${DEV}" "$C"
    in_box "${G}ROLE  : ${W}HIDE & EXTRACT FILES IN IMAGE" "$C"
    in_box "${R}[!] ETHICAL USE ONLY // NO MISUSE" "$C"
    printf "%b%s\n" "$C" "$SEP_FRAME"
    in_box "${G}[01] ${W}Hide File or Folder in Image" "$C"
    in_box "${C}[02] ${W}Extract Hidden Files from Image" "$C"
    in_box "${Y}[03] ${W}List Current Workspace Files" "$C"
    in_box "${R}[00] ${W}Exit Tool" "$C"
    printf "%b%s\n" "$C" "$SEP_FRAME"
    in_box "${Y}DETAILED PATH & USAGE GUIDE" "$C"
    in_box "${G}1. Grant access: ${W}termux-setup-storage" "$C"
    in_box "${C}2. Internal: ${W}~/storage/shared/..." "$C"
    in_box "${D}   Ex: ~/storage/shared/Download/a.jpg" "$C"
    in_box "${M}3. SD Card : ${W}~/storage/external-1/..." "$C"
    in_box "${D}   Ex: ~/storage/external-1/img.jpg" "$C"
    in_box "${Y}4. Find SD name: ${W}ls ~/storage" "$C"
    in_box "${W}5. Local file: ${G}photo.jpg ${D}(same dir)" "$C"
    printf "%b%s%b\n\n" "$C" "$BOT_FRAME" "$RST"
}

# Distinct Exit Animation + Motivation + Warning
goodbye_screen() {
    clear
    local frames=(
        "[#....................................]"
        "[########.............................]"
        "[################.....................]"
        "[########################.............]"
        "[################################.....]"
        "[#####################################]"
    )
    local f=0
    while [ "$f" -lt "${#frames[@]}" ]; do
        clear
        printf "\n\n"
        printf "%b  CLOSING CODEXBD-IMGVAULT...%b\n\n" "$R" "$RST"
        printf "%b  %s%b\n" "$C" "${frames[$f]}" "$RST"
        sleep 0.08
        f=$((f + 1))
    done

    clear
    print_codex_bd 3
    printf "%b%s\n" "$M" "$TOP_FRAME"
    in_box "${G}GOODBYE // SESSION TERMINATED" "$M"
    in_box "${C}BRAND : ${G}${BRAND} ${W}| ${Y}${DEV}" "$M"
    printf "%b%s%b\n\n" "$M" "$BOT_FRAME" "$RST"

    type_fx "MOTIVATION: Stay focused and disciplined. Real mastery grows step by step." 0.01 "$C"
    echo ""
    type_fx "WARNING: Use this tool strictly for legal and ethical purposes only." 0.01 "$R"
    echo ""
    type_fx "Goodbye! See you next session." 0.012 "$G"
    echo ""
}

hide_payload() {
    render_dashboard
    type_fx ">> HIDE PAYLOAD MODULE" 0.01 "$G"
    echo ""

    tool_shell_prompt
    printf "%bCover Img : %b" "$C" "$G"
    read -r img_path
    [ ! -f "$img_path" ] && { printf "%b[!] Cover image not found%b\n" "$R" "$RST"; sleep 1.5; return; }

    tool_shell_prompt
    printf "%bTarget    : %b" "$C" "$G"
    read -r target_path
    [ ! -e "$target_path" ] && { printf "%b[!] Target not found%b\n" "$R" "$RST"; sleep 1.5; return; }

    tool_shell_prompt
    printf "%bOutput Img: %b" "$C" "$G"
    read -r out_img
    [ -z "$out_img" ] && out_img="codexbd_imgvault_out.jpg"

    local tmp_zip="/data/data/com.termux/files/usr/tmp/cbiv_$$.zip"
    echo ""
    scan_fx "Packing target"
    if ! zip -rq "$tmp_zip" "$target_path"; then
        rm -f "$tmp_zip"
        printf "%b[!] Archive failed%b\n" "$R" "$RST"
        sleep 1.5
        return
    fi

    bar_fx "Injecting into image"
    cat "$img_path" "$tmp_zip" > "$out_img"
    rm -f "$tmp_zip"

    echo ""
    printf "%b[+] SAVED : %b%s%b\n" "$G" "$W" "$out_img" "$RST"
    read -r -p $'\nENTER...'
}

extract_payload() {
    render_dashboard
    type_fx ">> EXTRACT PAYLOAD MODULE" 0.01 "$Y"
    echo ""

    tool_shell_prompt
    printf "%bStealth Img: %b" "$C" "$G"
    read -r src_img
    [ ! -f "$src_img" ] && { printf "%b[!] Image not found%b\n" "$R" "$RST"; sleep 1.5; return; }

    tool_shell_prompt
    printf "%bOut Folder : %b" "$C" "$G"
    read -r out_dir
    [ -z "$out_dir" ] && out_dir="codexbd_extracted"

    echo ""
    scan_fx "Scanning bytes"
    bar_fx "Extracting data"

    mkdir -p "$out_dir"
    if unzip -q -o "$src_img" -d "$out_dir" 2>/dev/null; then
        echo ""
        printf "%b[+] SAVED TO: %b./%s/%b\n" "$G" "$W" "$out_dir" "$RST"
        ls -1 "$out_dir"
    else
        rmdir "$out_dir" 2>/dev/null
        printf "%b[!] No hidden archive found%b\n" "$R" "$RST"
    fi
    read -r -p $'\nENTER...'
}

list_files() {
    render_dashboard
    type_fx ">> WORKSPACE FILES" 0.01 "$C"
    echo ""
    scan_fx "Reading files"
    echo ""
    ls -lh
    read -r -p $'\nENTER...'
}

while true; do
    render_dashboard
    tool_shell_prompt
    read -r choice

    case "$choice" in
        1|01) hide_payload ;;
        2|02) extract_payload ;;
        3|03) list_files ;;
        0|00)
            goodbye_screen
            exit 0
            ;;
        *)
            printf "%b[!] Invalid option%b\n" "$R" "$RST"
            sleep 1
            ;;
    esac
done

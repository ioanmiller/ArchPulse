#!/bin/bash

PANEL_WIDTH=48

# Panel top border
panel_top() {
    local title="$1"
    local line

    printf -v line "%*s" \
        "$((PANEL_WIDTH - ${#title} - 3))" ""

    printf "%b╭─ %b%s%b %s╮%b\n" \
    "$SLATE" "$WHITE" "$title" "$SLATE" \
    "${line// /─}" "$RESET"
}

# Panel bottom border
panel_bottom() {
    local line

    printf -v line "%*s" "$PANEL_WIDTH" ""

    printf "%b╰%s╯%b\n" \
        "$SLATE" "${line// /─}" "$RESET"
}

# Panel content
panel_row() {
    local LC_ALL=C.UTF-8
    local text="$1"
    local colour="${2:-$WHITE}"

    text="${text:0:$((PANEL_WIDTH - 2))}"
    local padding=$((PANEL_WIDTH - ${#text} - 1))

    printf "%b│%b %b%s%b%*s%b│%b\n" \
        "$SLATE" "$RESET" "$colour" "$text" \
        "$RESET" "$padding" "" "$SLATE" "$RESET"
}

# Enhanced resource bar
fancy_bar() {
    local label="$1"
    local usage="$2"
    local width=20
    local filled=$((usage * width / 100))
    local bar=""
    local colour="$SILVER"
    local line
    local i

    for ((i=0; i<width; i++)); do
    if ((i < filled)); then
        bar+="█"
    else
        bar+="·"
    fi
done

    if ((usage >= THRESHOLD)); then
        colour="$RED"
    fi

    printf -v line "%-10s %s %3d%%" \
        "$label" "$bar" "$usage"

    panel_row "$line" "$colour"
}

# Enhanced dashboard interface
render_fancy() {
    local line

    panel_top "ARCHPULSE"
    panel_row "System Performance Monitor"
    panel_row "Host: $(hostname)"
    panel_row "Time: $(date '+%H:%M:%S')"
    panel_row "Uptime: $(uptime -p)"
    panel_bottom

    echo

    panel_top "RESOURCE UTILISATION"
    fancy_bar "CPU" "$CPU"
    fancy_bar "Memory" "$MEMORY"
    fancy_bar "Disk" "$DISK"
    panel_bottom

    echo

    panel_top "HARDWARE MONITORING"
    panel_row "Battery: $(battery_status)"
    panel_row "CPU Temp: $(cpu_temp)"
    panel_row "SSD Temp: $(ssd_temp)"
    panel_row "Wi-Fi Temp: $(wifi_temp)"
    panel_bottom

    echo

    panel_top "TOP PROCESSES"

    while IFS= read -r line; do
        panel_row "$line"
    done < <(ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6)

    panel_bottom

    echo
    printf "%b[Q] Quit | Enhanced Mode%b\n" "$GREY" "$RESET"
}

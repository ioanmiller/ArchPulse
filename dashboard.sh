#!/bin/bash

# Dashboard separator
separator() {
    printf "%b%s%b\n" "$SLATE" \
        "──────────────────────────────────────────────" "$RESET"
}

# Display section headings
section() {
    echo
    printf "%b%s%b\n" "$WHITE" "$1" "$RESET"
    separator
}

# Display hardware information
metric() {
    printf "%b%-19s%b %s\n" \
        "$GREY" "$1" "$RESET" "${2:-Not available}"
}

# Enhanced dashboard interface
render_fancy() {
    separator
    printf "%bARCHPULSE%b\n" "$WHITE" "$RESET"
    printf "%bSystem Performance Monitor%b\n" "$GREY" "$RESET"
    separator

    metric "Host" "$(hostname)"
    metric "Time" "$(date '+%H:%M:%S')"
    metric "Uptime" "$(uptime -p)"

    section "RESOURCE UTILISATION"

    draw_bar "CPU" "$CPU"
    draw_bar "Memory" "$MEMORY"
    draw_bar "Disk" "$DISK"

    section "HARDWARE MONITORING"

    metric "Battery" "$(battery_status)"
    metric "CPU Temperature" "$(cpu_temp)"
    metric "SSD Temperature" "$(ssd_temp)"
    metric "Wi-Fi Temperature" "$(wifi_temp)"

    section "TOP PROCESSES"

    ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6

    echo
    separator
    printf "%b[Q] Quit | Enhanced Mode%b\n" "$GREY" "$RESET"
}

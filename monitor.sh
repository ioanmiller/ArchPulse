#!/bin/bash
export LC_ALL=C

# Dashboard selection
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
THEME="${1:-classic}"

if [[ "$THEME" == "fancy" ]]; then
    source "$SCRIPT_DIR/dashboard.sh"
fi

# Dashboard visual
WHITE='\033[38;2;245;245;245m'
SILVER='\033[38;2;192;192;192m'
GREY='\033[38;2;144;144;144m'
SLATE='\033[38;2;96;96;96m'
CHARCOAL='\033[38;2;53;53;53m'
RED='\033[38;2;196;122;122m'
RESET='\033[0m'

THRESHOLD=80

# Read CPU
cpu_stats() {
    awk '/^cpu / {
        printf "%.0f %.0f\n",
        $2+$3+$4+$5+$6+$7+$8+$9,
        $5+$6
    }' /proc/stat
}

# Resource usage bar
draw_bar() {
    local label=$1
    local usage=$2
    local width=25
    local filled=$((usage * width / 100))
    local colour=$SILVER
    local i

    (( filled > width )) && filled=$width

    if (( usage >= THRESHOLD )); then
        colour=$RED
    elif (( usage >= 60 )); then
        colour=$WHITE
    fi

    printf "%b%-10s%b" "$GREY" "$label" "$RESET"

    for ((i=0; i<width; i++)); do
        if (( i < filled )); then
            printf "%b█" "$colour"
        else
            printf "%b░" "$CHARCOAL"
        fi
    done

    printf "%b %3d%%%b\n" "$colour" "$usage" "$RESET"
}

# Restore the terminal cursor when exiting
trap 'printf "\033[?2026l\033[?25h\033[0m\n"' EXIT
trap 'exit 130' INT

printf '\033[?25l'

while true; do

    # Calculate CPU usage
    read -r total1 idle1 < <(cpu_stats)
    sleep 1
    read -r total2 idle2 < <(cpu_stats)

    delta=$((total2-total1))

    if (( delta > 0 )); then
        CPU=$((100 * (delta-idle2+idle1) / delta))
    else
        CPU=0
    fi


# Battery information

battery_status() {
    for battery in /sys/class/power_supply/BAT*; do
        if [[ -r "$battery/capacity" && -r "$battery/status" ]]; then
            printf "%s%% (%s)\n" \
                "$(cat "$battery/capacity")" \
                "$(cat "$battery/status")"
            return
        fi
    done

    echo "Not available"
}

# CPU temperature
  cpu_temp() {
    sensors | awk '/^Package id 0:/ {printf "%.1f°C\n", $4; exit}'
}

# Read SSD temperature
ssd_temp() {
    sensors | awk '/^Composite:/ {printf "%.1f°C\n", $2; exit}'
}

# Read Wi-Fi temperature
wifi_temp() {
    sensors | awk '
        /^iwlwifi/ {found=1}
        /^$/ {found=0}
        found && /^temp1:/ {printf "%.1f°C\n", $2; exit}
    '
}
        
    # Collect memory and disk information
    MEMORY=$(free | awk '/^Mem:/ {
        printf "%d", 100*($2-$7)/$2
    }')

    DISK=$(df -P / | awk 'NR==2 {
        gsub(/%/, "", $5)
        print $5
    }')

    # Refresh dashboard
printf '\033[?2026h\033[H\033[2J'

if [[ "$THEME" == "fancy" ]]; then
    render_fancy
else

    printf "%b" "$WHITE"
    echo "========================================"
    echo "          ARCH SYSTEM MONITOR"
    echo "========================================"
    printf "%b" "$RESET"

    echo "Host: $(hostname)"
    echo "Time: $(date '+%H:%M:%S')"
    echo "Uptime: $(uptime -p)"

    echo
    printf "%bRESOURCE UTILISATION%b\n\n" "$WHITE" "$RESET"

    draw_bar "CPU" "$CPU"
    draw_bar "Memory" "$MEMORY"
    draw_bar "Disk" "$DISK"


echo
printf "%bHARDWARE MONITORING%b\n\n" "$WHITE" "$RESET"

printf "%-18s %s\n" "Battery:" "$(battery_status)"
printf "%-18s %s\n" "CPU Temperature:" "$(cpu_temp)"
printf "%-18s %s\n" "SSD Temperature:" "$(ssd_temp)"
printf "%-18s %s\n" "Wi-Fi Temperature:" "$(wifi_temp)"


echo
printf "%bTOP PROCESSES%b\n\n" "$WHITE" "$RESET"

ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6

    echo
    printf "%b========================================%b\n" "$SLATE" "$RESET"
    printf "%b[Q] Quit%b\n" "$GREY" "$RESET"

   fi
    
   # end of refresh
    printf '\033[?2026l'
   
    # Refresh or quit
    read -rsn1 -t 2 key || true

    if [[ "$key" == "q" || "$key" == "Q" ]]; then
        break
    fi

done


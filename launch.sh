#!/bin/bash

# Locate the ArchPulse directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Launch in a separate window
kitty --title "ArchPulse" bash "$SCRIPT_DIR/monitor.sh" "$@" &

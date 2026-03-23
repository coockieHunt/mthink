#!/bin/bash

usage() {
    echo "Usage: mthink [-r] \"MESSAGE\" [WPM]"
    echo "  -r        Repeat in loop until Ctrl+C"
    echo "  MESSAGE   Uppercase only (auto-converted)"
    echo "  WPM       Speed (default: 12)"
    exit 1
}

REPEAT=false
WPM=12

while getopts "r" opt; do
    case $opt in
        r) REPEAT=true ;;
        *) usage ;;
    esac
done
shift $((OPTIND -1))

[[ -z "$1" ]] && usage

MSG="${1^^}"
[[ -n "$2" ]] && WPM=$2

run() {
    echo "[mthink] Message: $MSG | WPM: $WPM | Repeat: $REPEAT"
    sudo MSG="$MSG" WPM="$WPM" thinkmorse &
    wait $!
}

if $REPEAT; then
    count=0
    trap 'echo ""; echo "[mthink] Stopped after $count loop(s)."; kill 0; exit 0' INT
    while true; do
        count=$((count + 1))
        echo "[mthink] Loop #$count"
        run
    done
else
    run
fi

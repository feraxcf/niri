#!/usr/bin/env bash


is-off() {
    local screen="$1"
    
    [ -z "$screen" ] && return 127
    
    niri msg outputs | grep "$screen" -A 1 | grep Disabled >/dev/null 2>&1 # If 0 is off
}

turn-on () { niri msg output "$1" on ; }
turn-off() { niri msg output "$1" off; }

toggle-focus() {
    local screens=( "DP-2" "DP-3" )
    local mode="on"
    
    for screen in "${screens[@]}"; do
        is-off "$screen"
        local result="$?"
        
        case "$result" in
            
            0) turn-on  "$screen"; mode="on"  ;;
            1) turn-off "$screen"; mode="off" ;;
            127) echo "$screen --> error"; return 127;;
            
        esac
    done
    
    [ "$mode" = "on" ] && notify-send "niri" "Turning on ${screens[*]}" -t 1500
}

toggle-focus

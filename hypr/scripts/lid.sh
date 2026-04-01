#!/bin/bash

INTERNAL="eDP-1"
EXTERNAL="HDMI-A-1"

# Check if the lid is open
if grep -q open /proc/acpi/button/lid/LID/state; then
    # LID OPEN: Re-enable internal monitor
    hyprctl keyword monitor "$INTERNAL, preferred, auto, 1"
    hyprctl dispatch dpms on eDP-1
else
    # LID CLOSED: Check if external monitor is connected
    if hyprctl monitors | grep -q "$EXTERNAL"; then
        # Disable internal logically AND cut power
        hyprctl keyword monitor "$INTERNAL, disable"
        hyprctl dispatch dpms off eDP-1

    fi
fi
#!/bin/bash
TEMP=$(busctl --user get-property rs.wl-gammarelay / rs.wl.gammarelay Temperature | awk '{print $2}')

if [ "$TEMP" -eq 6500 ]; then
	busctl --user set-property rs.wl-gammarelay / rs.wl.gammarelay Temperature q 3500
	notify-send "Night Light" "Night Light Activated (3500K)" --icon=display
else
	busctl --user set-property rs.wl-gammarelay / rs.wl.gammarelay Temperature q 6500
	notify-send "Night Light" "Night Light Deactivated (6500k)" --icon=display
fi

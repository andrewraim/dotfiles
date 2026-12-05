#!/usr/bin/env bash
xprop -spy -root _NET_ACTIVE_WINDOW | while read -r _; do
	TITLE=$(xdotool getactivewindow getwindowname 2>/dev/null | cut -c1-45)
	xsetroot -name "${TITLE:-Desktop}"
done


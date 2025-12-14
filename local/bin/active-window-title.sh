#!/bin/bash

win_id=$(xprop -root _NET_ACTIVE_WINDOW | awk '{print $5}')
title=$(xprop -id "$win_id" WM_NAME 2>/dev/null | cut -d '"' -f 2)

# Hide when no window is focused
if [ -z "$title" ] || [ "$title" == "xfdesktop" ]; then
    echo "<txt>Ubuntu Desktop</txt>"
else
    echo "<txt><span weight='bold' fgcolor='#CCCCCC'>  $title</span></txt>"
fi

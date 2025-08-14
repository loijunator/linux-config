#!/bin/bash

# see man zscroll for documentation of the following parameters
zscroll -l 30 \
        --delay 0.5 \
        --scroll-padding " |  " \
	--match-command "/home/loijun/.config/scripts/player-title.sh $STATUS" \
        --match-text "Playing" "--scroll 1" \
        --match-text "Paused" "--scroll 0" \
        --update-check true "/home/loijun/.config/scripts/player-title.sh" &

wait


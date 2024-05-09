#!/bin/bash

echo $(echo $(wpctl get-volume @DEFAULT_AUDIO_SINK@ | tr -dc '0-9')| sed 's/^0*//')

pactl subscribe | rg --line-buffered "on sink" | while read -r _; do
    echo $(echo $(wpctl get-volume @DEFAULT_AUDIO_SINK@ | tr -dc '0-9')| sed 's/^0*//')
done

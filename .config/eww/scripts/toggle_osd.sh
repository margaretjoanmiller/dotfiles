#!/bin/bash

no_error() {
    pkill checkvolume.sh
    ~/.config/eww/scripts/checkvolume.sh &
}

error() {
    ~/.config/eww/scripts/checkvolume.sh &
}

no_error || error

# requieres pamixer

case $1 in
--up)
    wpctl set-mute @DEFAULT_AUDIO_SINK@ 0 >/dev/null
    wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 5%+ >/dev/null
    ;;
--down)
    wpctl set-mute @DEFAULT_AUDIO_SINK@ 0 >/dev/null
    wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 5%- >/dev/null
    ;;
--toggle)
    wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle >/dev/null
    ;;
esac

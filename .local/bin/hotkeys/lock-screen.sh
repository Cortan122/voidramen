#!/bin/sh

set -e

if pgrep i3lock >/dev/null; then
  exit
fi

sleep 1 && xdotool click 1 &

if [ "$1" = "--suspend" ]; then
  sleep 1 && systemctl suspend-then-hibernate &
fi

# todo: force it to redraw itself
dunstctl set-paused true
i3lock -i ~/.config/wall-lock.png --show-keyboard-layout --nofork
dunstctl set-paused false

pkill --signal SIGRTMIN+12 i3blocks

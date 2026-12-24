#!/bin/sh
choice=$(printf '%s\n' Sleep Restart 'Shut Down' | vicinae dmenu -p 'Power')
case "$choice" in
  Sleep|Restart|'Shut Down') ;;
  *) exit 0 ;;
esac
confirm=$(printf '%s\n' Cancel Confirm | vicinae dmenu -p "$choice?")
[ "$confirm" = Confirm ] || exit 0
case "$choice" in
  Sleep) systemctl suspend ;;
  Restart) systemctl reboot ;;
  'Shut Down') systemctl poweroff ;;
esac

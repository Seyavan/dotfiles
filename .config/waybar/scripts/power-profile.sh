#!/bin/sh
if ! command -v powerprofilesctl >/dev/null; then
  printf '%s\n' 'Power Profiles Daemon is not installed.' | vicinae dmenu -p 'Power profile' >/dev/null
  exit 1
fi
profile=$(powerprofilesctl list | sed -nE 's/^[* ]*(performance|balanced|power-saver):.*/\1/p' | vicinae dmenu -p 'Power profile')
case "$profile" in
  performance|balanced|power-saver) powerprofilesctl set "$profile" ;;
esac

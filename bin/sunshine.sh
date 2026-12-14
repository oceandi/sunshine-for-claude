#!/bin/sh
# Starts Sunshine Story Reels as Claude's go-between: the app itself, run with --mcp, opens no
# window and speaks over stdin and stdout to the Sunshine that is open on this Mac.
#
# This file starts one program and nothing else: the Sunshine app, which the person installed
# from the Mac App Store. It downloads nothing and sends nothing anywhere.
for APP in "/Applications/Sunshine.app" "$HOME/Applications/Sunshine.app"; do
  [ -x "$APP/Contents/MacOS/Sunshine" ] && exec "$APP/Contents/MacOS/Sunshine" --mcp
done
# moved somewhere else: Spotlight knows where an app with this identifier lies
APP=$(mdfind "kMDItemCFBundleIdentifier == 'com.lonestargames.sunshine'" 2>/dev/null | head -n 1)
[ -n "$APP" ] && [ -x "$APP/Contents/MacOS/Sunshine" ] && exec "$APP/Contents/MacOS/Sunshine" --mcp
echo "Sunshine Story Reels is not on this Mac. Get it from the Mac App Store, open it, and switch on File > Let an Assistant Draw." >&2
exit 1

# Sunshine for Claude

Claude draws and paints in [Sunshine Story Reels](https://lonestargames.net) on your Mac, mark by
mark, as a person does. It looks at the room, takes up a pencil, a brush or a tin of paint, lays a
mark, turns to the next panel, writes what is said, plays the film. Nothing is generated and no
picture is made from words: every mark is a line Claude lays in your own file, where you can
watch it, undo it and draw on.

Ask for a painting, a storyboard of a scene, or a few drawings that move:

> Paint a lighthouse at night in Sunshine.
> Board the first minute of my short film in six panels.

## What you need

- A Mac with **Sunshine Story Reels** from the Mac App Store, in Applications, where the App
  Store puts it.
- Sunshine open, with **File ▸ Let an Assistant Draw** switched on. It is off until you switch
  it on, and it stays as you left it.

## What is in here

- `.mcp.json`: the go-between. It names one program, the Sunshine app you installed from the Mac
  App Store, where the App Store puts it, and starts it with `--mcp`. Run that way the app opens
  no window; it passes what Claude asks to the Sunshine that is open, and the answer back. There
  is no script and no code in this repository: the go-between is the app itself, written in Swift.
- `skills/paint-in-sunshine`: how to build a picture from broad to fine, and how panels and a
  film work.

The six tools: look at the room, draw on the panel, turn to or change a panel, begin or open a
project, play or export the film, and anything else a hand can do (undo, a key, a switch).

## Privacy Policy

This plugin runs on your Mac only and speaks only to the Sunshine that is open on it. It sends
nothing anywhere, collects nothing and asks for no account. What Claude is shown of your film, a
picture of Sunshine's window, goes to Claude as anything you show it does. Sunshine's own
policy is at https://lonestargames.net/privacy.

## Not in a plain chat

A plugin's local go-between runs in Claude Code and in Cowork. For a chat in Claude's Mac app,
use Sunshine's own **File ▸ Connect to Claude…** instead: it does the same joining in one step.

## Licence

The files in this repository are under the MIT licence. Sunshine Story Reels itself is not part
of this repository and is not open source.

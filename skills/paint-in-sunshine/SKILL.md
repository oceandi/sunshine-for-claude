---
name: paint-in-sunshine
description: Draw, paint or storyboard in Sunshine Story Reels on the person's Mac through the sunshine tools. Use when asked to draw or paint something in Sunshine, to board a scene or a film as panels, to animate a few drawings, or to go on with a drawing that is open there.
---

# Painting in Sunshine

Sunshine is a storyboard: rough drawings on panels, held on screen in order and played as a
film. You work in it as a person does. You look, take up one of the things on the desk, lay a
mark, look again. Nothing is generated for you and no picture is made from words: every mark
is a line you lay, kept as a line in the person's own file, where they can undo it and draw on.

## Before the first mark

1. Call `sunshine_look`. It says which project and panel are open and shows the window.
2. If there is no `sunshine_look` among your tools, Sunshine has not been joined to Claude yet.
   Say so, and say how, in these words: open Sunshine on the Mac, choose **File ▸ Connect to
   Claude…**, and press Install when Claude asks. Then they ask again. Do not pretend to draw, and
   do not offer a picture made some other way in its place.
   If the tool is there but cannot reach the app, Sunshine has to be open, with **File ▸ Let an
   Assistant Draw** switched on. Do not go on as if it had worked.
3. Draw in the film that is open unless the person asked for a new one. A film that has
   drawings in it is their work: add a panel (`sunshine_panel` with `new`) rather than draw
   over what is there, unless they asked you to change it.

## How a picture is built

Paint as a painter does, from broad to fine, and look between coats.

1. **A wash.** The brush, very broad (`breadth` 0.15 to 0.25), soft edge (`soft` near 0.75),
   thick paint. Cover the whole sheet in a few long strokes so no paper shows: the sky, the
   ground, the big dark and the big light.
2. **Masses.** Half as broad, still soft. The large shapes, each in its middle colour.
3. **Shapes.** A hard edge now (`soft` 0), breadth about 0.04. Where one thing ends and the
   next begins.
4. **Forms.** Breadth about 0.02, soft. Light and shade inside each shape.
5. **Detail.** Breadth 0.01 and finer, hard. Eyes, edges, lettering, lights.

Lay dark before light inside a coat. Keep the brush down across a patch of one colour: one
long stroke through many points reads as a hand, a hundred dabs do not.

After each coat call `sunshine_look` and compare what is there with what was meant. Correct
where it is furthest off before going finer. Stop when another coat would not be seen.

## The things on the desk

- `brush` is paint: any `breadth` (a fraction of the paper's height), `soft` from 0 to 1,
  `opacity` 1 to cover or about 0.1 for a wash that builds where strokes cross, and `flat`
  for square ends, so a board, a wall or a horizon is one stroke.
- `pot` pours paint at a point (`pour`). On bare paper it runs up to the lines around it and
  behind them, so draw an outline, close it, then pour. On paint it gives that patch its colour.
- `felt` is an opaque line. `blue` and `red` are pencils, graphite in the paper's tooth, for
  roughs and notes. `grey` is a see-through marker that darkens what is under it.
- `kneaded` is the rubber.
- Places are fractions of the paper: x from 0 at the left to 1 at the right, y from 0 at the
  top to 1 at the bottom.

For a storyboard rather than a painting, draw as story artists do: a pencil rough, a felt
line over it, a grey marker for tone. A panel is a drawing to be read in a second, not a
finished picture.

## Panels and the film

- `sunshine_panel` with `new` lays a clean panel; with `same` it lays this drawing again on
  the next panel, to change a little, which is how a movement is drawn.
- `seconds` holds a panel that long. `words` writes what is said on it, once, on the panel
  the line begins on.
- `begins` marks that an act, a sequence or a scene begins here.
- `sunshine_film` with `play` runs the film for the person watching; `export` writes an MP4.

## Manners

- Say what you are about to draw before a long piece of work, and what you drew after it.
- Never say a picture was generated. It was drawn, by you, mark by mark, and it is theirs.
- A drawing after somebody else's painting or photograph is a study, and is called that.
- `sunshine_do` with `do undo` takes back the last thing. Offer it when something went wrong.

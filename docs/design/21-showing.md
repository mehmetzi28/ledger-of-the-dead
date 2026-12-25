# Ready to show, and private

A draft trailer and a draft store page. Nothing of it is uploaded to a store or a video site: Mehmet decides if and when
(see the rules in [README](README.md)). There are two films: the **trailer**, scripted scenes made in Blender with our own
models, and the older **film of the game itself**, which a store needs beside it.

## The trailer: scripted scenes

Mehmet on the first trailer, cut from play (2026-12-24): "This looks like shit. Use Nolan-like cinematography. Use
Nolan-like music. The footage not have to be ingame. You can just use scripted scenes."

On the first version of it (2026-12-25): "ropes holding the lantern are holding air", the bell swung with its whole wooden
frame, a wave went through the boat, the raised hands looked wrong, no water dripping sounds, cuts too fast for the music,
two minutes for better pacing, and a smaller music credit at the bottom.

`godot/dev/film/` makes it: 19 shots, two minutes, 2.39:1 at 24 frames a second.

```
export FILM=build/film HAND=la-belle-aurore.woff MUSIC=folder/with/the/mp3s   # needs bpy (5.3), Pillow, ffmpeg
python3 godot/dev/film/bodies_tall.py                       # the bodies at a man's proportions
python3 godot/dev/film/extra.py                             # the hanging bell, and you with open or resting hands
python3 godot/dev/film/page.py                              # the book's page of names
python3 godot/dev/film/shots.py $FILM/st 40 4 s02 l08:.3    # a quick still of a shot, at a share of its length
python3 godot/dev/film/shots.py film $FILM/f 67 s01 s02     # all frames of these shots that are not there yet
bash godot/dev/film/cut.sh seg s02:192                      # grade a finished shot (its frames at 24 a second)
bash godot/dev/film/music.sh && bash godot/dev/film/cut.sh  # the sound, then the whole film
```

- **The look**: people are dark shapes against one big cold light in mist, and the lantern is the only warm thing. The camera
  moves slowly and evenly; the world is huge and the person small. A picture stays 7.5 seconds before the drop and 3.75 after it, never less. Few words.
- **Bodies**: `bodies_tall.py` builds them without `squat` (the game's large heads), as they were first drawn.
- **Time**: about 7 seconds a frame on 4 cores without a graphics card, two to three hours in all. Slow shots are rendered at 12 frames a
  second and filled in to 24; fast ones have every frame and motion blur. A run that stops goes on where it was.
- **Cuts follow the music**: hits at 16, 23.5, 31, 38.5, 46 and 53.5 s, silence at 69.9, the drop at 71.9, then a cut on every second bar
  (3.75 s), the end at 101.9 and the piano. The frame counts for `cut.sh seg` are in the list below.
- **The storm** (`l05`): the sea is one function of place and time; the boat lies on the plane that fits the water under it, a little late, as it is
  heavy, and the camera rides the same sea. Water never stands inside the hull.
- **Hands**: `reach` holds an arm straight out, `raise_arm` bends the elbow. Look at every hand close up before a long render.
- **Sound**: no water drips.
- **Music**: "Monomyth: The Encounter" and "Time and Space" by Scott Buckley (CC BY 4.0; films are fine, the credit is small, in
  the black bar under the last card), and the game's CC0 sounds.
- **The story**: it never shows or names Linnet ([15-story](systems/15-story.md)); it asks who you were, before the book.

Frames of each shot: s01 and s02 192, s03 to s07 180, s08 to s10 90, s11 124, l02 91, l04 89, l05 91, l06 89, l07 90, l08 90, l09 180, e01 202.

## The film of the game itself

`godot/dev/film.gd` films one clip from the real game with Godot's movie writer; `godot/dev/trailer.py` films them all and
cuts them (the order, the captions and the music are the tables at its top).

```
GODOT=/path/to/godot J=2 python3 godot/dev/trailer.py film            # every clip, 1920x1080 at 30 (about 20 minutes on 4 cores without a graphics card)
GODOT=/path/to/godot python3 godot/dev/trailer.py film hunted boss5   # only these
python3 godot/dev/trailer.py cut trailer.mp4                          # needs ffmpeg and Pillow
```

- Every clip is filmed by links to the project with its window set to 1920x1080, as the movie writer takes its size from `project.godot`.
- The clips land in `build/film` (not in git; `FILM=` names another folder). After a change to the look, film again and cut.
- Every shot is something a player can see. Set up for the camera: which room, how much light, foes brought near their end, or given more health, so a fight
  has the length of a shot, sometimes the panels hidden or the camera turned. The voices in `talk` are the game's own lines (`night_voices.gd`).
- **The story**: the trailer and the store text show the drowned chapel and what the first keepers leave behind, and ask who you were. They never show
  or name Linnet ([15-story](systems/15-story.md)), so `chapel` ends before the last line of its scene.
- The game's own sounds stay in step with the picture; its music is off while filming.
- **Music**: only Crow Shade's tracks (CC BY 4.0: any use, films too, with credit, which the last card gives) and CC0 sounds. Pablo
  Alegria's and RyanAvx's terms speak of games only, so their tracks are not in the trailer.
- `film.gd`'s `survey0` to `survey6` show every room of a gate, to choose from; `pics_...` save pictures (`--pics=DIR`).

## The store page

The text (English and Turkish), twelve pictures, cover art and the open questions are on a private page; its source is in the
project's shared folder under `store/` (`page/`, and `trailer-1080p.mp4` in full quality). What stores ask for (Steam, checked 2026-12-24): at least five pictures of play at
1920x1080, a trailer that is mostly play, covers of 920x430, 462x174, 1232x706 and 748x896, and a statement of what was made
with AI tools.

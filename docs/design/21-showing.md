# Ready to show, and private

Round 9's showing part (2026-12-24): a draft trailer and a draft store page, both made only from the game. Nothing of it
is uploaded to a store or a video site: Mehmet decides if and when (see the rules in [README](README.md)).

## The trailer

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

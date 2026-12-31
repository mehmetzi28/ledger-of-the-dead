# Story

Six acts told by the Ledger (`STORY`, 60 passages; act VI is Vane Abbey's): first clears of each gate (by night, past the Warren) and Tower milestones, plus milestone
passages (first raise, first fall, oaths, the town, curses, evolutions, raids, sieges, the Rift, the rival...). **Torn
pages** (`LORE_PAGES`, 23): the Ledger's history from Oswin Vane to the blank page, found in order from bosses, wardens,
elites, coffers and secret masters, each waiting for its level (page i at level 2 + 2i, `PAGE_STEP`; 2 + 3i before R102 put the twentieth page, the abbey's deep key, at level 59); the last three lie only in Vane Abbey. Bosses speak on entry, phase and
death. The story builds to a choice ("write your own name and close the book, or keep writing"), made on the last page after
the Hunger (2.7).

## Your own story (Dec 24)

You were the ferryman. Your little sister **Linnet** held the lantern in the bow, always a little too low. On a flood night somebody with a
red book paid three coins for one crossing. The boat went over. You had two hands: one held the passenger, who is the **rival**; the other
lost her. Three days later you found the Ledger, wrote LINNET on its first page, and it asked what you would give for her. It took what you
had: your memory of her. She stood up behind you, and you asked her who she was. She has walked behind you ever since, and the book tells
you, night after night, that there is nobody there.

**The book is the narrator, and it lies** until the king's gate. What it denies is always true: "nobody else in the chapel", "you worked
alone", "there was nobody in the other hand". New lines must keep to that, and to the voice: short, plain, never explaining a joke or a grief.

| Told by | What it is | Where |
|---|---|---|
| The opening | the drowned chapel, on the first day; another version after New Game+ | `open`, `open2` |
| A memory for each gate | on coming home from the night that wins a gate (the Warren's already after its first run): how the keeper went (known or broken), a thing found there, and a piece of the river | `m0` to `m6` |
| The red book | why the rival stole names, once you know what you gave and they have been beaten or spared | `red` |
| The nights | a small wet figure points the way to a secret you have not learned; the book denies her, your dead greet her, later she speaks | `scripts/night_small.gd` |
| The eight endings | she is in all of them ([20-last-pages](20-last-pages.md)) | `scripts/ending.gd` |
| The passages | the Story page's text for the opening, gates, Tower, town, rival and endings says the same in prose, for who wants to read | `STORY` |

Rules: `game/game_tale.gd`. `S.tale` is `{seen, q, how}`: scenes seen, scenes that wait, and how each keeper was settled the first time. A scene waits
until you stand in the town, plays once, one line at a time (Space goes on, N skips), and can be seen again from its passage on the Story
page. A save from before has seen what it lived through, and gets one notice that says so. Scenes: words and order in `scripts/tale.gd`
(`TALES`), places in `scripts/tale_place.gd` (`act`), people in `scripts/tale_body.gd`; the models are `dev/blender/tale.py`.

```
python3 godot/dev/tests_par.py "Tale:"                                  # tests/tale.gd: when, old saves, Turkish
godot --headless --path godot -- --smoke --tale [--lang=tr]             # every scene, through the buttons on the screen; fails if somebody stands off the floor
xvfb-run -a godot --path godot --rendering-driver opengl3 -- --shot=a.png --at=tale --scene=m3 --beat=2 --how=broke   # red: --how=rend or rspare
xvfb-run -a godot --path godot --rendering-driver opengl3 -- --shot=a.png --at=night --own=day26 --gate=0 --steps=J2,E6   # Linnet, as one who knows six memories sees her
```

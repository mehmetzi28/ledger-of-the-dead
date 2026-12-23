# One night in the Crypt (the trial)

A trial of a bigger idea: a gate as one long night you walk, instead of a run of rooms you click through. It stands on
the title screen under Start a new game ("One night in the Crypt"), beside the game and not in it: a ready-made
necromancer (level 9), four named dead, and nothing saved but how many nights were begun (`nights` in
`user://settings.json`, so the second night differs from the first). Mehmet plays it, then answers four questions: Were
you afraid of the keys? Did you regret burning or losing someone? Was your second night different? Did you want to know
who the Warden was? Three yeses and the rest of the plan follows (see [05-roadmap](../05-roadmap.md)); fewer, and it is
reworked once, then dropped.

## The night

- **The lantern** (0 to 100) is the one resource. A step costs 5 + 2.2 for each of your dead, half of it through rooms
  you know; a turn of a fight costs 1. Above 60 it is bright, above 25 dim, else dark: the dimmer, the faster the Warden
  comes (noise x1, 1.5, 2.4), and in the dark one more ghoul joins a fight. More light comes from burning one of your
  own (28), a body (18) or the chapel's candles (25).
- **The Warden** walks the halls from the last door towards you. His keys are heard from his side, louder and clearer
  the nearer he is; an arc at the edge of the screen shows the same. Within one room (or anywhere, while Wick is with
  you) he is on the map. When he finds you: hide (half the time), run (15 light, someone may be too slow) or push the
  nearest forward. Whoever he takes waits in the cells and can be let out. With nobody left, he locks you in.
- **Your dead**: Bram, Oda, Father Lorn and Wick. Each can do one thing nobody else can, has a wish and a friend. Give
  one up and the friend will not help you any more. Who falls in a fight gets up once, cracked; the second fall is the
  last. Bodies are raised (up to eight), burnt, or left, and those left stand again when you come back.
- **Rooms** are a line or two and two or three choices; three of the eight can be fights (guard post, supper, vault),
  the rest are light, loot and what you learn. From the second night on rooms 2 to 6 change places and one passage has
  fallen in; every room can always be reached.
- **The secret**: his face (the supper), his name (the third hall), his order (the cells). Two of the three and he
  almost believes you (a fight he can lose); all three and he is relieved. Beating him with none is meant to fail.
- **Endings**: relieved, broken, home by the stair (loot is safe only there and past the last door), fallen, locked in.

Left for the rounds after it: binding, the other gates and their hunters, the rival, the town, new bodies.

## Where it lives

| File | What |
|---|---|
| `scripts/night_rules.gd` | The walk's rules and all its words. Draws and fights nothing: `fight` holds the fight to be fought, `fixes` what the game's side must do to someone |
| `game/game_night.gd` (`L_GameNight`) | The game's side: the ready-made party and the real fights, by the command `{cmd: "night", do: begin, join, fight, flee, rest, mend, gone, end}`. While it is on, `roomWon`, `defeat` and `flee` end in `over()`: no gold, XP, history or saves. `end()` gives the play log back as it was |
| `scripts/night_crypt.gd` | The place in 3D: rooms and passages from our own wall and floor pieces, one lantern, everybody who walks |
| `scripts/night_hud.gd` | The signs over it: ways out, lantern, map, party cards, story and choices, the end |
| `scripts/night.gd` | Leads the night: presses, sounds, and the hand-over to `main.gd` for fights |

Keys: 1 to 9 for the choice or the way out with that number, arrows or WASD to walk that way, C covers the lantern, E
climbs out at the stair, Space or a click hurries a walk, the wheel comes closer, N another night, Esc options.

## Testing it

```
python3 godot/dev/tests_par.py "One night"                                   # its rules (tests/one_night.gd)
godot --headless --path godot -- --smoke --night=6 [--seed=S] [--lang=tr]    # whole nights through the buttons on the screen
godot --headless --path godot -s res://dev/night_bot.gd -- '{"n":20,"nights":1}'   # how nights end and what fights cost
xvfb-run -a godot --path godot --rendering-driver opengl3 -- --shot=a.png --at=night --steps=W1,C1,W2 [--lang=tr]
```

The bot, 20 to 25 nights a plan (2026-12-23): doing what your dead ask for relieves him in 90% of nights; learning two
things wins 40%; fighting everything never works; robbing the Crypt and leaving works 70% of the time. A won guard post
takes 3.7 turns, the supper 5.8, the vault 7.4, the shaken Warden 8.9.

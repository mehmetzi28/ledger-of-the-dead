# The last pages

Which ending you get depends on whom you gave to the lantern. The book still asks once a cycle
([07-gates](07-gates.md), The last page); this is about what your answer turns into. Rules: `game/game_last_page.gd`.
The scene: `scripts/ending.gd` (words, order, buttons) and `scripts/ending_place.gd` (the hall in 3D).

## The count

A night's walk remembers whom it burned. Only those who had a name when they came down, or were let out of a cell, count (`night_rules.gd named`):
a body raised and burned in the same night was never written in the book. When the night is over, `finish` hands them to `night_over`, which adds them to
`S.burnt`: `{n, who: [{n, k, di, day}], asked}`, the last 12 by name. The night's own page says how many it is by now.
`asked` is written when the Hunger is relieved at night, in Vane Abbey. All of it is optional: a save without it counts
as nobody burned. Before R119 the burnt came home by mistake though they were counted; one of those who burns again counts once. New Game+ starts a new count; `S.endHist[].s` and the client's setting `ends` remember which pages you have had.

## The eight

| Burned | Close the book | Keep writing | One more |
|---|---|---|---|
| nobody | `home` | `line` | `laid`: put the book down, if the Hunger gave them back |
| 1 to 6 | `places` | `chair` | |
| 7 or more (a seat each) | `house` | `seat` | `ashes`: burn the book |

The two extra ones have a page of their own in the story; the others keep the page of their answer. Titles, the
inscription and what the next cycle is like depend on Close or Keep, as before (`laid` and `ashes` close the book).

Measured in round 8 (bots, 100 days): one who burns nobody ends with 0, one who burns when the light runs out has 6 to 18 named ones
by the last keeper. So 1 to 6 is a careful game, 0 a decision, and seven stays the line.

## The scene

The abbey's hall of seven seats, open to the river. Your strongest eight stand on the left; those you burned stand on the
right, glowing, by name. You press an answer twice, then watch three short beats: they carry the ending, one line each.
Then the inscription, if you earned one, and a card with eight seals: the endings you have had, and a hint at one you have not.
Linnet ([15-story](15-story.md)) stands by you with the lantern in all eight; what becomes of her is the last line of each.
Keys: 1 to 9 for the choice with that number, Space goes on, N for not yet.

## Testing it

```
python3 godot/dev/tests_par.py "Last page"                              # the count and who gets which (tests/last_page.gd)
godot --headless --path godot -- --smoke --ending [--lang=tr]           # all eight, through the buttons on the screen
xvfb-run -a godot --path godot --rendering-driver opengl3 -- --shot=a.png --at=ending --page=laid --beat=2   # or --page=ask:9; --beat=4: the seals
```

Records (the Ledger) has a wall of all eight, "Endings": the ones you have had in any game as pictures (`art/ends/`), the rest
blank. After the first, pointing at a blank one shows its hint.

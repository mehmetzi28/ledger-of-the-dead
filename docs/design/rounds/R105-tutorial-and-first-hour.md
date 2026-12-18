# R105. Tutorial and the first hour

**Asked by** Mehmet (2026-12-18): "make the first hour teach the game clearly, with guided first steps and hints".
Onboarding only: no new gameplay, no rule or number changed.

## 1. What was wrong

- **The tips had gone missing.** R18 wrote 49 first-time tips (`TIPS`, `TIP_META`, paced to one new system a day),
  but they lived in the web page's header (`L_UiLedger.tipHTML()` inside `paintApp`). The Godot client draws the town
  from `L_UiScreens.townHTML()` and the fight from state, so since the port (December) not one tip reached the screen.
  The rules still chose them; nobody saw them.
- **Nothing said where to press.** A new game opened on the gates page with a one-line notice and a small "How to play
  · first steps 0/9" link. The first fight had no words at all.
- **The first fight teaches the wrong habit.** Measured on 20 seeds of a fresh game (a scratch runner over the rules): a
  player who spends their points on Constitution and only presses Strike falls in the Rat Warren's second room 17 times
  in 20; one who raises but still only Strikes falls by the third room. At level 1 Soul Siphon hits harder than Strike
  (about 18 against 13) and heals; nothing in the game said so.

## 2. What the round adds

All of it is in `godot/game/game_guide.gd` (`L_GameGuide`, rules side) and `godot/scripts/guide.gd` (the client).

### The one card (`L_GameGuide.card()`, `state.guide.card`)

One card at a time, over the field between the rail and the sheet (or the fight's log), under the top bar:

1. **The welcome** on a fresh game (no run yet, day 1, not New Game+): *The Ledger is open*, four lines with drawn
   signs (fight in the gates, raise what you kill, grow between runs, days and watches) and two choices: **Guide me
   through the first night** or **I know the way** (tips off). It says the guide can be turned off or started again on
   the Options panel.
2. **A tip**: the game's own current tip (`currentTip()`, R18's pacing kept), or one of the guide's moment tips below.
   In a fight the guide's urgent words come first. Buttons: Got it, Read more in the Codex (in town), Stop showing tips.
3. **The next first step** (in town, when no tip waits): the first unfinished of `FIRST_STEPS` (spend points, raise a
   minion, clear the Rat Warren, learn a skill, stock up at the Market, finish a daily quest, open the town) with its
   number on a wax seal and "First steps · n/9". **Later** puts that step away (`S.tips["s:<i>"]`).

### Pointers

Every tip and step names the buttons it means, by their press (`POINT`, `STEP_POINT`: `"alloc:constitution"`,
`"act:siphon"`, `"raise:*"`, `"tab:skills"`, then `"tab:h-hero"` when the sub-tab is not on screen...). The client
tags every pressable control with its press (`main.tag_ak`, meta `"ak"`), finds the first visible match every quarter
second, scrolls it into view once, and draws a breathing gold ring around it with a small arrow (`guide.gd`).
23 of the game's 49 tips and 8 of the guide's 9 point somewhere; the rest (moments like a second phase) are words only.

### The guide's moment tips (`GTIPS`)

| id | Where | When | Says |
|---|---|---|---|
| `g_lowhp` | fight | HP under 40% | Q for a Healing Draught, Soul Siphon heals as it hits, Bone Ward soaks, Flee goes home alive without the room's spoils |
| `g_mana` | fight | mana under 6 | Strike gives mana back, a Mana Tonic (W) fills it, mana refills at rest or home |
| `g_siphon` | fight | turn 2+, Siphon hits at least as hard as Strike, mana for it | Siphon's and Strike's numbers; Siphon is the stronger blow early |
| `g_signs` | fight | after the fight tip | the signs over foes (sword, cross, shield, flame), click to target, Tab, hover for a card |
| `g_bossdoor` | raise screen | the next room is the boss, HP under 60% | take the ossuary or Leave with spoils; what you carry is kept |
| `g_lvlup` | town | level 2+ with points | spend them with +; Constitution and Will |
| `g_gear` | town | a carried piece fits an empty slot | The Hero, Gear, Equip |
| `g_army` | town | an army, the Army page never opened | the Army page: cards, traits, front and back rows |
| `g_watch` | town | a watch spent | watches, the day's end, Rest until dawn, the daily quest |

### "New" seals

A system that opens (`L_GamePacing` `S.unlk`) puts a small gold seal on its page's tab and its home's tab
(`UNLOCK_TAB`: the town, the Pantheon, the Tower, the War table, the Pit, the Library...) until that page is opened
(the `tab` action is wrapped to note it, `S.tips["v:<tab>"]`). Only systems that open after the guide first looked
count (`S.tips.nv`, the day it first looked; 1 on a fresh game), so an old save is not covered in seals.

### Options

**Tips and the guide**: Off / On (the save's `S.tips.off`, as the old `tipsoff`/`tipson` presses). **Start the guide
again**: every tip and step once more, from the welcome (`gagain`; the seals' start day is kept).

## 3. Saves

Nothing new outside `S.tips`, which already saved and loaded as a free-form map: `intro`, `again`, `nv`, `s:<i>`,
`v:<tab>` sit beside the tip ids and `pace`. `normalizeSave` only checks `pace`, so old saves and codes load unchanged.

## 4. Turkish

Every new line has a `TR_DICT` entry at the top of `godot/data/tr.json`, in the dictionary's own form (numbers as `#`, no
final period). The guide's sentences avoid ": " because `trText` splits on it before trying the whole sentence. Skill
and item names follow the game's (Ruh Emme, Kemik Kalkanı, Şifa İksiri, Mana Tonik).

## 5. Tests and checks

- `godot/tests/guidance.gd` "Guide (R105)": the welcome on a fresh game, the stat tip pointing at Constitution, every
  pointer naming a press the game has and a tip that exists, the first step after the points, Later, every moment tip
  checked in town and in a fight, the fight's order (the fight tip, then Siphon, badly hurt first), every guide line in
  Turkish, I know the way, Start the guide again, the seals (on, off when opened, none for an old save).
- CI smoke `--smoke --save=new --do=gintro:on;enter:0` (new: `--save=new` starts a fresh game): the welcome shows, and
  the first fight's card rings the Soul Siphon tile. A click hunt from a fresh game in Turkish (`--hunt=120 --seed=5
  --lang=tr --save=new`).
- Shots in `/mnt/project-files/shots/r105-*.png` (welcome, first steps, first fight, raise, Turkish).

## 6. Left for later

- The fight log still has a few untranslated Turkish lines on day 1 ("hits you for #", "mana stolen"); they predate
  this round.
- A human first hour (N3) is still the real test of whether the card says enough and not too much.

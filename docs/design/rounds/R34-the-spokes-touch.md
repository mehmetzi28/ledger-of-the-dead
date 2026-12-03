# R34. The spokes touch: the Pit, the crypt, apprentices and nemeses in one valley

**Phase** 6 (connect and polish; no new systems). **Closes** G40 (the world half). **Size** XL, two PRs.
**Pillars served**: 5 (a living valley), 1 (the army is the character everywhere), 2.
**Depends on**: R32 (the dawn page shows the new events in one line each). R33's token and RP sources are counted here
once, not twice.

## 1. The problem, measured

The connection count (R32's appendix, main at #67) shows which modules other modules read:

| Module | Read by | It reads | What it is missing |
|---|---|---|---|
| `game-pit.js` | 1 (player: the dawn call) | 7 | one call to `stand()` for `PIT_VIL` (the first fair win over three village champions, +5 standing). Nothing else reads the Pit |
| `game-crypt.js` | 1 (player: `cryptNight`) | 7 | bands read the siege tier and the rival's chapter, but nothing reads the crypt's results |
| `game-appr.js` | 2 (player, runs) | 9 | five tasks: `farm`, `study`, `tend`, `hold` (the walls), `climb`. None touches the Pit, crypt, map, villages or nemeses |
| `game-nemesis.js` | 2 (player, runs) | 7 | a nemesis waits at its gate behind a sigil door (`nemDoor`). It never moves, and nothing outside the gate knows it exists |

All four read the army and the town, and none reads another of the four. The valley's people (villagers, nemeses,
apprentices, Pit champions, crypt intruders) never meet. The one exception is the Pit's village champions, which this
round extends.

## 2. Design rules for every link

1. **Reuse a state the game already keeps.** No new currency, building or screen.
2. **One cross-system event of a kind per week at most** (`SPOKE_WEEK`). Each event is one line on the dawn page.
3. **Every link has a way back.** If a link can hurt (a robber band, a nemesis on the road), the same pair of systems
   gives the player an answer.
4. **Every link is on the bot's off switch**: `"off":["spokes"]` restores today's numbers.

## 3. Links: PR A (nemeses, crypt, villages, map)

### 3.1 Nemeses walk the map

| Field | Rule |
|---|---|
| Position | `n.node`: born at its gate's node (`'g'+n.g`). At each weekly growth (`nemDawn`, the first dawn of a week), it moves one road step toward town (`T`) along `mapPath`. It stops at the last node before town |
| Meeting | entering or leaving a node where a nemesis stands, or walking through one on the way, triggers the nemesis fight in place of a road encounter (a run with `r.nem = id`, using the gate's room rules). Only one meeting a day |
| Seen | the Valley map shows each nemesis as a red mark with its name and level; the dawn page reports its step |
| At the town's edge | a nemesis next to town joins the next siege's last wave as an elite (`siege2` wave build) and goes back to its gate after it, win or lose |
| Avenged | as today, wherever it falls. The headstones say where ("on the road to Lych Hill") |

The gate's sigil door stays. If the nemesis is out walking, the door leads to its lair: its victims' gear (a bag of one
item from `n.v`) and no fight.

### 3.2 Nemeses and villages

| Link | Rule | Cap |
|---|---|---|
| A nemesis next to a village (`n.node` adjacent to `vm`/`vg`/`va`) | the village loses 1 standing a day ("you let it prey on us") | at most -7 a week per nemesis |
| A nemesis slain next to a village, or one that preyed on it | +10 standing to that village, and the next favor there pays double | once per nemesis |

### 3.3 Nemeses lead the crypt's raids

An **arch-nemesis** (3+ victims) leads **one crypt raid a month** (28 days, `n.cr` = the day). It joins the band as its
leader with the band's power plus its own level (`nemUp`). Its second wind works in the crypt as it does in a gate.

- Repelled: the nemesis is slain and avenged as usual, and its body may rise (the crypt's 60% rule, `CR_RISE`).
- Robbed: it takes the treasure share as any band does, and its level grows by 1.

The crypt page's warning says who leads the next raid when the Bell Tower is at 2 or more.

### 3.4 The crypt and the villages

A village at **-30 standing or worse** (the *Fear* band and below) may send its own people to rob you. This is an extra
band, `village`, built from `VILLAGES[v].people`:

| Village | Band | Bodies when repelled |
|---|---|---|
| Miller's Ford | farmhands with flails (vanguard, striker, striker) | *Farmhand* condition (+15 raise, `CORPSE_CONDS`) |
| Greyhollow | miners with picks and a foreman (vanguard x2, striker) | *Hardened* |
| Saint Aldric's | pilgrims and a knight (mender, vanguard, vanguard) | *Pious* |

Rules: the band is posted only when the village's standing is -30 or worse and it is not `gone`, at most one village
band a fortnight. Repelled: bodies with the village's condition, and standing -5 ("you killed our sons"). Robbing you:
they take the share and the village gains +5 standing ("we took back what was ours"). The way back: R34's apprentice
rule (3.8) and the favors.

### 3.5 Repelled raids leave a battlefield

A repelled crypt raid adds a **battlefield** site (R19's `bf` kind) on the road the band came by. Its bodies are the
intruders not raised. It lasts the usual battlefield days. Bands come from the node nearest their source: robbers and
hunters from the crossroads (`cr`), templars from the shrine road (`sh0`), village bands from that village's node, and
delvers from the mine (`mn`). The site is the one already used after sieges, so walking it, burying it (Saint Aldric's
favor) and its bodies all work as they do now.

### 3.6 The crypt and the Inquisition

| Event | Effect | Hook |
|---|---|---|
| A templar delver escapes (a band member alive at the end, robbing or not) | the next siege gains 1 foe in its first wave | `S.siege.cr = +1`, read once by the wave build |
| Every templar of the band falls | the next siege loses 1 foe from its first wave | `S.siege.cr = -1` |

At most one each way between sieges.

### 3.7 The crypt and research

A delver party repelled pays +5 RP (their notes) through `rsGain(5,'delver')`. R33 lists this source and this round
builds it.

### 3.8 Apprentices: new tasks

`APPR_TASKS` gains two tasks, and the cut third returns:

| Task | Key | Rule | Odds (`apprOdds`) |
|---|---|---|---|
| **Hold the crypt** | `crypt` | the apprentice's army is posted in one empty room for tonight's raid (posts as Reserve minions do, with the apprentice's level as a +5% per 10 levels bonus). Their minions never shatter (home ground) | the crypt's own sim decides |
| **Train in the Pit** | `pit` | if the hero has not fought today's bout, the apprentice's best minion fights it, alone or with the apprentice's next two. Pay: the bout's tokens at 50%, Pit XP to their minions, loyalty +2 on a win | `pitOdds` with their units |
| **Lead an expedition** (R24's cut) | `exp` | only ordained apprentices. Their army goes out as a squad with the apprentice as its Commander (+10% odds per 10 levels over the target, `warOdds` with a non-minion commander). Haul goes to you, and loss chances apply to their army | `warOdds` |

R24's note that an apprentice leading a squad "would need the expedition rules to take a non-minion Commander" is
answered here. `expCommander(x)` returns either a minion or `{appr:i}`, and `warOdds` reads the apprentice's level in
place of a minion's.

### 3.9 Apprentices and villages

An apprentice from a village origin (`APPR_FROM` 0, 1 and 4: a child of Saint Aldric's, a Greyhollow outcast, a
runaway from Miller's Ford) keeps that village's
standing from falling below -30 while their loyalty is 50 or more. The village's card says so: "Your apprentice Ilse
speaks for you here."

## 4. Links: PR B (the Pit, apprentices, nemeses)

### 4.1 The Pit and the villages (extends `PIT_VIL`)

Today the Pit has three village champions (`PIT_VIL = {1:'mill', 2:'grey', 7:'aldric'}`), and a first fair win pays +5
standing. Added:

| Standing | Effect |
|---|---|
| +30 (Friendly) or better | the village's champion fights **for** you in the tournament as a fourth team member (the bout becomes 4v3; `tourOpp` sizes the hero's side +1) |
| -30 (Fear) or worse | it fights **against** you with +20% HP and attack, and beating it costs 3 standing (you shamed them) |

### 4.2 The Pit and nemeses

| Link | Rule |
|---|---|
| **Selling a nemesis to the Pit** | a nemesis slain while the hero holds a Soul can be **taken alive** in place of being avenged (a choice on the victory screen). It becomes a Gold-rank champion (`S.pit.nem = [{name, kind, trait, lvl}]`, at most 2) with its victim's trait. Each win over it pays its trophies again (`NEM_TRO` 4) and 2 tokens. At its third loss it dies in the sand and is avenged then |
| **Challenged** | a Pit loss to a champion that carries a living nemesis's stolen trait marks that nemesis *challenged* (`n.ch = 1`): its next fight starts with the hero's first action free |

### 4.3 Pit fighters rest in the crypt

A Reserve minion that won a Pit bout today and is posted in the crypt fights at +10% tonight. This uses `S.pit.day` and
the bout's fighter list.

### 4.4 The Pit and dread

A **tournament win** in front of the town: dread -5 at Calm or Uneasy (spectacle calms them), +5 at Afraid or Terror (it
shows them your strength). Once per tournament.

### 4.5 Apprentices birth nemeses

An apprentice task that loses a minion of Greater stage or older can birth a nemesis, the way the hero's fights do
(`nemDown` rules: `NEM_CH` at the gate, rolled on `dayHash`). Such a nemesis **hunts the apprentice**: tasks at its gate
are 10% less likely to hold until it falls. The apprentice gains loyalty +10 if the hero avenges it.

## 5. Pacing

`SPOKE_WEEK` = 1 for each event kind: nemesis walk-meeting, arch-led raid, village band, battlefield from the crypt,
templar report, Pit nemesis bout, apprentice-born nemesis. The dawn page groups them under one heading, *The valley*.
A test runs 100 days of a busy bot save and checks that no week has more than one of each kind.

## 6. Code plan

| File | Change |
|---|---|
| `game-nemesis.js` | `n.node`, `nemWalk()` in `nemDawn`, `nemMeet(node)` called from `mapGo`, `nemTake(n)` (to the Pit), `nemCrypt()` (choose the arch-nemesis for the month's raid), `nemVil()` (the daily standing loss) |
| `game-crypt.js` | the `village` band in `CR_BAND` (built at runtime from the village); `crBandsOpen` reads standing and `n.cr`; the battlefield (`mapSite('bf', node, bodies)`); `S.siege.cr`; `rsGain` on delvers |
| `game-appr.js` | `APPR_TASKS.crypt`, `.pit`, `.exp`; `apprTaskWhy` for each; `apprDo` cases; village protection in `stand()` |
| `game-exp.js` | `expCommander` with an apprentice commander; `warOdds` reads it |
| `game-pit.js` | `PIT_VIL` standing effects in `tourOpp`/`pitChamp`; `S.pit.nem` champions; the challenged mark; tournament dread |
| `game-villages.js` | `stand()` checks the apprentice floor; the standing loss from nemeses |
| `game-siege2.js` | the last-wave nemesis elite; `S.siege.cr` read once |
| `ui-map.js` | nemesis marks and names; the crypt battlefield sites |

The connection count after this round should read: pit ≥ 4 (player, villages, nemesis, appr, crypt), crypt ≥ 5 (player,
nemesis, villages, map, siege2, research), appr ≥ 5, nemesis ≥ 5 (player, runs, map, crypt, pit, villages).

## 7. Save

```
S.nem[i].node   'g3' ...       (default: its gate's node)
S.nem[i].cr     day             (the last crypt raid it led)
S.nem[i].ch     1 | absent      (challenged)
S.pit.nem       [{name, kind, trait, lvl, w}]  (at most 2; w = losses)
S.appr[i].task  {k:'crypt'|'pit'|'exp', ...}
S.siege.cr      -1 | 1 | absent
S.spk           {kind: week}    (the weekly caps)
```

`nemFix`, `pitFix`, `apprFix` and `siegeFix` default and check each field. A save with a nemesis on a node that no longer
exists puts it back at its gate.

## 8. UI, Turkish, Codex

- About 80 strings: the new task names and lines, the village bands, nemesis map tooltips, the Pit's nemesis
  champions, the choice "Take it alive", the dawn page's *The valley* heading.
- Codex: a new section *The valley's people* that lists every link in this round as one table (who, what, when). Each
  system's own page (Pit, crypt, apprentices, nemeses, villages) gets a short "touches" list that links there.
- The Valley map's legend gains *nemesis*.

## 9. Tests (`tests/groups/98-spokes.js`)

1. A nemesis moves one step a week toward town, never into town, and is met on the road once a day at most.
2. At the town's edge it joins the next siege's last wave, then goes back to its gate.
3. Its standing loss stops at -7 a week. A slain one pays +10 to the right village.
4. An arch-nemesis leads at most one raid in 28 days. Repelled, it is avenged.
5. A village band only at -30 or worse, at most one a fortnight. Its bodies carry the village's condition, and standing
   moves both ways as specified.
6. A repelled raid leaves a battlefield on the right road.
7. Templar report: +1 or -1 foe on the next siege only.
8. Each apprentice task: valid only in its condition (`apprTaskWhy`), resolves at dawn, pays as specified. An
   apprentice-led expedition uses their level.
9. The apprentice floor holds village standing at -30 while loyalty is 50+.
10. Pit: a village champion joins or opposes you by standing. A nemesis taken alive becomes a champion, pays per win, and
    dies at its third loss. The challenged mark gives the first action.
11. `SPOKE_WEEK` holds over 100 days.
12. Save round trip and fuzz: random task changes, random walks, random Pit picks.

## 10. Bot and balance

The full bot learns:

- *Hold the crypt* on nights a raid is due (`S.crypt.next - S.day <= 1`), *Train in the Pit* when it won't fight the
  bout itself, and *Lead an expedition* when an ordained apprentice's odds are 75% or better.
- To walk to a nemesis on the road when its odds of beating it (the gate's measured clear rate at the nemesis's level)
  are 80% or better.
- To take a nemesis alive when it holds a Soul and the Pit is open.

Measure (both seeds, 40 bots, full):

| Number | Target |
|---|---|
| Gates, Tower | within noise of R31 |
| Sieges held | 80-87% (the last-wave nemesis and the templar reports move it a little both ways) |
| Crypt repelled | 80-85% (village bands and arch-nemeses add difficulty, the apprentice posts help) |
| Nemeses slain on roads / in gates / in the crypt / in the Pit | each above zero; roads 20-40% of all |
| Village bands per bot | under 2 for the default bot, which keeps standing up |
| Connection count | the four modules at 3+ readers |

## 11. Acceptance

- [ ] The connection count shows pit, crypt, appr and nemesis at 3+ readers.
- [ ] The day-101 bot save's dawn page shows at least one *The valley* line a week.
- [ ] `"off":["spokes"]` gives R31's numbers back exactly.

## 12. Risks

- **Event pile-up**: the weekly caps and the single dawn page.
- **A low-standing village snowballs.** Village bands lower standing 5 a raid, a band that robs you raises it, the
  apprentice floor stops the fall at -30, and favors stay open at every band but Hatred.
- **A walking nemesis feels like a chore.** It never enters town, the map shows it, and meeting it on the road is
  optional (another path is usually one step longer).

## 13. PR split

- **PR A**: section 3 (nemeses on the map, nemeses and villages, arch-nemesis raids, village bands, crypt battlefields,
  the templar report, delver RP, the three apprentice tasks and the village floor).
- **PR B**: section 4 (the Pit with villages, nemeses, the crypt and dread; apprentice-born nemeses) and the pacing test.

## As built: PR A (#72)

Shipped in `src/game-spokes.js`, with one-line hooks in the nemesis, map, roads, crypt, siege, village and apprentice
files. Where it differs from the spec above:

- **The walk.** Each week a nemesis moves to the neighbour (never the town) with the shortest road to town, if that is
  strictly shorter than where it stands. A nemesis of the Rat Warren or the Drowned Chapel (one step from town) and one of
  the Throne of Ash (no shorter neighbour) stays behind its door. "At the town's edge" means out walking and on a road
  to town (the Crossroads, the first two gates). The siege takes the strongest one there, at the siege gate's strength
  and the tier's multiplier.
- **Meeting it is optional.** It waits on the map until dawn like any road encounter (fight or leave), and the weekly
  cap (`S.spk.meet`) is stricter than the spec's once a day.
- **The lair** gives one piece from the gate's table (the victims are names, not gear), once a walk (`n.lr`).
- **An apprentice who speaks for a village also stops its band.** The floor (-30) and the band line (-30 or worse)
  would otherwise meet at the same number.
- **Delver RP (3.7)** was already built by R33 (`psRepelled`: 5 RP), so it is counted once and not added here.
- **The arch-nemesis in the crypt** fights at your top gate and your level plus its own levels, with a vanguard's +20% HP.
  Its trophies (4) go to the trophy box; its body takes the 60% roll ahead of the band's best and keeps the stolen trait.
- **Village bands** leave no gate trophies. Their battlefield bodies carry the village's condition, and the one that
  rises in the crypt takes the condition's trait.
- **Apprentice tasks.** *Hold the crypt* posts their best three (`CR_POST`) in the first empty room, else the room with
  the fewest posts. *Train in the Pit* fights the next ladder champion at dawn when you did not fight the day before;
  the win pays tokens and XP but does not move your step. *Lead an expedition* is one night, resolved at dawn with
  `expSpoils`; the level bonus is capped at +30% and lives in `spkExpOdds`. `expCommander` answers `{appr:i}` for such a
  squad; `warOdds` itself is unchanged.
- **The bot** pays its weekly tribute to a village within 10 of the band line, however far it is, so the default bot
  keeps its villages out of the band (the spec's "under 2 bands a bot").

## As built: PR B (#73)

- **Taking a nemesis alive** is a standing setting on the Pit page (*Take nemeses alive*), not a choice on the victory
  screen: the victory screen comes after the kill has already paid out. It spends one of the run's Souls, never in a
  siege. The nemesis fights at a Gold step's level plus its own levels, with the champion's last two fighters beside it,
  every seventh day (day 3 of the week) unless a tournament or a rematch comes first. Your losses cost nothing; its third
  loss kills it, and its victims' headstones say "in the Bone Pit".
- **The village champion in the tournament** fights at the opponent's level and rank, not its own (it is a step-1 to
  step-8 fighter otherwise). One village sends one champion; a hostile champion is never your ally.
- **Challenged**: the nemesis starts its next fight frozen (`e.stun`, the game's own "loses its next action"), which is
  how the hero's free first action reads in this combat. The mark is spent when you enter its room or meet it on the road.
- **Pit fighters in the crypt** are recorded by the Pit itself (`S.pit.fd`), not by `S.pit.day` and the last bout's log.
- **Tournament dread** is ±5 by band, once, when the tournament is won.
- **Apprentice-born nemeses** roll on `dayHash` like the hero's (35%, +10% a stage past Greater) and count against the
  usual three; the hunt is a 0.9 multiplier on the apprentice's odds at that gate (farm, climb, walls, expedition).
- **The pacing test** runs 100 days of every event called three times a day and checks that no kind repeats in a week.

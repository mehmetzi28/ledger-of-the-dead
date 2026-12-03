# R32. One dawn, one board: the day planner and the contract board

**Phase** 6 (connect and polish; no new systems). **Closes** G42. **Size** L, two PRs.
**Pillars served**: 4 (choices with a cost, made in one place), 3 (read the day like a fight).

## 1. The problem

Five systems ask the player to "do X, get Y", each on its own screen and rhythm:

| Board | Where | Rhythm | Pays |
|---|---|---|---|
| Daily orders (`ORDERS`, R5) | dawn card | pick 1 of 3 a day | stat point, dust, raise chance, Yard, dread, Tower trophy, bounty gold, plunder |
| Bounties (`BOUNTIES`) | Town board | one new each dawn, up to 3, never expire | gold, salt, dust, gear |
| Commissions (R4) | board | 3 a week | gold x1.5, dust, dread -3 |
| Village favors (R20) | each village card | 1 per village a week | standing, goods |
| Apprentice tasks (R24) | Library | assign each dawn | farm shares, study, garden, walls |

Two orders exist only to point at another board (*Tribute*: fill a commission; *Old debt*: claim a bounty). On top of the
boards come the weekly rhythms: Trials, the weekly dive, the black market (every 7th day), the tournament (day 23 of each
25), sieges (every 7-10 days), crypt raids (every 5-8 days), the rival's challenges, the forecast (weather, omen). A dawn
can carry a dozen separate notices across five tabs.

## 2. The contract board

One **Board** on the Town tab replaces the bounty list, the commission list and the order card. Every contract has a
**source**, an **ask**, a **pay**, and a **deadline**:

| Source | Contracts it posts | Deadline |
|---|---|---|
| **The Ledger** (today's orders) | 3 a day; pick at most 1 (the stat point stays only in *Hunt*) | dawn |
| **The town** (bounties) | 1 a day, up to 3 open | none (as today) |
| **The market** (commissions) | 3 a week | week's end |
| **Each village** (favors) | 1 a week per village, shown with its standing | week's end |
| **The Inquisition** (new source, uses existing siege data) | at a siege warning: "hold the north road", "lose no building" | the siege night |

- Contracts are filtered and sorted in one list: *Today*, *This week*, *Open*. Each line shows what it pays in every
  currency it touches and which system it feeds ("+5 standing, Miller's Ford").
- The two pointer orders go: *Tribute* and *Old debt* become a **bonus** shown on the commission or bounty itself
  ("today's order pays this one again").
- Apprentice tasks stay in the Library, but the Board shows an "Apprentices" row with the tasks set for today and a
  link.
- Plunder (Terror dread) moves to the Board as a Ledger contract with its dread cost shown.

## 3. The dawn planner

Dawn becomes one page (`dawnHTML`) with three parts:

1. **What happened**: expedition and apprentice reports, crypt replay (one line and a "watch" link), garden ready,
   nemesis taunts, the forecast. Each item is one line; detail opens on tap.
2. **What's due**: today's contracts, any siege tonight, the rival's challenge, crypt raid warning, black market open,
   tournament round. A badge for each.
3. **The day**: three watch slots. The player can plan a watch from the planner (a gate run, a site, a village, the Pit
   bout, study, town). A plan is only a reminder: the watch is spent as today, when the action happens.

## 4. The week strip

A seven-day strip on the day bar and the planner, showing known future events: siege (warned or estimated), rival
challenge, black market day, tournament, festival (R25), weekly Trial reset, commission and favor expiry, the forecast.
Unknown days show the season and nothing else.

## 5. Connections this round adds

- Village favors and commissions on one list let a single run serve both (a commission's trophies from the gate a favor
  sends you to). The Board marks overlapping contracts.
- The Inquisition's contracts give sieges something to chase besides survival: they pay dread reduction and siege works
  discounts (R14).
- Apprentices can take a Board contract as their task (farm a gate that a bounty wants) once ordained (R24).

## 6. Save

`S.board = {list:[{id, src, k, ask, pay, due, done}], picked}` replaces `S.bounties`, `S.comm` and `S.orders` (the
loader converts all three; favors stay in `S.vil` and are mirrored). `S.plan = {day, w:[...]}`.

## 7. UI, Turkish, Codex

The Board and the dawn planner; the week strip. ~90 strings (most text already exists). Codex: the Board, the dawn.
Tips: the old order/bounty/commission tips merge into one.

## 8. Tests

`board`: every old source converts; contracts post by rhythm and expire; pointer bonuses pay once; the Inquisition's
contracts tie to the siege; the dawn page lists every report; the week strip shows warned events only.

## 9. Bot and balance

The bot's order, bounty, commission and favor policies read the Board. Pay must stay the same: market and full numbers
identical within noise (no rule change, only one screen).

## 10. PR split

- **PR A**: the Board (conversion, sources, filters, bonuses, the Inquisition's contracts).
- **PR B**: the dawn planner and the week strip.

## Appendix: the connection count script

Run from `src/` after each Phase 6 round and paste the table into 03-connections.md 3.5:

```python
import re,glob,collections
files=glob.glob('game-*.js'); src={f:open(f).read() for f in files}
decl={f:{n for n in re.findall(r'^(?:const|let|var|function)\s+([A-Za-z_$][\w$]*)',src[f],re.M) if len(n)>3} for f in files}
ins=collections.defaultdict(set)
for a in files:
    for b in files:
        if a!=b and sum(bool(re.search(r'\b'+re.escape(n)+r'\b',src[a])) for n in decl[b])>=2: ins[b].add(a)
for f in sorted(files,key=lambda f:len(ins[f])): print(f,len(ins[f]))
```

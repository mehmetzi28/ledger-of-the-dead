# R35. A minion's story: one record from raising to the Memorial

**Phase** 6 (connect and polish; no new systems). **Closes** G46, G40 (the army half). **Size** L.
**Pillars served**: 1 (the army is the character), 2 (every death is a resource), 5 (the Ledger remembers).

## 1. The problem

A minion's life is now recorded in many places that don't reference each other:

| Fact | Where it lives |
|---|---|
| raised from (gate, kind, corpse condition, Undone, garden, graft, village body, Pit champion) | the raise log only |
| traits, compounds, marks, specs, charm, active | minion card |
| kills, name line at 100 (R12) | card, Memorial |
| bloodline ancestors (R23) | the bestiary page |
| Pit record (R27) | the Pit page |
| crypt posts and repels (R29) | the crypt log |
| expeditions (R6), bonds, avenged (R13) | reports and logs |
| construct parts (R22) | the Workshop |
| how it fell | the Memorial line |

The audit counts bloodlines at 0: no other system reads `game-lines`. Retirement and the garden lead into the line,
and nothing comes back out of it.

## 2. The record

Every minion gets a **story** (`m.st`), a short list of dated events written by the systems that already know them:
raised (how and from what), evolved, marked, bonded, fused, charm set, first Pit win, a rank, a tournament, crypt
repels, expeditions led or survived, a nemesis it avenged or a nemesis born from its fall, construct parts replaced,
retired or fallen. At most 24 entries, older ones folded into "and N more days of service".

- The minion card gets a **Story** tab: the entries, the kill count, the line it belongs to, and its Pit and crypt
  records in one place.
- The Memorial headstone shows the last five entries and the line it joined.
- The Ledger tab's "Names" page (R12 name lines) links to each named minion's story.

## 3. Bloodlines feed back

The line is read by the systems that raise and fight:

| Link | Rule |
|---|---|
| Line -> garden (R23) | a planted body of a kind with 3+ ancestors grows one day faster |
| Line -> Pit (R27) | a fighter of a line with 5+ ancestors starts each bout with its ancestor trait's echo (R12's echo at 50%) |
| Line -> crypt (R29) | posts of the same line in one room: +5% each (a family guards its tomb) |
| Line -> apprentices (R24) | an apprentice given a body of a long line (5+) gains loyalty +10 once |
| Line -> nemeses (R13) | a nemesis that killed a line's member: avenging it adds an ancestor counting double |
| Line -> research (R30) | *Lineage Charts* also shows each line's best ancestor in the raise card |

## 4. Kills from everywhere

Kill counts (R12) today count gate and Tower fights. They now count the Pit (half), the crypt, sieges and expeditions
(the squad's kills spread over members), so a crypt guard or a Pit champion can earn its name line.

## 5. One shaping view

The army tab gains a **Shaping** view per minion: traits and compounds, mark, spec, charm, active, construct slots (for
constructs), graft, and the bloodline inheritance, each with where it came from and what can still change it (the
Fever Pit, the Pit token reroll, fusion, the garden). Today these are spread over the card, the Workshop, the charm
bench and the Flesh Pit.

## 6. Save

`m.st = [[day, k, a, b]]` (compact codes), filled from today forward; old minions start with "raised before the records
began". `m.kills` gains `pit`, `crypt` splits for the Story tab.

## 7. Tests

`story`: each system writes its entry; the cap folds old entries; headstones keep their five; line feedback rules; kills
from every source; the Shaping view lists every source of change.

## 8. Bot and balance

No new decisions for the bot beyond the line feedbacks (they apply by rule). Re-run the audit: bloodlines **in >= 4**.
Numbers within noise; save size checked (R18's budget): the story cap keeps a 60-minion save under +20 KB.

## 9. Risks

- **Save growth**: compact codes and a 24-entry cap.
- **A Story tab nobody opens**: the headstone and the death screen show it, where it matters.

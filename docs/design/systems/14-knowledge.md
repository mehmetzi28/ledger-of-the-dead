# Knowledge and meta-progression

**Bestiary mastery** (`MASTERY`). Kills of each kind climb Studied (25: drop table), Known (75, bosses 6: +2% raise,
the foe's second intent, door sight), Mastered (180 / 15: +4% raise, +3% damage, damage figures on cards), Ledgered
(450 / 35: +5% raise, +4% damage, bodies rise a level higher, the answers to its blows). Kept through New Game+.

**Records** (`REC_NAME`): biggest hit, most kills, most gold, deepest floor, deepest Rift, fastest climbs and clears,
streaks, most damage survived, highest minion level, most traits on a fused minion, most gold held. **History**: the last
20 runs with details, plus lifetime analytics, and **Why you fell** (R18, `game_lost.gd`): the last 3 lost rooms, each
turn by turn (every log line, where you and your army stood at the end of each turn), the blow that felled you, whether it
was shown, the answers the rules give for it (its move's counters or its kit's answer) and what the bestiary knew of its
kind then. The defeat screen opens the same view.

**The Codex** (`ui_codex.gd`): every rule and list, generated from the game's own tables, searchable. **What next**:
a next-objective callout and goals, now covering orders, sieges, nemeses, inscriptions, boss hearts, brewing, tithes and the
black market (R18). **Tips** (R18): 49 first-time tips (11 core, 17 moment, 21 system), one at a time, each with a kind and a Codex page (its "Read more"
link in town): core tips (the first hour) and moment tips show when their moment comes; a system tip waits if another
system was introduced that day, so at most one new system arrives a day (`TIP_META`, `S.tips.pace`). Every town panel
heading carries a "?" that opens its Codex page (`H_CX`, `cxHeads`).

**The guide** (R105, `game_guide.gd`, drawn by `scripts/guide.gd`): the tips had not reached the Godot screens since the
port; now one card at a time shows over the field: a welcome on a fresh game (Guide me / I know the way), the current
tip, or the next of the first steps, and a gold ring on the button it means (`POINT`, `STEP_POINT`). Nine moment tips
of its own teach what the first fights need (Soul Siphon's numbers, the signs over foes, badly hurt, out of mana, the
boss is next, a level gained, gear to wear, the Army page, watches). A system that opens wears a "New" seal on its tab
until its page is opened. All nine first steps show; "Later" puts one step away and shows the next, and from the town
on the ring goes on the next gate not won: first its run by day, then its night. Options: tips on or off, start the guide again. All of it is kept in `S.tips`. Spec:
[R105](../rounds/R105-tutorial-and-first-hour.md). Since R118 a card is signs and one line, with the full text on hover (`CARDS`, `SIGNS`; how to write
one: [R118](../rounds/R118-simple-pages.md)).

**Finished cuts, R37 PR A** (`game_cuts.gd`): the War table names the target's two foe kits with their answers (an
answering role: Fight +3%); a gate can be sent at a difficulty you have cleared there (`t.h`: its foes and gold); Vane
Abbey is a 3-night target once open (its trophies, 5% a night of a Regalia piece); once a week 5 shards buy a second
weekly dive; a body can be released as a spirit on the raise screen; honouring a name teaches every apprentice.
**PR B**: the hero's figure wears its first three scars (a slash, a burn or a brand by kind); the stage and the village
map take the day's weather (a tint and falling rain, snow or ash, still with calm effects); Act I's passages read a
second line in a Quiet Valley cycle, and the rival speaks in the last entry; Reserve minions and traps can be dragged
onto crypt rooms; a rewritten gate's boss leaves a torn page; *Paid in Full* has a banner. A Codex lint
(`godot/tests/codex_history_bestiary.gd`) keeps the cuts answered.

# Combat

**Turn order** (`act`). You act; then every minion acts in army order (menders heal the most hurt ally under 85%);
then every foe acts (frozen foes skip, bosses may spend the turn on a move); then hasted follow-ups; then damage over
time ticks; then mana regen (1 + gear + Soul Well) and skill cooldowns.

**Foe strength** (`mobStats`). HP and attack scale with the gate's rank multiplier (`RK`), the mob's factors, `DIFF.hp/atk`,
`DIFF.gate[di]` and level (+16% HP, +12% attack per level). Living foes also get **armor** (`DIFF.armor`, 30% at E to 94%
at S; 85% in the Tower), which blunts every hit you and your minions land, and a per-gate attack multiplier
(`DIFF.foeAtk`, 1.0 at E, 0.9 at D, up to 7.0 at B; lowered at E and D in R1 PR B to pay for kits). Minions use the same formula, so `DIFF.hp/atk/gate` move both sides.

**Rows** (`rowOf`). Front and back. Vanguards, reapers and bosses stand in front; you stand at the back. Melee (vanguards
and reapers) can reach only the other side's front row while it stands; strikers, menders and bosses reach anyone. A
melee minion moved back strikes at half damage.

**Foe intents** (`rollIntent`, `planFoes`). Every foe's next action is rolled at the start of your turn and shown on its
card; it does exactly that unless its target fell or a Taunt pulled it. Known foes (bestiary) also show the action after.
Foes favor vanguards 5:2.

**The Soul Tether** (`TETHER`). While any minion stands in your front row, no single foe blow takes more than 50% of
your max HP after your ward; the sturdiest front-row minion takes the rest. Damage over time is never tethered. This
exists because ~97% of late deaths were one blow at full HP.

**With the switch in Options on, as it is by default** (R116, `game_turns.gd`) every fighter has its own turn in every fight but
the Bone Pit's. Four of your dead fight, the first of
the army; the others wait and step up at the start of the next round where one fell (in a siege, those on the wall first). At most four foes stand at once. A
gate you have outgrown has no second rank there: its foes have that health at once, and one or two come up gathering a
great blow. At night a round burns 2 light and counts double for the rival; the hunter who has never lost has
less health than his old length asks, and strikes more than once a round for it ([18](18-one-night.md)).
Records in turns and the Trial's par (14) are measured anew; a record of the old rules stays beside the new one, marked.

**Free orders** (`CMDS`, once per room per role, no turn cost): Taunt (vanguards draw every blow for 2 turns and take
Sundering Blows), Focus (strikers always crit this turn, a focused crit breaks a charging move), Bone Shield (menders
ward you for 150% of their attack), Execute (reapers double damage under 40% HP). **Guard** costs your turn: the next
blow that would kill you lands on a front-row vanguard at 150%.

**One fight at a time.** What a fight did to the run ends with it, in a gate room, on a Tower floor, in a siege wave and in a
night alike: `roomStart` clears `ONE_FIGHT` (turn-counted effects such as Swarm Cloud and Iron Draught, and every "once a room"
mark such as Elder orders or the Mirror shield's free skill). Add new marks of that kind to the list.

**Damage types** (`DTYPE`, `hurtFoe(e,d,type)`, `hurtAlly(a,d,type)`, R1 PR A). Every hit is Physical, Shadow, Frost, Fire or
Rot. Strike, Bone Spear, Echo, Cleave, Hellfire, Thorns, marks and plain minion hits are physical; Siphon, Chorus, Reap,
Death's Toll and Bloodfiend shadow; Grave Chill, Deep Winter, Rimeborn/Glaciermaul frost; burns, Cinderborn/Pyreheart fire
(Shatterwrought alternates frost and fire); Corpse Explosion, poison, blight and Venomous/Necrotic/Plaguebearer/Witchrot rot;
bleeding physical. Where foes stand sets their profile (`GATE_RES`, `TOWER_RES`, `riftRes(depth)`, `SIEGE_RES`): one
weakness (+25% taken) and one or two resistances (-25%, strong -50%), applied once in `hurtFoe` after armor and before
shields (`foeRes`, cap 90%). Iron Rain adds 15% physical resistance; Soul Storm +10% to your shadow damage. Foe strikers hit
with their place's type (`GATE_HITS`), vanguards and menders physical; Frost-touched elites hit frost and chill, Burning
elites hit fire and burn; Cinder Wave and Volatile bodies are fire. Your side resists through armor bonus lines
(`fres/frres/rres/sres`, up to `RES_CAP` 50%) and typed minion traits (Rimeborn frost, Cinderborn fire, Venomous/Necrotic
rot, 25%); weapons and relics roll `fdmg/frdmg/rdmg/sdmg` (+% of that type for you and your army). Gate cards, the Tower and
Rift cards and the battle header show the profile; Codex page "Damage types".

**Foe kits** (`KITS`, `KIT_OF`, `godot/game/game_kits.gd`, R1 PR B). Every foe kind (not bosses, the rival or secret masters) has one of
sixteen kits, and no gate repeats one: Shieldbearer (shields the most hurt foe every second turn), Ambusher (first blow
ignores rows, +30%), Mana thief (drains 10% max mana), Gravecaller (calls a fallen body back at 40% once a fight; the
second death pays nothing), Pack hunter (+10% per other foe, max +30%), Bomber (bursts 40% of its attack as fire on your
front row unless killed frozen or reaped), Sapper (tears ward and minion ward twice as fast), Skirmisher (steps back below
half HP), Bulwark stance (50% less damage every other turn; Sundered cannot brace), Hexer (hexes 1 time in 3), Marker
(every third turn marks a minion that every foe in reach then strikes; Taunt overrides), Purifier (cleanses a foe with
two or more wounds and conditions), Burrower (under every third turn, out of reach of single blows, surfaces +50%),
Thorned (reflects 15% of melee hits), Frenzy (+15% per fallen foe), Banner-bearer (back row; others deal +10% and take
-10%). Kits act through intents (`kitIntent`: shield, cleanse, call, burrow, mark), the blow (`kitAtk`), the hit
(`kitOnHit`), damage taken (`kitTaken`), death (`kitDeath`) and the row (`kitBack`). The card shows "Kit ?" until the kind
is Studied, then the kit and its rule; Known adds its state this turn, Ledgered the answer (`kitChip`). Door lore lists the
kits behind a door. Codex page "Foe kits". Glass Sentinels are also weak to physical (`KIND_RES`).

**Statuses** (`DOTS`, `CONDS`). Damage over time: poison, bleed (enemy striker crits), burn (Cinder Wave, Cinderborn),
blight (halves healing received). Conditions: Sundered (+25% damage taken), Hexed (-20% damage dealt), Hasted (a 50%
follow-up strike), Chilled (+20% damage taken). **Combos** (`COMBOS`): Frostbreak, Spreading Rot, Fizzle, Breach, Swift
Blow.

**Bosses** (`BOSS_ABIL`, `BOSS_KIT`, `checkPhase`, `godot/game/game_boss_kits.gd` since R2 PR A). Each gate boss fights with a move
set: two or three moves on a rotation (`e.kit`, `e.kitIx`; `e.abil` is always the next move), each at its own pace, shown
on the card ("Next: X", and the one after from Known). The Rat King: Call the Swarm, Gnaw (bleeds). The Crypt Warden: Bone
Wall, Keymaster's Lock (telegraphed: your strongest minion can't act or be hit for 2 turns), Shield Bash (sunders). The
Ember Knight: Cinder Wave, Burning Ground (front row burns 3 turns), Ember Lance (telegraphed, fire at your back row). The
Bishop of Teeth: Hymn of Silence, Tithe of Teeth (20% of your mana, mends 8%), Bite of Faith (hexes). The Orchard Mother:
Seedfall, Iron Thorns (roots and rots a minion), Graft (drinks a seedling, mends 10%; skipped without one). The Pale
Sovereign: Royal Decree, Court Summons (two Throne Guards), Edict of Ash (telegraphed: names your strongest minion and
executes it unless Guard or Taunt puts another vanguard under it, or a freeze breaks it). Each has a personal resistance
entry (`e.res`) and a second phase of its own at 50% (65% on Brutal) instead of Sundering Blow (`TWISTS`): Crown of Rats
(Swarm calls three Pack hunters), The Last Watch (reflects 20% onto the striker while a Bone Wall shield stands), Let It
Burn (immune to fire, +25% frost, Cinder Wave every second move), The Choir Answers (its adds Hasted while you are
silenced), Bloom (seedlings mature into Thorn Trolls after two turns), What the Book Gave Me (every third move turns your
last skill on you). Hazards (`HAZARDS`, while the boss stands): Smoke (Ember Knight, Bone Ward -20%), Echoing nave (Bishop,
first skill costs double), Roots (Orchard Mother, back-row minions take 5% rot a turn). The Inquisitor Captain: Royal
Decree, Purge, Rally. The rival: Royal Decree plus a move from the main role of the bodies they stole (Bone Rampart, Called
Shot, Black Mass, Harvest), named in the warning. Telegraphed moves charge a turn ahead and can be broken by a freeze or a
focused crit. The Rat King keeps one phase on Normal. Secret masters (R2 PR B) have their own kits and enter in phase
two, alternating their moves with Sundering Blow; at half HP a second rule wakes (`HALVES`): the Plague Matriarch (Brood
mites that burst into poison, Plague Breath, Feed; immune to poison; The Swarm Remembers), the Drowned Abbot (Drown,
Litany, a tide that floods the room at 5 unless frozen; Undertow), the Cinder Wyrm (Breath Line, Molten Scales, Tail
Sweep; immune to fire; Wyrmfire), the Choir Eternal (Verse of Binding, Crescendo, Echoes; Last Note), the Rootking
(Spreading Roots, Heartwood, regrowth unless it rots; Deep Roots), the Nameless Sovereign (the mirror, Unwriting, Decree of
Nothing; The Name). Tower wardens carry a signature (`WARDEN_SIG`: Three Heads, Moth Light, Confession, Swarm Cloud, Dirge,
Chain, Mark for the Block, Infernal Bargain, Halo) beside the gate move they borrow and keep Sundering Blow in phase two;
Abaddon rotates every signature and The Other Half (steals your Souls); abyssal wardens roll two signatures. Titles: one
per gate boss for beating its twist without a minion falling (`ub_*`), and Ten Faces (every warden beaten after showing its
signature). Ledgered boss doors show the whole kit and each move's answer;
Codex page "Bosses" is generated from `BOSS_KIT`.

**Elite affixes** (`AFFIX`): Shielded, Splitting, Vampiric, Enraged, Warded, Plaguebearer, Sundering, Hexing, Swift,
Frost-touched (raises Rimeborn), Burning (raises Cinderborn). One
per elite (two from the B gate and Tower floor 50). A raised elite keeps one as a trait. 10% of foes are elite.

**Unique powers** (`FLAGS`): each unique has a flag (Bone Bank, Echo, Undying, Lifedrain, Soul Harvest, Cheap Dead,
Headsman, Thorns, Censer, Swarmguard, Chorus, Bind Souls, Wide Arc, Infernal, Halo, Ruin, Hellfire, Deathless). Since R113 the seven
weakest reach the army: Echo (your strongest minion strikes with you), Headsman and Wide Arc (minions hit those foes harder),
Thorns (the front row too), Undying (lifts the army too), Infernal (wards the army too), Soul Harvest (a kill brings waiting skills a turn nearer).

**Fights one action can't skip, R39** (`game_fights.gd`): the phase gate holds a boss with its second phase to come at
its line against one action (the rest is lost) until it acts, so its twist shows: siege bosses from tier 3, gate bosses
at Brutal and Nightmare, Tower wardens from floor 50, Rift guardians. Siege waves from tier 3 come in two ranks (the
front at once, the rest on turn 2); a Relic Bearer's banner keeps its rank from one lethal blow each. The Purge is three
waves of two ranks, and the Grand Inquisitor holds at 66% (Absolution) and 33% (the Last Rite). A Brutal gate boss's
court joins on turn 2. In the crypt the posts strike first in vaults, on stairs and where they outrank the band. A Pit
bout can be fought turn by turn, an order each turn.

**Every fighter has its turn** (`game_turns.gd`, behind `L_GameTurns.on`; on by default, Options turns it off, from the next fight; spec: rounds/R116). You open the round, then your dead and the
foes mix evenly, and the fight waits for a press at each of yours: Strike, the role's own move (it rests a turn), the Elder's power (that
minion's turn, not yours) or Wait. Role moves: Taunt (until its next turn, half damage), Focus (sure crit on a gathering or afflicted foe; breaks one great blow a fight), Bone
Shield (on anyone), Execute (no cleave), Curse (the target's whole row). They replace the free orders. After every turn the fight may be won or lost,
a boss may turn, and foes aim anew. Haste strikes right after its owner's turn; a freeze, a root or the Lock costs exactly one turn. Four foes stand
at once; the rest fill the gaps.

**A gate you have outgrown wakes** (`game_wake.gd`, late runs only). From level 30 (`FROM`), in a gate whose level you have, a room with less
health than `EASY` (1.5) rounds of your damage calls a second rank from below: as many again (three guards for a boss), there
on your second turn, or at once when the first have fallen. Together they hold `LAST` (2.5) rounds of your damage, their blows are weighed
on your side's bodies (`BITE`), and the boss holds at least `BOSS` (4) rounds. A round (`round_of`) is the army's plain blows and
the better of your Strike and your Siphon; with Corpse Explosion learned it counts every foe in the room, since the first rank's bodies burst among the second.
Crits, orders and the other skills are not weighed, so a better build is still faster. The fight's screen says "N more next turn" under the
rooms.
**Its leaders** (`MOVES`, `lead`) come up already gathering a boss's great blow, so you have that one turn to answer: Sundering Blow (Taunt), Grave
Wail (45% of your max HP; a Bone Ward raised that turn takes it whole, however thin) or the Hymn of Silence (only a break stops it; from Brutal the Edict of Ash takes its place: Guard or Taunt). A freeze or a
Focus crit breaks any. The first room has one, later rooms two at once, each an order or a turn apart; a leader left standing gathers again. Boss rooms have none: the boss has its own. The foe's card names what it gathers for and what answers it (bosses too), and
the bar marks the answers to every foe that gathers. Nights, the Tower, the Rift, sieges, Trials and duels set their own foes and never wake.

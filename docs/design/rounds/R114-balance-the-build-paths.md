# R114. Balance the build paths

**Asked by** Mehmet (2026-12-22): "Bring the other paths up to Blood, make the Strike uniques worth wearing, and fix the
low late-game gold." It closes what R113 left open. No new system, and nothing taken from Blood.

## 1. How it was measured

R113's probe scored how far a hero got against one foe strength, which flattens every strong choice into the same few
points. `worth_par.py ... reach` asks instead **how much tougher foes can be** before that hero only gets half way, so a
number here reads "+30% = beats foes 30% stronger". Four bot saves (two at day 30, one at day 60, one at day 95), 36 to 60
fights a choice; one save swings +-10, the average of four about +-5.

The Strike weapons have their own group, `strikes`: a hero with 60% Strength who knows only passives, Frenzy, Curse and
Mending. With every skill learned a hero Strikes on less than one turn in ten, so no Strike weapon could show its worth.

## 2. What was wrong

- **Bone and Frost were half of Blood.** A path at full rank against no skills: Blood +43%, Rot +39%, Frost +22%, Bone +19%.
  Blood's skills (Grave Pact, Frenzy, Mending) speak to the army; Spear, Chill, Lance and Explosion only to the hero's own numbers.
- **A Strike unique cost you the Blade's mark** and the third set piece, and gave back little.
- **Late gold went to the Bone Altar.** Half of all late gold went into minion levels, most of it to bring fresh bodies up to
  the hero.

## 3. What changed

**The paths** (`game_makes.gd`, `game_skills_market.gd`):

| Path | Change |
|---|---|
| Bone | Bone Spear cracks its target open: minions deal +12% a rank to it until the end of your next turn, beside a Blade's mark (`SPEAR_K`). Bone Armor +3 -> +5% minion HP a rank, Calcified Hide 3 -> 5% off the front row's hits. The first capstone's Ward covers every minion too (8% of their HP, 16% with the second) |
| Frost | Grave Chill also chills the foes beside its target for 2 turns, at every rank; Hoarfrost Lance's side chill 1 -> 2 turns; Soul Well +8 -> +10% minion damage a rank to frozen or chilled foes |
| Rot | Corpse Explosion adds 8% a rank of your minions' total attack to the blast on each foe (`BLAST_K`) |
| Blood | unchanged |

**Unique weapons** keep the rule of their kind beside their own power (`UQ_KIND`): Key-Blade, Hound-Fang, the
Executioner's Axe and Hellmaw are Blades, the Tithe-Staff and the Rib-Staff are Staves; the rule shows on the card. Echo
sends your three strongest minions (was one), and they go on to the next foe when the first falls. Headsman 60 -> 75%. The Wide Arc's 35% stacks on the Blade's mark, on both
foes. Hellfire marks every foe it scorches.

**Gold.** The purse turned out to be a poor alarm. R113 read it on one evening (day 100, 7k); every evening from day 81
on averages ~10k on the same code, at the floor of the 10-20k band (8 bots, about +-1k). And it does not follow income: late kill gold and
siege pay were raised in a trial (8 bots, +4% gold earned and spent) and the purse stayed (9.2k), so that was dropped. What was wrong is what
the gold bought. So the price moved, not the income: a minion more than 5 levels under you rises at half price (`ALTAR_FAR`, `ALTAR_CATCH`),
and the Altar says so. Taking a fresh level 31 body to 54 at a level 3 Altar costs ~82k gold instead of ~127k. The last five
levels cost what they did.

A price that also softened past level 35 was tried and dropped: the market bot, which has too much gold already (B3), went from
57k to 87k in the evening.

**Sieges** were held 2 points over their band, so they hit a little harder: `STIER_K` 1.1/1.95/5.9/6.6/7 -> 1.2/2/6.2/7/7.6.

## 4. What it measures now

Tougher foes a full path can face, against no skills (average of four saves; +-5):

| Path | Before | After |
|---|---|---|
| Blood | +43% | +39% (unchanged; the noise) |
| Frost | +22% | +36% |
| Rot | +39% | +36% |
| Bone | +19% | +30% |

(Bone Spear's mark was +10% a rank in this reading and +12% after it.) Bone stays a little behind in a fight because two of its five skills, Master of Bones and Corpse Thrift, pay outside it.

Weapons for a hero who Strikes, against a full legendary set of three with its Blade and its rule:

| Weapon | Before | After |
|---|---|---|
| Hellmaw (Tower 100) | +12% | +18% |
| Executioner's Axe (Tower 70) | +7% | +13% |
| Hound-Fang (Tower 10) | +3% | +8% |
| Key-Blade (second gate) | -4% | +2% |

The Key-Blade drops at the second gate, so holding level with a full late set is where it should end.

Full games are in [04-balance](../04-balance.md) 4.2.

**Still open.** The purse: with the final rules evenings from day 81 hold 8.2k, inside the noise of the 9.9k before, so gold buys
more but no more of it is left over. Sieges are still held too often (91% of 64). The abbey opens in most games (target about half). Intelligence and Will are still the best stats.

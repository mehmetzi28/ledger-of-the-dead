# R32. Infernal contracts: the Tower's devils lend power on credit

**Priority** P5 (phase 6, new system). **Size** L. **Needs** the Hell Tower; R21 (corruption and the phylactery), R5
(the town and dread) and R14 (sieges) make the debts bite.
**Pillars served**: 2 (every choice has a cost you can read), 4 (systems talk), 6 (the necromancer's bargain).
**Closes** G40.

## 1. Why

The Hell Tower is a climb with a single number: the floor you reached. Nothing in it reaches back into the rest of the game. Its devils
have no voice. Meanwhile the player has no way to borrow power: every boon is earned before it is used. A contract
system lets the Tower offer a strong boon now, for a debt paid later. The debt is drawn from the town, the army, the
phylactery or the calendar, so a choice in the Tower reaches every other system.

## 2. The offer

Every 10th floor the Tower is cleared to (10, 20 ... 100), a devil appears at the stair with **three contracts**. You may sign one,
or none. An offer lasts until you leave the Tower. No more than **three open contracts** may stand at once.

A contract has a **boon** (what you get now, for N days or for good) and a **debt** (what is taken, on a due date or when
a trigger fires). The devil's name and voice depend on the floor band (10-30 imps, 40-60 fiends, 70-90 archfiends, 100
the Prince of the Stair).

## 3. Boons (examples; 15 in all)

| Boon | Effect | Typical debt |
|---|---|---|
| Hellfire Pact | +25% damage of fire type for 10 days | a building level |
| Iron Hide | +15% damage reduction for 10 days | 20 corruption |
| Tithe of Souls | +1 raise attempt per room for 7 days | the strongest Reserve minion |
| The Long Night | +1 watch a day for 5 days | a lost day (the calendar jumps) |
| Infernal Forge | one item rerolled to its best lines | 3 boss hearts |
| Brimstone Coffers | 10x the day's gold at once | double the gold back in 10 days, or a collector |
| Devil's Due | the next siege is skipped | the siege after it at tier +2 |
| Ash Crown | +1 skill rank cap for 10 days | the hero's next death leaves two scars (R28) |

Every boon names its debt before you sign it. There are no hidden costs.

## 4. Debts and collectors

- A debt falls due on a day, or when its trigger fires. It is **paid** at dawn if what it names is there. If not, a **collector** comes.
- **Collectors** are a night fight like a siege wave (one elite devil and two imps, at the Tower's strength for the
  contract's floor). Win, and the debt is cancelled and the collector's horn drops (a Tower trophy). Lose, and the debt is
  taken twice over, or as gold if it cannot be.
- **Buying out**: at the Temple (with Morrow at rank 3 or more) or with Vesh's blessing, at 2x the debt's gold value.
- The **phylactery** (R21) holds one contract's debt in its stead. The debt is paid in corruption instead (+10 per day it is held), and that draws
  the Hunger.

## 5. Connections

- **Tower**: each signed contract adds +1 to the devils' wrath. At wrath 5 or more, Tower floors gain a devil affix (a ward or
  thorns).
- **Town and dread**: a building level paid as debt raises dread by 5. A collector's raid at night counts as a siege for
  the crypt (no crypt raid that night).
- **Phylactery and corruption** (R21): corruption debts; dark forms take one fewer debt (the devils respect a lich).
- **Scars** (R28): the Ash Crown's double scar; collector deaths leave the Hellmarked scar.
- **Research** (R30): an Occult node "Devil's Grammar" lets you read a fourth offer.
- **Gods**: the Profane add one boon tier. Morrow and the Choir dislike contracts (-1 devotion per signature).

## 6. Numbers

- 15 boons, 10 debt kinds. A boon is worth ~1.5x what a choice of the same floor band would give.
- At most 3 open contracts at once, and at most 1 signed per offer.
- A collector is a wave at Tower strength for the floor, x0.8.
- Target: a full bot that signs when its debt is cheap gains ~1 Tower floor and 0-1 points of gates. Collectors are beaten ~70%.

## 7. Save

`S.contracts=[{id, boon, debt, due, floor, paid}]`, `S.wrath`, and `S.dev` for the open offer while in the Tower. A
normalizeSave fixer drops unknown ids, clamps due days and keeps key order.

## 8. UI, Turkish, Codex, titles

The offer is a card at the stair with three contracts. Each shows the boon, the debt and the due day in plain words, with a
sign button and a refuse button. A Contracts panel on the Records tab shows open contracts, days left, the buy-out cost and
a "Collector tonight" warning. Codex page "Infernal contracts". Five titles: Signed in Blood, Paid in Full (10 debts),
the Collector's Bane (beat 5 collectors), Debtless (finish a game with no debt ever missed), Prince's Friend (sign at floor 100).
All new strings get Turkish.

## 9. Tests

- Offers appear only at floors that are a multiple of 10, are seeded (dayHash plus floor), and refusing has no cost.
- Boons apply and expire. Debts are paid at dawn when possible; a collector comes when not.
- Collector outcomes, buy-out, the phylactery hold, and wrath affixes.
- Save/load round trips, the off-switch, and Turkish.

## 10. Bot policy

The full bot signs a contract when its debt is a resource it holds at twice the need (gold, hearts, a Reserve minion below
its army's median). It refuses calendar and siege debts. It buys out a debt when its gold is above 3x the buy-out.
Off-switch `"off":["contracts"]`.

## 11. PR split

- PR A: offers, boons, debts, collectors, the UI and the save.
- PR B: wrath, the phylactery hold, god reactions, research and scar ties, titles and the Codex.

## 12. Risks

- Calendar debts (a lost day) can feel cruel. Keep them rare (only at floors 70 and up) and always named on the card.
- Boons that stack with forms and spirits must not open a new alpha-strike. Cap the damage boons at +25%.

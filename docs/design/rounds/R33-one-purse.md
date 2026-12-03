# R33. One purse: currencies that travel, loot that finishes

**Phase** 6 (connect and polish; no new systems). **Closes** G41, part of G44. **Size** L.
**Pillars served**: 2 (every death is a resource, and every resource is worth something elsewhere), 4.

## 1. The problem

Three currencies travel through the game: gold, bone dust and trophies. The rest each live in one or two modules:

| Currency | Source today | Sink today | Lives in |
|---|---|---|---|
| Rift Shards | Rift guardians, sigiled dives | sigils early, attunement, a secret-master heart | `game-rift` |
| Pit Tokens | Pit bouts, tournament | the token shop (rerolls, bodies, cosmetics) | `game-pit` |
| Soul Essence | unspent Souls at run end | socket empower, wisps, boss spirits | `game-spirit` |
| Research points | study, Ledgered pages, pages, apprentices, phase twos, masters | research nodes | `game-research` |
| Construct parts | 6 trophies, or an Embalmery body | constructs | `game-workshop` |
| Spirits | failed raises | sockets, spells | `game-spirit` |
| Ore | the mine site, Greyhollow | heartforging discount | `game-roads`, `game-villages` |
| Grain-salt | Miller's Ford stall, favors | keeps a dug body a day | `game-villages` |

Loot cut from specs left visible dead ends: **abyssal trophies** (floors past 100 only pay gold), **delver gear** (crypt
delvers drop trophies that only sell), the **tournament's heartforged line**.

## 2. Rule: every currency has three exits

Each currency gets at least **one more source and two more sinks outside its own system**, so a player who ignores one
system still meets its currency and a player who loves one system can spend its currency elsewhere.

| Currency | New sources | New sinks |
|---|---|---|
| Rift Shards | the black market (for trophies), weekly dive best | **attune any heartforged piece** (+1 line step, R4); **a Rift core part** in the Workshop (exists) at half price; research (1 shard = 2 RP, capped weekly) |
| Pit Tokens | crypt repels (delver bounties pay 1-3), village champions (R20) | **charm crafting** cost (R12) paid in tokens instead of gold; **Embalmery slot** for a day; the black market |
| Soul Essence | spirit spells left unused at run end (1 each), Choir's rank 5 (R8) | **ultimate charge** at the start of a boss room (5 essence = 1 Soul); **garden fertilizer** (R23); the black market |
| Research points | Pit tournament win (5), crypt delver party repelled (5), a nemesis avenged (3) | none new (RP stays knowledge), but the tree gains nodes that spend other currencies (section 4) |
| Construct parts | Pit champion bodies (cut into two parts), nemesis bodies (a head with its stolen trait) | **charm crafting** (a part counts as 3 trophies of its kind); expedition banners (R6) |
| Spirits | releasing a body on purpose (cut in R26: a button on the raise card, the body becomes a spirit at 100%) | **crypt shrine** (R29) haunting already uses kinds: banked spirits now feed it; **Pit fighters** carry one spirit spell per bout |
| Ore | crypt delvers (lockbreakers), expeditions to the Iron Orchard | **temper** (R4) costs ore in place of part of the gold; **construct plates** (R22) |
| Grain-salt | the Embalmery L3 makes it from bone dust | **garden** (R23: a planted body doesn't rot for a day per sack); expedition Haul (+5% per sack) |

## 3. The black market trades everything

The weekly stall (R4) gains a **converter row** for every currency, at fixed, shown rates, once a week each:

| Gives | Takes |
|---|---|
| 5 Rift Shards | 10 trophies of gate C+ |
| 5 Pit Tokens | 3 shards |
| 10 Soul Essence | 1 boss heart |
| 1 construct part (kind of choice, Known) | 4 tokens |
| 3 ore | 2 essence |
| 5 grain-salt | 50 bone dust |

Rates are set so no loop makes a profit (a test checks every cycle of trades loses at least 10%).

## 4. Research nodes that spend

Four nodes join the tree (one per branch, tier 2), each paid in RP **and** another currency, so research becomes a hub:

| Node | Branch | Cost | Effect |
|---|---|---|---|
| *Shard Lenses* | Occult | 20 RP + 20 shards | Riftborn powers work at 45% outside the Rift (was 30%) |
| *Pit Drills* | Anatomy | 20 RP + 30 tokens | the Charnel Yard trains Reserve minions who fought in the Pit that day twice |
| *Essence Wells* | Occult | 20 RP + 40 essence | +1 lantern place, spells cost no slot on boss rooms |
| *Salted Roads* | Logistics | 20 RP + 20 salt | travel through a village's road costs no step at standing +30 |

## 5. Finish the dead-end loot

- **Abyssal trophies** (key `a:`, floors past 100): drop from abyssal wardens; 6 forge Throne-set gear with one abyssal
  line (+% damage per floor past 100 reached, cap 15%; Tower foes deal 1% less per 10 floors, cap 10%), as R4 specified.
- **Delver gear**: delver trophies (R29) forge a **Delver set** (7 pieces at the player's best gate tier) with a 2/3 set
  bonus tied to the crypt and roads: (2) +10% damage on road encounters and site fights; (3) crypt traps fire twice.
- **Tournament purse**: a tournament win adds one heartforged line of your choice to a piece you own (R27's cut).

## 6. The Purse page

The status panel's currency row opens a **Purse** page: every currency, how much you hold, where it comes from and every
place it's spent, each line linked to its Codex page and tab. Currencies you've never earned show as "not met yet" with
their first source.

## 7. Save

New counters only: `S.trophies` gains `a:` keys; `S.coll` unchanged; converter use `S.bm.cv = {k:week}`; Delver items use
the set format. Loaders default.

## 8. Tests

`purse`: every currency has its new sources and sinks; the converter's cycles all lose value; abyssal and delver forging;
the tournament line; the Purse page lists every currency with valid links.

## 9. Bot and balance

The full bot spends shards on attunement, tokens on charms, essence on boss-room Souls, converts surplus at the market.
Measure gold held and each currency held at day 100 (target: no currency piles past ~2 weeks of its sinks). `"off":
["purse"]` turns the new exits off.

## 10. Risks

- **Converters flatten choice**: weekly caps and a loss on every loop.
- **More buttons**: every new sink lives where the player already is (charms, temper, garden), not on a new screen.

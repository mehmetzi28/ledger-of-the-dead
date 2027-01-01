# R119. Days feed nights

**Status** (2027-01-01): **built** (#346, version 2027.1.4), as written here. No random roll, currency, room, foe or model is new.

**Goal.** A day run, a held room and a god each answer "what does this bring me tonight?" with one sign and one thing, and each gives the player a
choice in the night. Before, a run on Normal, a held room and a god brought nothing down with you.

The rules as they stand, with every table: [18-one-night](../systems/18-one-night.md), "What the day brings". Numbers: [04-balance](../04-balance.md), 4.2.

## 1. Each gate's run brings its own supply

Seven new things at the end of `L_GamePack.THINGS` (`SUPPLY`, by gate). One comes with a run cleared by day at any difficulty, and works in any gate's
night. You keep one of each, not three, so tomorrow's run there matters again. A swept run and a won night bring none. They share the three places with the
thirteen older things. Three are pressed when you choose (rats, bolt, ink); four serve by themselves.

## 2. Who holds a room has something ready

*Take what {n} kept*, once a night in each gate, from one who has held a room there since before tonight. It costs nothing, and each gate has its own (`_gift` in the
gate's rules).

## 3. Your god goes down with you

From the first rank of devotion your god gives one rule for the whole night, and takes no place in the pack (`L_GamePack.GODS`, `S.night.god`). It is written
down when the night begins: a vow broken below changes nothing until morning.

## 4. Where you see it

| Place | What is there |
|---|---|
| Every daytime button that earns a thing | the thing's small sign: gold if it would come now, dim if not (`L_GamePack.brings`, drawn by `_night_marks` in `scripts/screens.gd`) |
| The gate's panel | the run: its supply, Black salt if hard or cursed, the robe if your rival is there. The night: your god, and a stair if somebody has something ready |
| The page to choose who goes | a first row *Tonight*: the seven supplies, then the god and the held room in rings, which come by themselves; the thirteen under it. In a low window the plates shrink from 56 to 44 |
| The night | what waits for your word has a plate and its key (Z rats, X bolt, V ink, B Vesh), dim when it cannot be used; the god stands first, in a ring |
| The Temple | a moon and one line on the god's card, lit from the first rank |

Twelve new signs in `scripts/night_signs.gd`: seven supplies, five gods. The gods' are the ones the day's pages draw.

## 5. Changed after the spec

- **The bag of rats** sends the hunter home and loses him your trail, with no head start: he sets out again at once. Only the bolt makes him wait.
- **The Profane** fills the lantern only for the first of your own burnt that night. The later ones give ordinary light.
- **Vesh** holds on: nothing else that sets the hunter's clock can cut her time short (`_eased`).

## 6. Saves and the bots

- `S.pack` has seven more keys, each at most 1. `S.night.god` is the god's id or "". The walk's text also keeps `god`, `prayed`, `asked`, `fell`, `risen` and `theirs`.
  An old save and a half-walked old night open.
- `"off":["gifts"]` (`L_GamePack.GIFTS`) plays without all of it. Ironman and the title's trial nights have none of it.

## 7. Fixed along the way

- **A night loaded from a save** laid bodies down again that were raised or burnt, and with them those you had only talked to. `fell` now keeps which rooms were fought
  out and which kinds were taken from them.
- **The guide**: in a won room its card stands beside your line where there is room, else where it covers the fewest; its arrow keeps off words as well as buttons.
- **The valley map** answers the pointer with each place's own shape (`_clickable_as_seen`), as the town does since R118.
- **An elite behind a door** has a gold frame; the tint that coloured its role's badge is gone.
- **The Library's siege line** says "the last wave's leader", which is true for every boss.

## What the test found, and is fixed

- **Night losses did not count on the screen**, since the first version of the nights. The bridge wrote its own number over a command's `id`, so whoever was burnt, lost or given up came home
  in the morning, and mending healed nobody: the fallen got up with no health, and Morrow did nothing. Commands now reach the rules as they were sent. The
  bots call the rules without the bridge, so their numbers always counted losses and healing. In an old save whoever came home by mistake stays; burning one of them again
  counts once (`L_GameLastPage.night_over`).
- **The bag of rats** could be wasted on a hunter who was at home. It now waits until there is something to send back (`_afoot`), and says why.
- **Vesh** was cut short by other things that set the hunter's clock. Every one of them goes through `_eased` now.
- **A body that stood up again** lay there after a load. `risen` keeps it standing.
- **What a holder kept** was not shown while it had no use. It is there now, dimmed, and waits.
- **The line that says why a button is shut** keeps off the other buttons, and the guide's card in a won room looks for the corner that covers the fewest of yours.

## Accepted until people have played

- The Crypt is won 8.8 points more often (margin 6.0; the limit was 8) and the lantern ends a night at 14.7 (the limit was 13.8).
- The Profane is the best god by far. Morrow, the Choir and four supplies (shriving candle, graft, writ, ink) show almost no effect with this bot.

## Left out

- More from the higher ranks of a god, armed brews at night, a choice between several gifts, a guide card for all this.
- A list of your held rooms on the crypt page.

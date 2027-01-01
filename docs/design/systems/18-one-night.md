# One night in a gate

A gate as one long night you walk, instead of a run of rooms you click through. Mehmet saw the trial of it and said
yes to all four questions below (2026-12-23), so the rest of the plan goes ahead ([05-roadmap](../05-roadmap.md)). The
gates that can be walked so far have a section each. They are nights in your own game (below), and a trial
of each stands on the title screen under Start a new game (One night in a gate),
beside the game and not in it: a ready-made
necromancer (level 9; 48 in the Abbey), four named dead, and nothing saved but how many nights were begun (`nights` in
`user://settings.json`, so the second night differs from the first). The four questions: Were
you afraid of the keys? Did you regret burning or losing someone? Was your second night different? Did you want to know
who the Warden was?

## What every gate shares, and the Crypt

- **The lantern** (0 to 100) is the one resource. A step costs 5 + 2.2 for each of your dead, half of it through rooms
  you know; a turn of a fight costs 1. Above 60 it is bright, above 25 dim, else dark: the dimmer, the faster the Warden
  comes (noise x1, 1.5, 2.4), and in the dark one more ghoul joins a fight. More light comes from burning one of your
  own (28), a body (18) or the chapel's candles (25).
- **The Warden** walks the halls from the last door towards you. His keys are heard from his side, louder and clearer
  the nearer he is; an arc at the edge of the screen shows the same. Within one room (or anywhere, while Wick is with
  you) he is on the map. When he finds you: hide (half the time), run (15 light, someone may be too slow) or push the
  nearest forward. Whoever he takes waits in the cells and can be let out. With nobody left, he locks you in.
- **Your dead**: Bram, Oda, Father Lorn and Wick. Each can do one thing nobody else can, has a wish and a friend. Give
  one up and the friend will not help you any more. Who falls in a fight gets up once, cracked; the second fall is the
  last. Bodies are raised (up to eight), burnt, or left, and those left stand again when you come back.
- **Raising is seen** (R117, `night_place.raise_up`): the lantern dips (5 light) and its light runs to the body the page names, which gathers its bones where it
  lay and falls in behind you, in 1.6 s. A great one (Black salt, or the champion of the bone ring) takes 2 s in white light, and is an elite in the
  night's fights too. Nothing waits for it: take a step and it stands in its place. More: [16](16-presentation.md).
- **Rooms** are a line or two and two or three choices; three of the eight can be fights (guard post, supper, vault),
  the rest are light, loot and what you learn. From the second night on rooms 2 to 6 change places and one passage has
  fallen in; every room can always be reached.
- **The secret**: his face (the supper), his name (the third hall), his order (the cells). Two of the three and he
  almost believes you (a fight he can lose); all three and he is relieved. Beating him with none is meant to fail.
- **Endings**: relieved, broken, home by the stair (loot is safe only there and past the last door), fallen, locked in.

## The Rat Warren

- **The water rises** one step for every six of time and noise, three steps at most. Each room lies at its own height
  (`HIGH`): one step under water it only costs light to wade (+3), two steps under nothing in it can be reached and the
  current may take the last in line (35%; not the drowned, not rats; they turn up in the pantry). The sluice lowers it by
  two, or raises it by two and drowns every rat below. The map fills up with it.
- **The Rat King does not see your light.** A dry room with rats in it tells him where you are (`hears`); without them he
  goes to where he last heard of you, then back to his chair. Water drives rats into the dry rooms, so wet is quiet and
  dear, dry is cheap and heard. "Smoke out the rats" (C) sends them next door. In the dark they come to you.
- **When he finds you**: go under water if there is some, run, throw him half your loot (he has to count it), or push.
- **The secret**: his trade (an apron in the vats), the line he read (the nailed page, a page of your own book), and
  what he says asleep (the nest, or the pantry door): tell me I can stop.
- What a choice asks for is what one of yours can do (`does`: speak, dig, bless, hear) or wishes for (`want`), not a
  name, so any party can answer it.

## The Ashen Barrow

- **The lantern cuts both ways.** Bright (above 60) the heat in the walls answers it: everyone loses 8% of their health
  each step and the Ember Knight comes straight to it, faster. Dim, nobody
  burns, and he does his rounds from fire to fire. Dark, he goes to stand at the last fire, and what sleeps under the
  mound stirs: three steps of it and it wakes, which ends the night. C covers the lantern down to 55 at once, and he
  loses sight of you.
- **You begin at 100**, so the first thing the gate asks is that you give light away. The coals, the last stone's heat
  and his woodpile fill it again, wanted or not.
- **Eight rooms in a ring** round the last fire, which can be seen from each of them. The floor cracks glow, the ground
  breathes, and both quicken as the sleeper stirs.
- **When he finds you**: run, give him your fire (it leaves you with 20), or push the nearest forward: he burns them
  as wood and thanks you.
- **The secret**: his oath (the long table), what became of the other eleven (the stones), and what sleeps there (the
  split floor, or the page on the woodpile). Two of the three and he almost believes you; with all three he rests, and
  you keep the fire. If he falls by force, the fire goes out.

## The Hollow Cathedral

- **The choir is blind and hears you raise.** The Bishop of Teeth walks with six choristers behind him towards the last
  loud thing. Raising a body is heard in every room, a fight, the bell and broken glass carry too; your feet carry
  one room, one more for every three of your dead and one more in the dark (`reach`). Nothing heard for four turns
  (`PATIENCE`) and they go home to the altar. So the thing you do in every other gate to grow strong is what calls him here.
- **Throw a candle end** (C, 8 light) and they walk to where it falls. After they lose you they are deaf to you for a moment
  (`DEAF`). You hear them by a low held note from their side, louder the nearer.
- **When he finds you**: whoever he takes is given a place in the choir stalls, and the choir has one more voice.
- **The secret**: the vow (why nobody may stop singing), the hand (a hymn book in your own handwriting), and the note the hymn
  should end on (the bell). Two of the three and he can lose a fight; all three and the hymn ends.
- **Nine rooms**, a nave with an aisle on each side. Rooms change places from the second night on, as in the others.

## The Iron Orchard

- **The paths move.** Every 2.6 of time and noise one passage closes, the one behind you if that cuts no room off
  (`_whole`: nor may a room be reachable only through hers), and at most two are closed at once; the oldest opens again.
  Roots come up in it, and the map marks it with a cross. "Cut a way" (C) opens the closed paths of the room you are in
  for 8 light, or for a stroke of the shears.
- **The Mother walks under the ground and feels feet, not light**: 0.6 + 0.21 for each of yours, a little more when it is dark. So
  a long line is dangerous here, and raising a body calls her. A blessing or a drink for the sapling makes her stand still.
- **When she finds you**: stand still (with three or more behind you somebody moves, 65%), run, say that you came to
  help (once, and only if you know something about her), or push. Whoever she takes hangs on the hanging tree.
- **The secret**: which way the thorns point (the ringed grave, or the labels on the hanging tree once you know her
  page), whose name she cut out of the book (the shed), what she still asks for (the well or the sapling). She was a
  keeper, and planted the iron to fence the graves in from your book: tell her you will water them.
- Those she calls into a fight are weighed too (`CALLED` in `game_night.gd`; without it an Iron Scarecrow of the gate's
  own strength ends the night), and the trial's party is far below the gate, so its foes keep only a share of their
  health there (`TRIAL`).

## The Throne of Ash

- **He commands the dead, and yours are dead.** The Pale Sovereign never leaves his chair. His court walks for him, two
  by two behind a staff (three knocks), finds you, and orders the strongest of yours to kneel. The pale crown over a
  head shows whom they will ask for (`mark`, by blows times health; a cracked one counts half).
- **The more of the dead you lead, the sooner they come**: 0.75 + 0.17 for each, times 1, 1.25 or 1.6 by the light.
- **When they find you**: its friend holds on to it (once a night for each friend), you say the name louder (20 light),
  you all kneel (nobody is taken; the third time you stay down), or you let it go. "Wax in its ears" (C, 8 light) sends the
  court home for a while, and a robe from the robing room makes them pass you by once.
- **Who was let go** kneels in the hall before the throne and can be pulled up there. Whoever still kneels stands
  between you and him in the last fight, two of them at most, and rises when he falls or is freed.
- **The secret**: whose name is last on the wall (the writing room), what holds him in the chair (under the throne), who
  gives the orders (the table, or the whisper in the kneeling hall). He is a prisoner: he wrote his own name in the book.
- The trial's party for this gate is stronger than the others' (`LATE` in `game_night.gd`), because its foes hit too
  hard for a hero of level 9.

## Vane Abbey

- **It has read your book.** A room you have left is written (`wrote`): stand in it again and the Hunger knows where you
  are. A room you see for the first time is blank to it. So the way in is quiet and the way back is not. In the dark it
  needs no page.
- **"Tear out this page"** (C) in place of covering the lantern, for 8 light: it loses you, and your own map loses the
  room. The fire in the warming room does that to every page at once, and gives 25 light for it.
- **It walks in the faces of those you lost** (`faces`): the last three on your Memorial, or Edmer, a brother of the
  abbey, when there are none; the trial brings three of its own. **Whoever you burn tonight it wears next**, and their
  friend walks up to it. Every face makes it a little faster (0.8 + 0.1 for each). Without any it does not walk at all.
- **When it finds you**: tell it who it is not (12 light, half the time, always once you know its face; it loses that
  face for good), run, give it something you learned (you forget it, and can learn it again where it was), or push.
- **The secret**: it has no face of its own (the wall of faces), a frightened scribe gave it a shape (his cell), and what
  every keeper of the book wanted: how do I put it down (the seven seats). A wish kept or a look over a shoulder in the
  writing room teaches whichever is missing. Ask it to give them back.
- **The trial is played late**: a level 48 necromancer with gear, and dead of level 40 (`LATE` in `game_night.gd`, which
  also says how much more of a foe there is), because nothing of this gate's fits the young one of the other trials.
- **The last room**: the Hunger stands at a kerbed well of ink, and walks round it, not through it.

## Voices in the dark

What your dead and the hunter say aloud, one short line over the head of whoever says it (`night_voices.gd`; round 7). No page,
nothing to press: it fades by itself. It keeps clear of the map, the signs under it and the story card (`night_hud._place_talk`).

- **Yours speak when something happens to them**: given to the lantern (last words, then the friend's), led off, found again,
  cracked, raised (a body's first words), left to hold a room. In between: the first time the lantern is dark, the first
  time the hunter is next door, when a room asks for what only a lost one could do ("Oda would have dug us a way"),
  and two friends talking in a quiet room. How they talk follows what they can do, so your own army has the same voices.
- **A byname speaks at the stair** (the Returned knows the way to the cells), and so does whoever remembers that one of yours is still below.
- **The hunter talks to himself**, heard from two rooms away: four lines a gate, one for each thing you have learned, so
  the more you know the more he gives away. The Hunger speaks as whoever it wears, until you know better.
- **The end page** closes with one line from someone who was there, about whoever is missing if somebody is.
- **Few**: at most one voice a step, two lines at most, two steps of quiet before anybody chats. Random nights have about 11
  in 21 steps. The next night begins with other lines. It only looks on: it uses none of the walk's rolls and is not saved.

## In your own game

- **Each gate goes by day first, then by night** (Mehmet, Dec 31; before that, from Dec 24, the night came first;
  `L_GameNights`: `S.kept`, `waits_for`, `run_open`, `open`, `next_gate`). A gate opens for runs by day at its level, once
  the keeper before it has fallen by night (the abbey by its keys). One run cleared there (`ti.clrN<gate>`) opens its
  night. Only the night fells the keeper for good: it opens the next gate, and it alone sets the gate's `ti.clr`, so its
  story page, Hard and up, curses, Sweep, raids, New Game+ and all else that counts cleared gates wait for it (the
  Warren's first run still counts, as before). The next gate of the campaign carries a lit lantern on the gates page and
  is the "Next objective": first its run, then its night. New Game+ stands every keeper up again; the runs of the cycle
  before still count for the nights. Ironman has no nights: there a run wins a gate. An older save keeps every gate it had
  cleared, and the night of a gate where one was walked, or where someone of yours holds a room or waits below.
- **Go down tonight** stands on the gate's panel beside Enter, once a run has cleared the gate. A night begins
  with any watch left and ends the day, so a day holds up to two runs and a night. However far the gate, the last watch is
  enough for the way down. It pays about what two runs would.
- **Up to four of your army go** (`night_pick.gd`). What each can do follows its role: vanguards speak, strikers dig,
  menders bless, the rest hear, and so do rats and hounds. Bonded pairs are friends, the others are paired two by two;
  one of them carries the gate's wish.
- **Foes are as strong as you are** when you come down (`L_GameNights.grown`): the trial's foes, times how your party's
  blows and health compare with the trial's party. So the Crypt is still a night on day 100, and whoever you burn you
  miss in the next fight. What that does not see (gear, skills, tired legs) is in `RISE`, `WEAK` and `NEVER`.
- **The hunter who has never lost is no fight for strength** (your own game only): several times the health of the one who doubts,
  and after a while every turn makes his blows a fifth harder (`RAGE`; from turn 9 in the old fights, from round 6 where every fighter has
  its turn, `RAGE_AT`); the log says so once. Leave, or learn. Where every fighter has its turn (R117) his health
  shrinks, the more the longer the fight was; for it he **strikes more than once a round**, each strike a turn of its own in the row, and his rage
  counts faster, while his blows start no heavier. What returns to him from his own blow (thorns and the like) counts at most the health the
  struck one had left. It is the same fight in far fewer presses, for now easier at
  levels 20 to 49 on purpose; all numbers: [04-balance](../04-balance.md).
- **Home**: a point of loot is worth 0.065 gold times your level squared (`WORTH`, soft after the gold cap), as the pay of runs grows; a night that settles the hunter
  pays three tenths of a level (`DAY_XP`) and three of his drops. Fights teach at once. Whoever was burnt or broken is gone for good and on the Memorial
  (until R119 they came home by mistake: [R119](../rounds/R119-days-feed-nights.md)).
  Gear dropped in the fights you win comes home with the loot; what your bag has no room for waits in town ([05](05-loot-and-gear.md)).
- **A room won by night counts as one won by day** for titles, bonds and the orders of the day (`_deeds`), and the god who
  asks for no losses counts whom you burnt or left. Only records of speed leave nights out: they have fewer turns.
- **A room can be held** (`hold`, `can_hold`, `post`, `relieve`): leave one of yours in a quiet room (from its card) and no
  hunter comes in, next time they have something ready for you (below), you can climb out of it with your loot, another night can begin there (the page to choose who goes),
  and it sends up 3 points of loot in gold every dawn (`HOLD_PAY`). Two rooms a gate, not the way in, the cells or the last door.
  Whoever holds one is not in your army (`S.hold`). A night that ends badly costs one of them, who goes to the cells.
  Nobody can be posted while the hunter stands in the room, and he goes round held rooms on his way back to his door.
- **Those who are away are still yours** (`L_GameNights.away`): a bond holds while one of the two is below, nobody new
  gets their name, and a save checks them like the rest of the army (`away_in`, `away_out`).
- **Bynames** (`EPI`): the Sentry (held a room three days), the Returned (came back from the cells), the Cracked (fell
  and got up), the Witness (saw the hunter relieved), the Constant (three nights). The first one stays. They carry half
  their own light, and burn for 12 more: dearer to keep, harder to give up.
- **Raised below, unnamed until morning**: they get a name at home. Who does not fit in the crypt goes to the Reserve.
- **Loot is not free**: where taking something starts a fight (`grab`), running from that fight leaves it behind.
- **Left below** (`S.below`, by gate): who was taken, and everyone with you when you fall or are locked in. They wait in
  the cells of that gate and can be let out on another night there.
- **Saved after every step** (the day does not end when such a save is opened, though its watches are spent; `S.night`; the walk is `night_rules.gd keep()` as text), so closing the game changes
  nothing: Continue stands you where you were, and a fight begun starts again. Who fell still lies, who was raised or burnt is gone, and who let you by
  still stands (`fell`: the rooms fought out, and the kinds taken from each). A body you left that stood up again stands (`risen`).

## What you carry down

Mehmet (2026-12-24): "if you gain only gold or xp from them it means that they are useless", with Path of Exile as the example:
there each kind of side content drops something of its own, which goes into the next map. Here the night is the map. Every activity of
the day gives one thing nothing else gives (`L_GamePack.THINGS`, by the counts the game keeps anyway: `BY`), one a day, three of a kind
at most (`S.pack`). Up to three go down with you, picked as pictures on the page to choose who goes; the night uses them up.
Only in your own game.

| Thing | From | What it does for one night |
|---|---|---|
| Tower coal | a warden of the Hell Tower | the lantern goes out once and lights again at 60 |
| Rift thread | a depth of the Rift | climb out with the loot from any room, even with the hunter there |
| Trial page | a Weekly Trial at par | one of the hunter's three secrets from the start |
| Pit chain | a bout won | the first to fall gets up unhurt |
| Thief's picks | crypt robbers driven out | the first to be taken slips free |
| Village tallow | a favor | a step costs a third less |
| Siege powder | a siege held | the first foes (not the hunter) at half health |
| Scout's map | an expedition won | every room on the map, with what is in it |
| Buyer's list | a bounty or commission | loot x1.5, one more foe in every fight |
| Rival's robe | the rival beaten | the hunter's first find is none |
| Grave earth | an old graveyard or battlefield | a fifth goes down; foes are weighed on the first four |
| Apprentice's rope | an apprentice's task | fall, and those who walk with you get home |
| Black salt | a gate on Hard and up, or cursed | the first body raised is an elite, and stays one |

What lasts is a keepsake: each hunter leaves one, and the Tower, the Rift, the Pit and the Trials have one each ([04-army](04-army.md)).

The walk holds them in `pack` and says what one did through `used`. What works in every gate works through `light`, `loot` and `caught`
setting themselves (`_set_light` and so on), so a gate's own file needs nothing new for them; `_passed` is how its hunter goes by.
Ten nights a plan (2026-12-24, `"pack"` in the bot): the list, thread and robe together bring 18 to 52% more gold to a thief in three gates,
and cost more falls in the Crypt (3 of 10 against 1). The list's extra foe is never the kind that goes for you first: two Nave
Stalkers end a young hero in one turn.

## What the day brings

Since R119 ([spec](../rounds/R119-days-feed-nights.md)). Three more things come from the day, each with a choice in the night. Nothing in them is rolled.

**A supply from each gate's run** (`SUPPLY`): one for a run cleared by day, at any difficulty, one a day. It works in **any** gate. You keep **one** of each.
A swept run and a won night bring none. They share the three places with the things above.

| Gate | Supply | Used | What it does |
|---|---|---|---|
| Rat Warren | Bag of rats | pressed (Z) | the hunter goes back to his own door and loses your trail; he sets out again at once. Not while he is at home with no trail to follow |
| Sunken Crypt | Crypt bolt | pressed (X), 10 light | everyone heals .4 (mana .6), he is back at his door, loses your trail and waits a while |
| Ashen Barrow | Barrow pitch | by itself | the first body you burn gives 40 light, not 18 |
| Hollow Cathedral | Shriving candle | by itself | give up one of yours, and their friend still helps you |
| Iron Orchard | Iron graft | by itself | the first body you raise can do the first of speak, dig, bless and hear that nobody with you can |
| Throne of Ash | Pale writ | by itself | run from one fight and nobody is taken; not from the hunter |
| Vane Abbey | Wet ink | pressed (V) | this room is as it was before you chose in it |

The pressed ones work with nothing and nobody before you, and not at the stair or the last door (`can_use`, `use_now`). The ink does nothing in side rooms, held rooms, rooms you
fought in or the rival emptied, under deep water, or where a choice changed the room's look for good (`SET`). In the Abbey nobody can be sent home while the Hunger has no face left.

**Who holds a room has something ready** (`can_ask`, `ask`, `_gift`): *Take what {n} kept*, once a night in each gate, in whichever held room you ask. Only from one who
has held it since before tonight. While it would do nothing it is dimmed, and waits for later tonight.

| Gate | What they kept |
|---|---|
| Rat Warren | the water falls one step |
| Sunken Crypt | a lamp: 20 light |
| Ashen Barrow | wet cloaks: five bright walks do not burn |
| Hollow Cathedral | candle ends: the choir goes home and is deaf for 6 |
| Iron Orchard | two strokes of the shears |
| Throne of Ash | a court robe: the court passes you by once |
| Vane Abbey | the pages about you: it can read no room, and you keep your map |

**Your god goes down with you** (`GODS`, `S.night.god`), from the first rank of devotion, and takes no place. What holds is the god you had when the night began.

| God | For one night |
|---|---|
| Morrow | each body you burn makes the first cracked one in line whole |
| Vesh | pressed (B), once: the hunter freezes where he stands (8 of time and noise), and nothing cuts it short |
| Ulm | a body you leave stays down, and everyone heals a tenth |
| The Choir | whoever you lose tonight still does what they could do |
| The Profane | the first of your own you burn fills the lantern, later ones give ordinary light; never one raised tonight |

**Its signs.** Every daytime button that earns something for the night wears its small sign, gold if it would come now and dim if not (`L_GamePack.brings`). On the gate's panel the
run shows its supply, the night your god and a stair if somebody has something ready. The page to choose who goes has them in a first row, *Tonight*. In the night the god stands
first, in a ring; what waits for your word has a plate with its key and is dim when it cannot be used (`night_hud._thing`).

`"off":["gifts"]` in the bots plays without all of this. Ironman and the trials on the title have none of it.

## Side rooms

Mehmet (2026-12-24), asked whether a longer map with other content in it is good, and answered "a little, as rooms off the way": "Yeah go with that way".
From the second night on (from the first one in every gate but the Warren) two or three rooms branch off the way, so a night has 11 or 12. The way
to the last door is as long as it was; a look into one costs the light there and back, and light does not last for all of them. They are other ones every
night (`scripts/night_sides.gd`, dealt from the night's seed with dice of their own, so that the rest falls as before). Only a room with a wall to
spare (`nooks`) has one. Their sign is seen from the door, so you know what you walk to.

| Room | From | What it offers |
|---|---|---|
| The tear | the Rift | come out in a room you have not seen; or fight for a Rift thread |
| The bone ring | the Bone Pit | beat a champion that rises as an elite; or bet your loot on a harder one |
| The hiding place | villages | 20 light for a village's thanks and tallow; or 30 light and its anger |
| The chained brazier | the Hell Tower | 35 light for 15% of everyone's health; or fight for Tower coal |
| The oath stone | the Trials | win the next fight with nobody down and learn one thing about the hunter |
| The unmarked grave | digs | time for one body (two with one who digs) and Grave earth |
| The siege camp | sieges | fight, and the next siege has 20% less health; or take the powder, loudly |
| The hungry altar | Hard and cursed gates | a quarter of everyone's health for Black salt; or the last in line, and the hunter forgets you |

**What you carry calls them.** A Pit chain in your pack makes sure that the bone ring is there tonight (`KINDS`), as a scarab does in Path of Exile;
so you choose without another row to choose from, and the page says it when you point at the thing. What you come by below serves the same night
(`give`, `found`) and goes home with you if it did not. `deed` is what the world above feels of it (`L_GameNights.deed`).
Nobody can hold a side room: it is not there tomorrow. The rival does not go into them.
Look at them with `--shot=PNG --at=night --gate=G --nights=1 --sides=tear,ring,camp --steps=J9` (J9 to J11).
Bots (2026-12-24, 16 nights a plan in three gates, with and without): no clear difference in how nights end, but they went into few of them.

## The rival's race

- **Some nights your rival goes down too** (`game_race.gd who`): once you have met them, from your second night in a gate
  on, two days in three. The page to choose who goes shows their face, and the room you last saw a sign of them in. Only in your own
  game, not in the trials.
- **They walk as your time passes** (`night_race.gd`): a step, a choice or a covered lantern is one, a turn of a fight a third. They begin
  as far from you as can be, need three to empty a room (`WORK`), take three rooms at most and climb out. Each gate has
  three or four rooms they want (`ROOMS`); where you rest, drink light or turn a wheel they leave alone, and a room one of yours holds
  they cannot pass.
- **What they leave is seen before it is read**: pale steps in the dust from room to room, a pale skull candle, chests open and the gold gone,
  pages on the floor, a bare frame or nail. Who stood there lies there: one walks with them now, one is left for you to raise or
  burn. In the next room you see their lantern, on the map a pale dot; a small cross marks a room you found emptied.
- **The secret**: the first thing they learn in a night they tear out and carry (`took`), so you cannot learn it there.
  What they only read lies open, and you learn it for nothing. Two of three things still make the hunter doubt.
- **Face to face**: fight two of their dead for the sack and the page, buy the page back for half your loot, shout (the
  hunter comes, they run and drop half), or let them pass. The rival never fights here: that is `game_rival_trials.gd`.
- **Over many nights** they remember what they learned in a gate (`S.race`). Knowing all their rooms can teach, they go behind the last
  door and halve the hoard (`HOARD`), then begin again. Settle the hunter first and they begin again too.
- `dev/race_probe.gd` counts how far they get. 40 nights a gate of any choice at all (2026-12-23): they empty about two rooms and you
  find nearly all of them, you meet in half to three quarters of nights, and in six of ten they get away with something torn out.
- In whole campaigns they make a night no harder ([04-balance](../04-balance.md), 4.2): they take loot and a page, not the night.

## Where it lives

| File | What |
|---|---|
| `scripts/night_rules.gd` | The walk's rules every gate shares; `night_rules_crypt.gd`, `night_rules_warren.gd` and so on extend it with their rooms, words and hunter. Draws and fights nothing: `fight` holds the fight to be fought, `fixes` what the game's side must do to someone |
| `game/game_night.gd` (`L_GameNight`) | The game's side: the ready-made party and the real fights, by the command `{cmd: "night", do: begin, join, fight, flee, rest, mend, gone, end}`. While it is on, `roomWon`, `defeat` and `flee` end in `over()`: no gold, XP, history or saves. `end()` gives the play log back as it was, with one record of this night added (`plogNight` and `night_*` in `game_playlog.gd`, [12](12-climbs-and-modes.md)); a night does not count as a run there |
| `game/game_nights.gd` (`L_GameNights`) | A night in your own game: who may go, foes and pay by your strength, who stays below; commands `roster, go, keep, finish` |
| `scripts/night_voices.gd` | Voices in the dark: every line, who says it and when; `hear` after a step, `last` for the end page |
| `scripts/night_small.gd` | Linnet, in your own nights: up to three times she stands by the door toward a secret not learned yet; only looks on, own dice, nothing saved ([15-story](15-story.md)) |
| `game/game_race.gd` (`L_GameRace`), `scripts/night_race.gd`, `scripts/night_rival.gd` | The rival's race: which nights and what is remembered; their walk; how it looks |
| `scripts/night_pick.gd` | The page to choose who goes, and what goes with them |
| `game/game_pack.gd` (`L_GamePack`) | What you carry down: what there is, where it comes from, how many you have; each gate's supply, the gods' rules, and what a button of the day brings (`brings`) |
| `scripts/night_sides.gd` | The side rooms: which there are, their words and what comes of a choice, the same in every gate |
| `scripts/night_place.gd` | The place in 3D: rooms and passages from our own wall and floor pieces, one lantern, everybody who walks; `night_crypt.gd`, `night_warren.gd` and so on extend it with their plan and rooms |
| `dev/roomcheck.gd` | Part of the night smoke: in six nights of every gate no room touches another, every door is reached on flat floor, and what stands in a corner stands in the room |
| `scripts/night_hud.gd` | The signs over it: ways out, lantern, map, party cards, story and choices, the end |
| `scripts/night.gd` | Leads the night: presses, sounds, and the hand-over to `main.gd` for fights. Each fight stands in a room dressed by the one you are in, so a night's fights do not all look alike. The walk is without music, the fights have theirs |

**How a room is built.** The rules know only rooms and doors; the place decides the rest, so a new shape changes no night.
Each gate's file says for each kind of room: `shapes` (rows of bays: `#` floor, `.` none, `c` a cut corner, `^` a step up, `v` a
drop, `C` a cut corner in a drop, `P` a pillar), `tall`, `walls`, `paves` (models and shares), `pit` (what fills a drop: water, ink, fire),
`clutter` (stands along the walls of the larger rooms), and `arch`, the gate's own doorway. `lay()` lays them on the night's plan: `longer` draws the plan
out so that they fit, what would touch another room is left off, and the bays on the way to a door are always flat floor. The
`_room_...` functions still place things as if a room were five bays by three; `put()` moves them to the walls and corners the
room has (`puts` where that is not enough). A body stands on the floor under it: its `ground` (`model.gd`) is that floor's
height, on a dais or a stair too. The camera stands nearer in a small room and farther in a large one.
To look at them: a step `J5` stands you in room 5 at once, and `--bare` leaves out what is written over the place.

Options can be changed during a night; the walk goes on as it was. Keys: 1 to 9 for the choice or the way out with that number (in a room you hold, the ways out are numbered after its one choice), arrows or WASD to walk that way, C covers the lantern, Z, X, V and B use the
bag of rats, the Crypt bolt, the Wet ink and Vesh's hour, E climbs out at the stair, H goes home from the last page, Space or a click hurries a walk, the wheel comes closer, the right button dragged turns
the view (the ways out and the arrow keys turn with it; the walls the camera looks over are not drawn), N another night, Esc options.

## Testing it

```
python3 godot/dev/tests_par.py "One night"                                   # its rules (tests/one_night.gd)
godot --headless --path godot -- --smoke --night=6 [--seed=S] [--gate=G] [--lang=tr]    # whole nights through the buttons on the screen
godot --headless --path godot -- --smoke --night=6 --own                      # the same in saved games, closed and opened again on the way
godot --headless --path godot -s res://dev/night_bot.gd -- '{"n":20,"nights":1,"gate":0}'   # how nights end and what fights cost
godot --headless --path godot -s res://dev/race_probe.gd -- 40                  # how far the rival gets
python3 godot/dev/bots_par.py OUT '{"days":100,"modes":["full"],"nights":"fair"}' 7700 4 && python3 godot/dev/nights_sum.py OUT   # campaigns won by night (dev/night_walker.gd walks them, learning as it goes)
python3 godot/dev/duels_par.py '{"trials":1,"kinds":["night"]}' OUT/*.saves    # the night's fights alone, from bot saves
xvfb-run -a godot --path godot --rendering-driver opengl3 -- --shot=a.png --at=night --steps=W1,C1,W2 [--gate=0] [--lang=tr] [--own=day26 --rival]
```

A step `Sname` saves a picture on the way, as `a-name.png`. In town, `--do=tab:tower;snap:one;tab:rift` does the same.

What a choice costs or brings is a sign, not a sentence (`scripts/night_signs.gd`): "Two foes. Loud." is drawn as crossed
blades with a 2 and a bell, and only the words no sign can say stay. A new line may use those sentences (`SAID`) as they are;
its Turkish needs as many sentences, in the same order (tests/night_voices.gd checks it).

**Whole campaigns are measured in [04-balance](../04-balance.md), 4.2 (round 8).** What follows is older: single nights, before round 8 weighed them.

The bot, 20 to 25 nights a plan (2026-12-23): doing what your dead ask for relieves him in 90% of nights; learning two
things wins 40%; fighting everything never works; robbing the Crypt and leaving works 70% of the time. A won guard post
takes 3.7 turns, the supper 5.8, the vault 7.4, the shaken Warden 8.9. In the Warren, 12 nights a plan: 83% by the story, 75% with two
things, never by force, robbing it always works; the gutter takes 2.8 turns, the hoard 5.1, the shaken King 9. In the
Barrow, 40 and 30 nights: 95% by the story, 67% with two things, never by force, robbing it nine times of ten; wandering
about without a plan ends badly in 9 of 24, half of those because it woke. The coals take 4.8 turns, the mounds 7 to 8,
the shaken Knight 9.4.
In the Cathedral, 14 nights a plan: 13 won by the story, 5 with two things, never by force, robbing it always works; the
porch takes 4.8 turns, the reliquary 7.1, the shaken Bishop 8.2.

In the Orchard, 20 nights a plan on the trial's party: all by the story, 90% with two things, never by force, robbing it always works;
the soldiers in the row take 4.7 turns, the press 7.3, the shaken Mother 9. On day 101 (12 nights) the story and robbing it always work,
force never; a won night brings about 4,400 gold. The bot knows where to ask; a player does not.

At the Throne, 20 nights a plan on the trial's party: all by the story, 65% with two things, 3 of 20 by force, robbing it always
works; the queue takes 4 turns, the table 5, the shaken Sovereign 10.6. On day 101 (12 nights) the same, but never by force; a
won night brings about 4,400 gold.

In the Abbey, 24 nights a plan on its own trial: always by the story, 30% with two things, never by force, robbing it works 88% of the
time; the porch takes 5 turns, the library 8.8, the shaken Hunger 9.2. In saved games (10 nights) the story wins 7 on day 26 and 10 on
day 101, force never; a won night brings about 1,500 and 5,100 gold. Neither save has the Abbey's keys, so the bot and the smoke run open it.

Measured while a night still paid what three runs do (now two): in saved games (`"save":"day26"` or `"day101"`, 12 nights a plan): by the story the Warren is won 12 and 11 times of 12, the
Crypt 7 and 9; by force the Warren 5 and 11, the Crypt 0 and 2. A won night brings about 1,600 gold on day 26 and 3,600
to 4,000 on day 101, against 2,900 and 4,700 for a day of three runs in the deepest gate. The
Cathedral by the story (10 nights each): won 10 on day 26 and 9 on day 101, for about 1,900 and 4,100 gold; by force never.
The Barrow, 14 and 8 nights with two things known: won 12 and 8.

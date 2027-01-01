# R120. The valley

**Status** (2027-01-01): **built** (#347, version 2027.1.5), as written here. It is only looks: no rule, number, random roll or save field is new.

**Goal.** The valley fades into mist instead of ending at a cut edge. Each gate is known by its shape, and looks broken once its keeper has fallen by night.

## 1. The mist (`scripts/valley_mist.gd`)

One mesh, one draw, a shader of its own. The drifting puffs that hung over the map are gone.

- **The collar** lies on the outer cells of the land's own grid, begins at x 9.4 and z 8.4, is solid at the cut edge (x 11.1, z 9.6) and thins out to the background
  14 units further. No place lies in it.
- **The river's two ends** are solid mist within 0.6 and clear of it by 1.6, so the water runs into it and the siege camp beside one of them stays clear.
- **Two sheets** hang over it at 0.5 and 1.2. Each begins further out the higher it hangs, so that none comes before a place even in the flattest view.
  Low graphics have the collar alone, standing still.
- **Its colour** is made each frame from the sun, the ambient light and the background (`air`), so it follows the hours and the weather, and lightning. It is held off clear blue and white.
- **The scene's fog lies on it** as on the land, unlike the fog round a fight: in foggy weather the land would stand out pale against it otherwise.
- **Places not found yet** are patches of the same mist, thinning to nothing at the rim (`soft`).
- **Low plants and stones** where it lies thick are taken away again, or they would stand sharp on top of it (`world._clear_of_mist`).

## 2. Seven landmarks (`dev/blender/landmarks.py`)

One rule for all: **while the keeper stands, the gate's own light burns in it; once he has fallen the light is out and it is broken.** They stand where the arch over each gate stood
(`gate_arch`, deleted).

| Gate | What stands there | Once its keeper fell |
|---|---|---|
| Rat Warren | a tannery: a crooked brick chimney over a low drain with tallow light and rats' eyes, hides on frames, smoke | the chimney snapped and lying across the drain, the grate off, the frames empty |
| Sunken Crypt | a family vault going down by one corner in its own square pool, a pale lamp behind the bars | the pool drained to mud, the roof stove in, the door open with his ring of keys on it |
| Ashen Barrow | a low burnt mound split at the crown, embers in the seams, in a ring of eleven stones and one gap | the crown gone down into itself under ash, the seams black |
| Hollow Cathedral | two gable ends with the church between them gone, pinnacles like teeth, candles in the round window; the front middle one is snapped short, as it cut the window behind in two | the front gable down, its window on the grass |
| Iron Orchard | three small clipped iron trees on crutches behind spikes, fruit like dull coals | the fruit dropped and dark, a trunk split, one living shoot |
| Throne of Ash | a stone chair far too high in the back, chained to four posts, pale gold on the seat | the top of the back slid down the steps, ash in drifts |
| Vane Abbey | a leaning stair tower bound in one great chain, pages falling from its one bone-white window | the tower broken and dark, the chain in a heap |

- **Fallen or not** is `fell` in `L_Living.place`: the keeper has fallen by night (`L_GameNights.kept`). In the Rat Warren a cleared day run is not enough. Ironman has no nights, so there a won run
  counts. New Game+ stands them all up again. The banner still goes by the cleared gate.
- **The models**: `own/lm_NAME` and `own/lm_NAME_fallen`, 14 in all, four units to one of the map's. At most 1.2 wide on the map. `landmarks.py` stops if one is over its limits (3,500 triangles
  and two surfaces standing, 3,000 and one fallen).
- **The glow** of three is raised where they are placed, as dark red is lost beside lit stone and bark: Barrow 1.5, Cathedral 1.25, Orchard 2.4 (`world._landmark`).
- **The Abbey's light** is bone-white on the map, not green: green there means yours.
- **Around them**: the land is level under each, the selection ring is wider and goes round both road's end and landmark, and a tall one's name hangs at 2.05 instead of 1.3.

## 3. Fixed along the way

- **The woods moved** the second time the valley was drawn. Building the land throws dice of its own; where they stood after it is kept now (`_lands.dice`). An old fault.

## 4. What it costs

Day 101, noon, 1600x900. Measured in the test, before its fixes below.

| | Draws before | now | Triangles before | now | Lights before | now |
|---|---|---|---|---|---|---|
| High | 1,116 | 1,106 | 307,562 | 313,352 | 26 | 20 |
| Medium | 1,112 | 1,102 | 242,709 | 251,642 | 7 | 7 |
| Low | 924 | 918 | 161,450 | 168,175 | 3 | 3 |

A frame took 2.7% longer than on `main` on High, 2.2% on Medium and 2.6% on Low. That the limit of 5% holds is **not proven**: another game was running, and the same build swung between 6.4 and
9.9 ms. To be measured again on a quiet PC ([05](../05-roadmap.md)).

## What the test found

**Good**: no cut edge at any hour, in any weather or on any preset. Of 1,920 clicks on the gates' bodies 1,869 open the right one (1,864 on `main`). The controller reaches all seven. A landmark changes after
its night without a restart. Opening the map leaves the save as it was, and nothing is left behind in memory.

**Found, and fixed in this round**:

- In turned views the name of a tall landmark opened its neighbour.
- The rear of your party touched three of the landmarks.
- On Low at night the Warren was almost dark with its keeper standing, and which gates kept their lamp was left to chance.
- Older than this round: *Go down tonight* wrapped to four lines when Sweep stood beside it.

**Not tested**: whether somebody who has never seen the models can name the gates by them, Ironman and New Game+ on the screen, a weak PC, a real controller.

## Left out

- Place names on Low are hard to read, an old fault: they are drawn in the 3D picture, which Low draws at 67%. First item of the next UI round ([05](../05-roadmap.md)).
- One fallen look for each gate, not one for each way he can fall: the save keeps only that he did.
- A scene when a landmark breaks, mist in the town, sounds, landmarks on the gates page.

# Translated from src/game-faith-story.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameFaithStory
extends RefCounted

static var OSSIFIED = null
static var MARROW = null
static var MEND_REVIVE = null
static var OVERFLOW_MANA = null
static var BLOOD_OATH = null
static var GRAVECALLER = null
static var POCKETS = null
static var KEEN_TRO = null
static var KEEN_DROP = null
static var INSIGHT = null
static var BARBS = null
static var FEAST_CAP = null
static var CLEAR_MIND = null
static var FRUGAL = null
static var SENSE_SALT = null
static var DEEP_WELL = null
static var DEEP_REGEN = null
static var IRON_WILL = null
static var IRON_BASE = null
static var IRON_LOW = null
static var BLOODLET = null
static var RENDING = null
static var MOON_LOW = null
static var MOON_HIGH = null
static var SOUL_REAP_HEAL = null
static var SOUL_REAP_MANA = null
static var SKILL_MODS = null
static var CMDS = null
static var SB_TAKE = null
static var GUARD = null
static var TETHER = null
static var TETHER_TXT = null
static var STORY = null
static var STORY_BY = null
static var ACTS = null
static var LORE_PAGES = null
static var PAGE_CHANCE = null
# Levels between torn pages: page i waits for level 2 + PAGE_STEP*i (3 before the depth round, which put
# the twentieth page, the abbey's deep key, at level 59: out of reach in a first 100 days).
static var PAGE_STEP = null
static var BOSS_LINES = null
static var BOND_ROOMS = null
static var BOND_ATK = null
static var BOND_VENGE = null
static var BOND_GRIEF = null
static var CHAIN_DAYS = null
static var CHAIN_BACK = null
static var CHAIN_EV = null
static var CHAIN_IDS = null
static var CHAIN_NEXT = null
static var MAUS_MAX = null
static var MAUS_K = null
static var MAUS_COST = null
static var bondsRoom = L_GameFaithStory.bondsRoom__f

static func _top():
	OSSIFIED = 0.08
	MARROW = 1.5
	MEND_REVIVE = 0.3
	OVERFLOW_MANA = 5.0
	BLOOD_OATH = 0.1
	GRAVECALLER = 2.0
	POCKETS = 1.5
	KEEN_TRO = 0.15
	KEEN_DROP = 1.1
	INSIGHT = 1.25
	BARBS = 0.15
	FEAST_CAP = 0.3
	CLEAR_MIND = 0.1
	FRUGAL = 0.5
	SENSE_SALT = 30.0
	DEEP_WELL = 0.85
	DEEP_REGEN = 1.0
	IRON_WILL = 0.85
	IRON_BASE = 0.95
	IRON_LOW = 0.5
	BLOODLET = 0.15
	RENDING = 10.0
	MOON_LOW = 0.5
	MOON_HIGH = 1.25
	SOUL_REAP_HEAL = 0.25
	SOUL_REAP_MANA = 10.0
	SKILL_MODS = {"spear": {"a": ["Impaler", "Pierces all foe armor."], "b": ["Splinter", "Also hits another foe for 50%."]}, "bonearmor": {"a": ["Ossified", (("Every room starts with a Ward worth " + J.s(J.m_round((J.n(OSSIFIED) * 100.0)))) + "% of your max HP.")], "b": ["Marrow Ward", (("Bone Ward grants " + J.s(J.m_round(((J.n(MARROW) - 1.0) * 100.0)))) + "% more ward.")]}, "mend": {"a": ["Deep Mending", "Also pulls your strongest downed minion back up at 30% of its HP."], "b": ["Shared Flesh", "Also heals you for 15% of your max HP."]}, "blast": {"a": ["Bigger Bang", "Deals 30% more damage and Sunders every foe it hits for 2 turns."], "b": ["Grave Gas", "Also poisons and Blights every foe it hits."]}, "soulwell": {"a": ["Overflow", "Every Soul you harvest restores 5 mana."], "b": ["Thrift", "Soul Siphon costs 6 mana instead of 8."]}, "curse": {"a": ["Lingering", "Lasts 5 turns."], "b": ["Spreading", "Curses every foe, at 80% strength."]}, "gravepact": {"a": ["Blood Oath", "Every minion gains +10% crit chance; strikers crit 35% of the time."], "b": ["Bone Shell", "Your minions take 10% less damage."]}, "chill": {"a": ["Deep Freeze", "Bosses resist 20% less often."], "b": ["Shatter", "Frozen foes take 25% more damage."]}, "edge": {"a": ["Rending", (("Strike has +" + J.s(RENDING)) + "% crit chance, and its crits Sunder the target for 2 turns.")], "b": ["Bloodletting", (("Strike heals you for 10% of its damage and makes the target Bleed for " + J.s(J.m_round((J.n(BLOODLET) * 100.0)))) + "% of it for 2 turns.")]}, "frenzy": {"a": ["Bloodlust", "Lasts 2 turns longer."], "b": ["Unholy Vigor", "Also heals each minion for 15% of its HP."]}, "mastery": {"a": ["Gravecaller", "Raised minions rise 2 levels higher, never past your level + 2."], "b": ["Thrifty Rites", "Raising costs 25% less mana."]}, "reap": {"a": ["Harvest Moon", (((("Doubles below " + J.s(J.m_round((J.n(MOON_LOW) * 100.0)))) + "% HP instead of 35%, and above that deals ") + J.s(J.m_round(((J.n(MOON_HIGH) - 1.0) * 100.0)))) + "% more.")], "b": ["Soul Reap", (((("Reap heals you for " + J.s(J.m_round((J.n(SOUL_REAP_HEAL) * 100.0)))) + "% of its damage, and a kill with it refunds ") + J.s(SOUL_REAP_MANA)) + " mana.")]}, "robber": {"a": ["Deep Pockets", "Elites and bosses drop 50% more gold."], "b": ["Keen Eye", "Foes drop trophies more often, 75% instead of 60%, and gear 10% more often."]}, "scholar": {"a": ["Insight", "Elites and bosses give 25% more XP."], "b": ["Field Notes", "Every second kill counts twice toward studying and mastering its kind."]}, "calcify": {"a": ["Petrified", "Enemy crits cannot crit you: they land as plain hits and open no wound."], "b": ["Barbed Hide", "Foes that hit you take 15% of the blow back."]}, "sanguine": {"a": ["Blood Feast", "Healing past your max HP becomes Ward, up to 30% of your max HP."], "b": ["Clear Mind", "Healing you receive also restores mana worth 10% of it."]}, "thrift": {"a": ["Frugal Rites", "A failed raise refunds half its mana."], "b": ["Grave Sense", "Grave Salts add 30% to a raise instead of 20%."]}, "lance": {"a": ["Shatterpoint", (("A frozen target takes the lance at x" + J.s(L_GameData.LANCE_SHATTER)) + ".")], "b": ["Rime Spread", "Also freezes one foe beside it (not a boss)."]}, "pest": {"a": ["Contagion", "A foe that dies with two or more wounds passes one to another foe."], "b": ["Virulence", "The wounds on your foes can crit, at your Strike's crit chance."]}, "deathless": {"a": ["Deep Well", (("Active skills cost 15% less mana, and you regain " + J.s(DEEP_REGEN)) + " more mana every turn in battle.")], "b": ["Iron Will", (((((("You take " + J.s(J.m_round(((1.0 - J.n(IRON_BASE)) * 100.0)))) + "% less damage, and ") + J.s(J.m_round(((1.0 - J.n(IRON_WILL)) * 100.0)))) + "% less below ") + J.s(J.m_round((J.n(IRON_LOW) * 100.0)))) + "% HP.")]}}
	CMDS = J.data("game_faith_story", "CMDS")
	SB_TAKE = 1.5
	GUARD = {"name": "Guard", "desc": (("Costs your turn. Until your next turn, the first foe blow that would kill you, boss moves included, is taken by a vanguard in your front row at " + J.s(J.m_round((J.n(SB_TAKE) * 100.0)))) + "% of its damage. It may fall to it.")}
	TETHER = 0.5
	TETHER_TXT = (("While a minion of yours stands in the front row, no single foe blow takes more than " + J.s(J.m_round((J.n(TETHER) * 100.0)))) + "% of your max HP: the sturdiest front-row minion takes the rest. Bleeding, burns and other damage over time are not blows.")
	var _f1 = func():
		return J.ge(L_GamePlayer.T_("raised"), 1.0)
	var _f2 = func():
		return J.ge(L_GamePlayer.T_("deaths"), 1.0)
	var _f3 = func():
		return J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 5.0)
	var _f4 = func():
		return J.ge(L_GamePlayer.T_("evolved"), 1.0)
	var _f5 = func():
		var _t6 = L_GamePhasesTown.townOpen()
		return (L_GamePhasesTown.anyClear() if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else _t6)
	var _f7 = func():
		return J.ge(L_GamePlayer.T_("cursed"), 1.0)
	var _f8 = func():
		return J.eq(L_GamePantheon.faithOf(), "hon")
	var _f9 = func():
		return J.eq(L_GamePantheon.faithOf(), "dis")
	var _f10 = func():
		return (J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) >= 5.0)
	var _f11 = func():
		return L_GamePhasesTown.towerOpen()
	var _f12 = func():
		return J.gt(L_GamePlayer.T_("heat1"), 0.0)
	var _f13 = func():
		return J.ge(L_GamePlayer.T_("elder"), 1.0)
	var _f14 = func():
		return J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), L_GamePhasesTown.ULT_LV)
	var _f15 = func():
		return L_GamePantheon.blessed("hon")
	var _f16 = func():
		return L_GamePantheon.blessed("dis")
	var _f17 = func():
		var _f18 = func(_B = null, i = null):
			return J.gt(L_GamePlayer.T_(("secret_" + J.s(i))), 0.0)
		return J.mc_some(L_GameData.SECRET, _f18)
	var _f19 = func():
		var _f20 = func(_D_ = null, i_1 = null):
			return J.gt(L_GamePlayer.T_(("nm" + J.s(i_1))), 0.0)
		return J.mc_some(L_GameData.DUNGEONS, _f20)
	var _f21 = func():
		return J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 50.0)
	var _f22 = func():
		var _f23 = func(_B_1 = null, i_2 = null):
			return J.gt(L_GamePlayer.T_(("secret_" + J.s(i_2))), 0.0)
		return J.mc_every(L_GameData.SECRET, _f23)
	var _f24 = func():
		return J.ge(J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best"), 110.0)
	var _f25 = func():
		return J.ge(J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best"), 150.0)
	var _f26 = func():
		return J.ge(J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best"), 200.0)
	var _f27 = func():
		return J.ge(((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")) if J.t((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))) else 0.0), 2.0)
	var _f28 = func():
		return J.ge(((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")) if J.t((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))) else 0.0), 3.0)
	var _f29 = func():
		return J.ge(((L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages")) if J.t((L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages"))) else 0.0), L_GameAbbey.ABBEY_PAGES)
	var _f30 = func():
		var _f31 = func(m = null):
			return L_GameSkillsMarket.hasTrait(m, "commander")
		var _t32 = J.ge(L_GamePlayer.T_("commanders"), 1.0)
		return (_t32 if (_t32 is Array or _t32 is Dictionary or (_t32 and _t32 == _t32)) else J.mc_some(((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")) if J.t((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) else []), _f31))
	var _f33 = func():
		return J.ge(L_GamePlayer.T_("raidsSent"), 1.0)
	var _f34 = func():
		return J.ge(L_GamePlayer.T_("raidWins"), 10.0)
	var _f35 = func():
		return J.ge(L_GamePlayer.T_("siegeWarned"), 1.0)
	var _f36 = func():
		return J.ge(L_GamePlayer.T_("siegeWins"), 1.0)
	var _f37 = func():
		return J.ge(L_GamePlayer.T_("siegeLosses"), 1.0)
	var _f38 = func():
		return J.ge(L_GameSkillsMarket.riftBest(), 1.0)
	var _f39 = func():
		return J.ge(L_GameSkillsMarket.riftBest(), 10.0)
	var _f40 = func():
		return J.ge(L_GamePlayer.T_("eternal"), 1.0)
	var _f41 = func():
		return (not not ((J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))) and J.t(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "name"))) and J.t(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "met"))))
	var _f42 = func():
		return J.ge(L_GamePlayer.T_("rivalWins"), 1.0)
	var _f43 = func():
		return J.ge(L_GamePlayer.T_("rivalLosses"), 1.0)
	STORY = [J.data("game_faith_story", "STORY[0]"), J.data("game_faith_story", "STORY[1]"), J.data("game_faith_story", "STORY[2]"), J.data("game_faith_story", "STORY[3]"), J.data("game_faith_story", "STORY[4]"), J.data("game_faith_story", "STORY[5]"), J.data("game_faith_story", "STORY[6]"), J.data("game_faith_story", "STORY[7]"), J.data("game_faith_story", "STORY[8]"), J.data("game_faith_story", "STORY[9]"), J.data("game_faith_story", "STORY[10]"), J.data("game_faith_story", "STORY[11]"), {"act": 1.0, "id": "raise1", "t": "The first to answer", "when": _f1, "m": "The first one stood up slowly, as if embarrassed to be seen. It did not ask who you were. It looked at the Ledger in your hand and waited, the way a dog waits for a word. Somewhere in the book, a line of ink you had not written dried."}, {"act": 1.0, "id": "fall1", "t": "The ground says no", "when": _f2, "m": "You fell, and for a moment the earth reached for you the way it reaches for everyone. Then it let go. You woke at the gate with the Ledger warm against your chest. It is not finished with you. You are not sure that is a kindness."}, {"act": 1.0, "id": "lv5", "t": "Ink under the nails", "when": _f3, "m": "Your fingers are stained black now, and the stain does not wash out. When you sleep, you hear pages turning. The townsfolk have started crossing the street when you pass, and the dogs have stopped barking at you altogether."}, {"act": 1.0, "id": "evolve1", "t": "They remember being people", "when": _f4, "m": "One of your dead grew into something more, and in the moment it changed it spoke a name. Not yours. Its own, from before. The Ledger wrote it down at once, as if afraid it would be forgotten again."}, {"act": 2.0, "id": "town", "t": "A town that looks away", "when": _f5, "m": "The town lets you build at its edge, because it needs what you bring back and fears what follows you. The mayor will not shake your hand. He takes your gold with gloves on, and burns the gloves after, and thanks you every time."}, {"act": 2.0, "id": "curse1", "t": "The gate that hates you", "when": _f7, "m": "A cursed gate is not cursed at random. The Ledger has enemies among the dead it has not yet named, and they gather where you hunt, and they twist the stone against you. You won anyway. They will remember that too."}, {"act": 2.0, "id": "oath_hon", "t": "The Old Gods answer", "when": _f8, "m": "You knelt at the cracked altar and the Old Gods, who had not been asked for anything in a long time, answered. They do not approve of the Ledger. But they would rather it were held by someone who still kneels."}, {"act": 2.0, "id": "oath_dis", "t": "A debt called in", "when": _f9, "m": "You spat on the altar and nothing struck you down. That was the answer. The Old Gods are old, and tired, and they have watched the Ledger outlive every one of them. You take what is owed. They let you."}, {"act": 2.0, "id": "army5", "t": "A household of the dead", "when": _f10, "m": "Five of them now, following you through the market at dawn. They carry your bags. They stand in the rain without complaint. One of them hums a song from a village that burned a century ago, and the others, slowly, have learned the words."}, {"act": 2.0, "id": "tower0", "t": "The Tower notices", "when": _f11, "m": "Far to the east a tower of red stone has stood for as long as the valley has had a name. Tonight a light came on in its lowest window. The Ledger turned, unbidden, to a page headed with a single word: Climb."}, {"act": 2.0, "id": "hard1", "t": "Asking for more", "when": _f12, "m": "You went back into a gate you had already emptied and asked it for something harder. The dead there were insulted, and rose stronger to prove it. The Ledger likes this about you. It writes faster when you are greedy."}, {"act": 2.0, "id": "elder1", "t": "An elder among the dead", "when": _f13, "m": "One of yours has grown old in death, wiser than the living who buried it. It watches you write in the Ledger with an expression you cannot read. Once, when you hesitated over a name, it reached over and pointed."}, J.data("game_faith_story", "STORY[24]"), J.data("game_faith_story", "STORY[25]"), J.data("game_faith_story", "STORY[26]"), J.data("game_faith_story", "STORY[27]"), {"act": 3.0, "id": "ult1", "t": "Five souls in the hand", "when": _f14, "m": "You learned to hold souls the way a miser holds coins, and to spend them all at once. The first time you did, the sky over the gate went dark for a heartbeat, and every bird in the valley fell silent until dawn."}, {"act": 3.0, "id": "bless_hon", "t": "Grace", "when": _f15, "m": "Twenty-five dawns kept faithfully, and the Old Gods have put a hand on your shoulder. They will not let you fall in the gates. They say nothing about the Tower. Even gods have places they will not go."}, {"act": 3.0, "id": "bless_dis", "t": "The tithe", "when": _f16, "m": "Twenty-five dawns of taking, and now the dead pay you before you ask. You enter every gate with souls already in your hand, warm and pleading. The Old Gods have stopped watching you. You find you prefer it."}, {"act": 3.0, "id": "secret1", "t": "Something older", "when": _f17, "m": "There are names the Ledger never wanted you to find: masters older than the gates they hide beneath. You found one anyway, and wrote it down in red. The book was quiet for a full day afterwards, as if offended."}, {"act": 3.0, "id": "nm1", "t": "Nightmare", "when": _f19, "m": "You walked through a gate on its worst night and walked back out. The dead who saw it have started telling the story to each other, in the dark between rooms. In their version, you are much taller."}, {"act": 3.0, "id": "lv50", "t": "Half a book of names", "when": _f21, "m": "You have written more names than the valley has living people. Some nights you take the Ledger out just to read them, the way other people read letters from home. You have started to forget which of them you knew in life."}, {"act": 3.0, "id": "secret6", "t": "All the old masters", "when": _f22, "m": "Six masters older than the gates, and every one of them in red ink now. The Ledger has stopped arguing. On the page after the last of them, someone long ago wrote a single line: The one who finds us all is ready for the end of the book."}, {"act": 4.0, "id": "t110", "t": "Below the bottom", "when": _f24, "m": "Abaddon was not the bottom. Past his throne the Tower keeps going, down and up at once, into a place with no floors and no names. The Ledger's pages are blank here. It is waiting to see what you will write."}, {"act": 4.0, "id": "t150", "t": "The Abyss looks back", "when": _f25, "m": "One hundred and fifty floors. The wardens here have no stories, no faces, no names at all; they are what is left when the Ledger has taken everything else. You wonder, briefly, whether that is what you are climbing toward."}, {"act": 4.0, "id": "t200", "t": "Where the ink runs out", "when": _f26, "m": "At the two hundredth floor the ink in the Ledger thins to grey. The book is not running out of pages. It is running out of reasons. For the first time since the drowned chapel, it asks you a question: Why do you keep climbing?"}, {"act": 4.0, "id": "ngp2", "t": "Twice told", "when": _f27, "m": "The second time through, the dead knew your face before you raised them. The Rat King called you by name. The Warden saluted. The book is beginning again, but it is not beginning from nothing anymore, and neither are you."}, {"act": 4.0, "id": "ngp3", "t": "The keeper who stays", "when": _f28, "m": "Three times you have closed the Ledger, and three times opened it. The Pale Sovereign wrote his own name to escape it. You have not. Perhaps that is the difference between a prisoner and a keeper. Perhaps there is none."}, {"act": 4.0, "id": "pages", "t": "The last page", "when": _f29, "m": "Every torn page has found its way home, and the Ledger is whole in a way it never was. On the final page is the scribe's last instruction: whoever holds the book may close it forever by writing their own name. Your pen hovers over the page. Not yet."}, {"act": 5.0, "id": "cmd1", "t": "One who leads", "when": _f30, "m": "This one rose differently. It looked over your other dead the way a sergeant looks over a muddy field, and they straightened under its gaze. You did not teach it that. Something it was in life remembered how to give orders, and the grave did not take it away."}, {"act": 5.0, "id": "raid1", "t": "An empty house", "when": _f33, "m": "You sent them out without you, and for the first time in a long while the house was quiet. No scraping at the door, no humming from the cellar. You sat with the Ledger open and realised you were listening for their footsteps, the way the living listen for children coming home late."}, {"act": 5.0, "id": "raid10", "t": "The war you do not see", "when": _f34, "m": "Your squads come back with gold you did not earn and stories they cannot tell. The gates you cleared are being cleared again in your name, while you sleep. Somewhere a village has started telling tales of a dead captain who marches past at midnight and harms no one who keeps their door shut."}, {"act": 5.0, "id": "siege0", "t": "Torches on the hill road", "when": _f35, "m": "A pedlar who still trades with you at the back gate would not meet your eyes tonight. The town has been counting its dead and finding the count short. They have written to the Inquisition, and the Inquisition has written back. The Ledger does not mind. It has always liked visitors."}, {"act": 5.0, "id": "siege1", "t": "The walls held", "when": _f36, "m": "They came with torches, prayers and good iron, and by dawn the prayers were the only thing still standing. You walked the walls afterwards and found the captain's name stitched inside his collar. The Ledger took it gladly. Somewhere down in the town a bell rang for a long time, and then stopped."}, {"act": 5.0, "id": "siegeL", "t": "Smoke at dawn", "when": _f37, "m": "They broke through and burned what they could reach, then ran before the sun found them among the graves. Not one of your dead was taken. You stood in the ash and understood that the living do not want you gone. They want you smaller. The Ledger, for once, was silent."}, {"act": 5.0, "id": "rift1", "t": "The torn sky", "when": _f38, "m": "Beneath the Throne of Ash the stone did not end. It tore. Through the tear you saw every gate at once, folded over itself, and the dead in it were not the dead you knew. They wore the shapes of the valley, but something older looked out through them. The Ledger grew warm in your hands and would not cool."}, {"act": 5.0, "id": "rift10", "t": "No bottom", "when": _f39, "m": "Ten times down, and the Rift only deepens. The pages you write there come back changed: names you did not set down, in a hand that is almost yours. The Pale Sovereign wrote himself out of this book. You begin to wonder if the Rift is where the ink went when he did."}, {"act": 5.0, "id": "eternal1", "t": "What does not end", "when": _f40, "m": "One of yours has grown past death and past age into something the Ledger has no word for. It does not tire. It does not forget. It stands at the edge of the Rift some nights and looks down, and when you ask it what it sees, it only turns the page of the book for you, gently, as if you were the one who needed keeping."}, {"act": 5.0, "id": "rival0", "t": "Another hand in the margins", "when": _f41, "m": "Another hand has been writing in the margins. The Ledger noticed before you did. Names you raised were crossed out and written again in a different ink. There is a second keeper in the valley, and they have opened a book of their own. They do not want yours. They want to be the one the dead remember."}, {"act": 5.0, "id": "rival1", "t": "Red ink for a rival", "when": _f42, "m": "They went down on one knee in the dust of a boss room that was never theirs, and when they rose they were laughing. The Ledger wrote the win in red and underlined it twice. It has never done that for a gate. It knows the difference between a master that was waiting and a keeper who came looking."}, {"act": 5.0, "id": "rivalL", "t": "A page goes missing", "when": _f43, "m": "You woke at the gate with the Ledger open in your lap and the binding loose. Something had been taken, neatly, the way a scholar borrows from a library he means to return to. The book was not angry. It was interested. It has had thieves before. It has never had one who wanted to be read."}]
	var _f44 = func(s = null):
		return [(s.get("id") if s is Dictionary else J.g(s, "id")), s]
	STORY_BY = J.call_static("Object", "fromEntries", [J.mc_map(STORY, _f44)])
	ACTS = ["", "Act I · The name", "Act II · The valley", "Act III · The climb", "Act IV · The end of the book", "Act V · The torn sky"]
	LORE_PAGES = J.data("game_faith_story", "LORE_PAGES")
	PAGE_STEP = 2.0
	PAGE_CHANCE = {"boss": 0.35, "warden": 0.5, "elite": 0.04, "coffer": 0.2, "secret": 1.0}
	BOSS_LINES = J.data("game_faith_story", "BOSS_LINES")
	var _f45 = func(B_2 = null):
		J.si(BOSS_LINES, (B_2.get("name") if B_2 is Dictionary else J.g(B_2, "name")), (B_2.get("lines") if B_2 is Dictionary else J.g(B_2, "lines")))
	J.mc_forEach(L_GameData.SECRET, _f45)
	BOND_ROOMS = 25.0
	BOND_ATK = 0.05
	BOND_VENGE = 0.15
	BOND_GRIEF = (-0.1)
	CHAIN_DAYS = 2.0
	CHAIN_BACK = 0.6
	var _f46 = func():
		return [["spare", "Bind his wounds (lose 10% HP)"], ["finish", "Finish him (bonus XP)"], ["pass", "Walk past"]]
	var _f47 = func():
		return [["bless", "Take his blessing (full HP, hit 15% harder this gate)"], ["warn", "Take his warning (gold and gear he hid)"], ["pass", "Not now"]]
	var _f48 = func():
		return [["fight", "Cut through them (lose 20% HP, bonus XP)"], ["pay", (("Pay blood money (" + J.s(chainGold(1.0))) + " gold)")], ["pass", "Not now"]]
	var _f49 = func(k = null):
		return (J.lt(J.g(L_GameData.S, "gold"), chainGold(1.0)) if J.t((k is String and k == "pay")) else (k is String and k == "pay"))
	var _f50 = func():
		return [["loot", "Loot it (gold and gear)"], ["offer", (("Leave an offering (" + J.s(chainGold(0.5))) + " gold)")], ["pass", "Leave it be"]]
	var _f51 = func(k_1 = null):
		return (J.lt(J.g(L_GameData.S, "gold"), chainGold(0.5)) if J.t((k_1 is String and k_1 == "offer")) else (k_1 is String and k_1 == "offer"))
	var _f52 = func():
		return [["endure", "Endure it (lose 25% HP)"], ["return", (("Give the silver back (" + J.s(chainGold(1.5))) + " gold)")], ["pass", "Not now"]]
	var _f53 = func(k_2 = null):
		return (J.lt(J.g(L_GameData.S, "gold"), chainGold(1.5)) if J.t((k_2 is String and k_2 == "return")) else (k_2 is String and k_2 == "return"))
	var _f54 = func():
		return [["take", "Take the gift (a Soul, full mana and gear)"], ["pass", "Not now"]]
	var _f55 = func():
		return [["pay", (("Pay him well (" + J.s(chainGold(0.8))) + " gold)")], ["bread", "Share your bread (free)"], ["pass", "Send him off"]]
	var _f56 = func(k_3 = null):
		return (J.lt(J.g(L_GameData.S, "gold"), chainGold(0.8)) if J.t((k_3 is String and k_3 == "pay")) else (k_3 is String and k_3 == "pay"))
	var _f57 = func():
		return [["take", "Take the cache (gold and gear)"], ["pass", "Not now"]]
	var _f58 = func():
		return [["fight", "Fight your way out (lose 25% HP, bonus XP)"], ["pay", (("Buy him off (" + J.s(chainGold(1.2))) + " gold)")], ["pass", "Not now"]]
	var _f59 = func(k_4 = null):
		return (J.lt(J.g(L_GameData.S, "gold"), chainGold(1.2)) if J.t((k_4 is String and k_4 == "pay")) else (k_4 is String and k_4 == "pay"))
	CHAIN_EV = {"priest": {"chain": "priest", "start": 1.0, "name": "A wounded priest", "text": "A priest of the living lies in the rubble, bleeding from a bite. He sees what you are and does not beg.", "opts": J.getter(_f46)}, "priest_back": {"chain": "priest", "name": "The priest returns", "text": "The priest you spared waits by the next door, his arm in a sling. \"I pay my debts, even to your kind.\"", "opts": J.getter(_f47)}, "priest_kin": {"chain": "priest", "name": "The grey brothers", "text": "Three priests in grey bar the way. They know whose blood is on your hands.", "opts": J.getter(_f48), "off": _f49}, "reliquary": {"chain": "reliquary", "start": 1.0, "name": "A sealed reliquary", "text": "A saint's bones lie in a silver box under old prayers. The silver alone is worth a fortune.", "opts": J.getter(_f50), "off": _f51}, "relic_curse": {"chain": "reliquary", "name": "The saint's curse", "text": "The air sours. Every shadow wears a saint's face, and the silver you took burns cold in your purse.", "opts": J.getter(_f52), "off": _f53}, "relic_gift": {"chain": "reliquary", "name": "The saint's gift", "text": "A pale light waits in the corridor and takes the shape of an old man. He presses something into your hand.", "opts": J.getter(_f54)}, "deserter": {"chain": "deserter", "start": 1.0, "name": "A deserter", "text": "A soldier of the living hides among the dead, his badge torn off. He swears he can guide you, for a price.", "opts": J.getter(_f55), "off": _f56}, "deserter_true": {"chain": "deserter", "name": "The deserter keeps his word", "text": "The deserter waves you into a side tunnel, to a cache the living hid from their own.", "opts": J.getter(_f57)}, "deserter_false": {"chain": "deserter", "name": "The deserter's price", "text": "The deserter steps out of the dark with living soldiers at his back. \"Nothing personal, necromancer.\"", "opts": J.getter(_f58), "off": _f59}}
	J.call_static("Object", "assign", [L_GameGateRules.EVENTS, CHAIN_EV])
	CHAIN_IDS = ["priest", "reliquary", "deserter"]
	CHAIN_NEXT = {"spared": "priest_back", "slain": "priest_kin", "looted": "relic_curse", "offered": "relic_gift", "paid": "deserter_true", "fedTrue": "deserter_true", "fedFalse": "deserter_false"}
	MAUS_MAX = 5.0
	MAUS_K = 0.02
	MAUS_COST = [5000.0, 10000.0, 20000.0, 30000.0, 40000.0]

static var _xb_memo := {}   # R65: while a press's state and pages are built nothing changes, so each sum is kept

static func xb(k = null):
	if L_Native.render_memo:
		var hit = _xb_memo.get(k)
		if hit != null: return hit
		hit = xb__all(k)
		_xb_memo[k] = hit
		return hit
	return xb__all(k)

static func xb__all(k = null):
	if not (k is String): return _xb_all(k, 2047)
	return _xb_all(k, _xb_mask(k))

static func _xb_all(k, m: int):   # the sum over the sources in mask m, in the original order (a skipped source gives 0)
	var n = 0.0
	if m & 1: n = J.add(n, L_GamePlayer.titleB(k))
	if m & 2: n = J.add(n, (L_GamePlayer.titleColB() if (k is String and k == "goldp") else 0.0))
	if m & 12:
		var sb := L_GameGateRules.setsB(k)
		n = J.add(J.add(n, sb[0]), sb[1])
	if m & 16: n = J.add(n, L_GamePantheon.faithB(k))
	if m & 32: n = J.add(n, skB(k))
	if m & 64: n = J.add(n, L_GameAppr.heirB(k))
	if m & 128: n = J.add(n, L_GameSpirit.wispB(k))
	if m & 256: n = J.add(n, L_GameScars.scarB(k))
	if m & 512: n = J.add(n, L_GameResearch.rsB(k))
	if m & 1024: n = J.add(n, L_GamePurse.purseB(k))
	return n

# Which sources can give a key: every name (key or text value) found in each source's tables, a superset of what it
# can really give, so a skipped source is always one that would have added 0. Rebuilt when a table is replaced.
static var _xbm := {}
static var _xbm_tabs := []

static func _xb_mask(k: String) -> int:
	var tabs := [L_GamePlayer.TITLE, L_GameGateRules.SET_BONUS, L_GameGateRules.USET, L_GamePantheon.BOONS, L_GameAppr.APPR_HEIR, L_GameSpirit.WISP_OF, L_GameResearch.RS_NODE, L_GameScars.SCAR_XB]
	var same := tabs.size() == _xbm_tabs.size()
	if same:
		for i in tabs.size():
			if not is_same(tabs[i], _xbm_tabs[i]):
				same = false
				break
	if not same:
		_xbm_tabs = tabs
		_xbm = {}
		var bits := [1, 4, 8, 16, 64, 128, 512]
		for i in range(1, bits.size()): _xb_names(tabs[i], bits[i])
		if tabs[0] is Dictionary:   # titleB reads only a title's bonuses (its other fields hold live text)
			for id in tabs[0]: _xb_names(J.g(tabs[0][id], "b"), 1)
		else: _xb_names(tabs[0], 1)
		if L_GameScars.SCAR_XB is J.JSet:
			for x in L_GameScars.SCAR_XB.d.keys():
				if x is String: _xbm[x] = _xbm.get(x, 0) | 256
		else:
			_xbm[""] = -1   # unknown shape: every source for every key
		for x in ["goldp", "xpp", "drp", "healp", "manap"]: _xbm[x] = _xbm.get(x, 0) | 32
		_xbm["xpp"] = _xbm.get("xpp", 0) | 64
		_xbm["goldp"] = _xbm.get("goldp", 0) | 2
		for x in ["dmgp", "drp"]: _xbm[x] = _xbm.get(x, 0) | 1024
	if _xbm.has(""): return 2047
	return _xbm.get(k, 0)

static func _xb_names(v, bit: int) -> void:
	match typeof(v):
		TYPE_DICTIONARY:
			for x in v:
				if x is String: _xbm[x] = _xbm.get(x, 0) | bit
				_xb_names(v[x], bit)
		TYPE_ARRAY:
			for x in v: _xb_names(x, bit)
		TYPE_STRING:
			_xbm[v] = _xbm.get(v, 0) | bit
		TYPE_NIL, TYPE_FLOAT, TYPE_INT, TYPE_BOOL, TYPE_CALLABLE:
			pass
		_:
			_xbm[""] = -1   # a table of another shape: skip nothing

static func skB(k = null):
	if (not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) or not J.t((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))):
		return 0.0
	var _sw1 = k
	var _m2 = false
	while true:
		if not _m2 and (_sw1 is String and _sw1 == "goldp"):
			_m2 = true
		if _m2:
			return (5.0 * J.n(L_GameData.sk("robber")))
		if not _m2 and (_sw1 is String and _sw1 == "xpp"):
			_m2 = true
		if _m2:
			return (4.0 * J.n(L_GameData.sk("scholar")))
		if not _m2 and (_sw1 is String and _sw1 == "drp"):
			_m2 = true
		if _m2:
			return (2.0 * J.n(L_GameData.sk("calcify")))
		if not _m2 and (_sw1 is String and _sw1 == "healp"):
			_m2 = true
		if _m2:
			return (8.0 * J.n(L_GameData.sk("sanguine")))
		if not _m2 and (_sw1 is String and _sw1 == "manap"):
			_m2 = true
		if _m2:
			return (5.0 * J.n(L_GameData.sk("deathless")))
		break
	return 0.0

static func skMod(id = null):
	var _t1 = J.ge(L_GameData.sk(id), L_GameSkillsMarket.SK_MAX)
	var _t2 = (J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skMod") if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _t3 = (J.gi(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skMod"), id) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	return (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else null)

static func hasMod(id = null, c = null):
	return J.eq(skMod(id), c)

static func chooseMod(id = null, c = null):
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	if (((((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or not J.t(J.gi(SKILL_MODS, id))) or not J.t(J.gi(J.gi(SKILL_MODS, id), c))) or J.lt(L_GameData.sk(id), L_GameSkillsMarket.SK_MAX)) or J.t(skMod(id))):
		return false
	var _f1 = func():
		if P_ is Dictionary: P_["skMod"] = ((P_.get("skMod") if P_ is Dictionary else J.g(P_, "skMod")) if J.t((P_.get("skMod") if P_ is Dictionary else J.g(P_, "skMod"))) else {})
		else: J.sk(P_, "skMod", ((P_.get("skMod") if P_ is Dictionary else J.g(P_, "skMod")) if J.t((P_.get("skMod") if P_ is Dictionary else J.g(P_, "skMod"))) else {}))
		J.si((P_.get("skMod") if P_ is Dictionary else J.g(P_, "skMod")), id, c)
	L_GameRuns.vitals(_f1)
	return true

static func skCost(s = null):
	return J.m_round(J.add(((((J.m_max_v([0.0, (J.n((J.m_round((J.n((s.get("cost") if s is Dictionary else J.g(s, "cost"))) * J.n(DEEP_WELL))) if J.t(hasMod("deathless", "a")) else (s.get("cost") if s is Dictionary else J.g(s, "cost")))) - J.n(L_GamePantheon.faithChill(s)))]) * J.n((L_GameBossKits.naveK() if (((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")) and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) else 1.0))) * (0.0 if (J.t(L_GameAbbey.marginReady()) or J.t(L_GameForge.hfFree())) else 1.0)) * J.n(L_GameTown2.skillK())) * J.n(L_GameSpirit.soSkK())), L_GameScars.scarSk1()))

static func siphonCost():
	return (6.0 if J.t(hasMod("soulwell", "b")) else 8.0)

static func canCommand(role = null):
	var _t1 = ((not J.t(L_GameValley.silentNow())) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"))
	var _t4 = ((not not J.t(J.gi(CMDS, role))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _t5 = _t4
	if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)):
		var _t6 = (not (J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cmd")) and J.t(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cmd"), role))))
		var _t7 = (_t6 if _t6 else L_GameBrew.xOrder(role))
		_t5 = (_t7 if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else (L_GameMakes.again(role) or J.t(L_GamePhyl.saintOrder(role))))
	var _f8 = func(m = null):
		return (J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0) if J.t(J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), role)) else J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), role))
	var _t9 = _t5
	return (J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f8) if (_t9 is Array or _t9 is Dictionary or (_t9 and _t9 == _t9)) else _t9)

static func command(role = null):
	if not J.t(canCommand(role)):
		return false
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var _f1 = func(m = null):
		return (J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0) if J.t(J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), role)) else J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), role))
	var mine = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)
	if r is Dictionary: r["cmd"] = ((r.get("cmd") if r is Dictionary else J.g(r, "cmd")) if J.t((r.get("cmd") if r is Dictionary else J.g(r, "cmd"))) else {})
	else: J.sk(r, "cmd", ((r.get("cmd") if r is Dictionary else J.g(r, "cmd")) if J.t((r.get("cmd") if r is Dictionary else J.g(r, "cmd"))) else {}))
	if J.t(J.gi((r.get("cmd") if r is Dictionary else J.g(r, "cmd")), role)):
		if L_GameMakes.again(role): L_GameMakes.said(role)
		elif J.t(L_GamePhyl.saintOrder(role)):
			if r is Dictionary: r["saintN"] = (J.bor((r.get("saintN") if r is Dictionary else J.g(r, "saintN")), 0.0) + 1.0)
			else: J.sk(r, "saintN", (J.bor((r.get("saintN") if r is Dictionary else J.g(r, "saintN")), 0.0) + 1.0))
			pass
		else:
			if r is Dictionary: r["xordU"] = 1.0
			else: J.sk(r, "xordU", 1.0)
			J.fcall(L_GameRuns.log_, ["Extra Order: the charm crumbles.", "ok"])
			pass
		pass
	J.si((r.get("cmd") if r is Dictionary else J.g(r, "cmd")), role, true)
	L_GamePlayer.tally("commands")
	if (role is String and role == "vanguard"):
		var _f2 = func(m_1 = null):
			return (J.gt((m_1.get("hp") if m_1 is Dictionary else J.g(m_1, "hp")), 0.0) if J.t(J.eq((m_1.get("spec") if m_1 is Dictionary else J.g(m_1, "spec")), "bastion")) else J.eq((m_1.get("spec") if m_1 is Dictionary else J.g(m_1, "spec")), "bastion"))
		if r is Dictionary: r["taunt"] = ((2.0 + (1.0 if J.t(L_GameExp.elderCmdr()) else 0.0)) + (1.0 if J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f2) else 0.0))
		else: J.sk(r, "taunt", ((2.0 + (1.0 if J.t(L_GameExp.elderCmdr()) else 0.0)) + (1.0 if J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f2) else 0.0)))
		J.fcall(L_GameRuns.log_, ["Taunt: your vanguards bellow, and every foe turns on them.", "ok"])
		pass
	else:
		if (role is String and role == "striker"):
			if r is Dictionary: r["focus"] = true
			else: J.sk(r, "focus", true)
			J.fcall(L_GameRuns.log_, ["Focus: your strikers pick their spots.", "ok"])
			pass
		else:
			if (role is String and role == "mender"):
				var _f3 = func(a = null, m_2 = null):
					return J.add(a, J.m_round((J.n((m_2.get("atk") if m_2 is Dictionary else J.g(m_2, "atk"))) * 1.5)))
				var w = J.m_round((J.n(J.mc_reduce(mine, _f3, 0.0)) * J.n((L_GameExp.ELDER_SHIELD if J.t(L_GameExp.elderCmdr()) else 1.0))))
				if P_ is Dictionary: P_["shield"] = J.m_min_v([J.m_round((J.n(L_GamePlayer.pMax()) * 0.6)), J.add((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")), w)])
				else: J.sk(P_, "shield", J.m_min_v([J.m_round((J.n(L_GamePlayer.pMax()) * 0.6)), J.add((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")), w)]))
				L_GameRuns.mark("p", 0.0, 0.0)
				J.fcall(L_GameRuns.log_, [(("Bone Shield: your menders ward you. You hold " + J.s((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")))) + " ward."), "ok"])
				pass
			else:
				if r is Dictionary: r["execute"] = true
				else: J.sk(r, "execute", true)
				L_GamePhyl.corrExec()
				J.fcall(L_GameRuns.log_, ["Execute: your reapers look for the weak.", "ok"])
				pass
	J.fcall(L_Scenes.sfx, ["skill"])
	return true

static func guardFront():
	var _f1 = func(m = null):
		return J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), "vanguard")
	var _f2 = func(a = null, b = null):
		return (J.n((b.get("hp") if b is Dictionary else J.g(b, "hp"))) - J.n((a.get("hp") if a is Dictionary else J.g(a, "hp"))))
	return J.gi(J.mc_sort(J.mc_filter(L_GameGateRules.frontOf((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), _f1), _f2), 0.0)

static func canGuard():
	var _t1 = ((not not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"))
	var _t2 = ((not (J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cmd")) and J.t(J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cmd"), "guard")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	return ((not not J.t(guardFront())) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)

static func guard():
	if not J.t(canGuard()):
		return false
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if r is Dictionary: r["cmd"] = ((r.get("cmd") if r is Dictionary else J.g(r, "cmd")) if J.t((r.get("cmd") if r is Dictionary else J.g(r, "cmd"))) else {})
	else: J.sk(r, "cmd", ((r.get("cmd") if r is Dictionary else J.g(r, "cmd")) if J.t((r.get("cmd") if r is Dictionary else J.g(r, "cmd"))) else {}))
	J.sk((r.get("cmd") if r is Dictionary else J.g(r, "cmd")), "guard", true)
	if r is Dictionary: r["guard"] = (r.get("turn") if r is Dictionary else J.g(r, "turn"))
	else: J.sk(r, "guard", (r.get("turn") if r is Dictionary else J.g(r, "turn")))
	L_GamePlayer.tally("commands")
	J.fcall(L_GameRuns.log_, [(("Guard: " + J.s(J.g(guardFront(), "nick"))) + " plants itself before you. The next blow that would kill you is its to take."), "ok"])
	return true

static func guardBlow(tg = null, d = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	if (((not (r is Array or r is Dictionary or (r and r == r)) or (not J.eq((tg.get("id") if tg is Dictionary else J.g(tg, "id")), "p"))) or (not J.eq((r.get("guard") if r is Dictionary else J.g(r, "guard")), (r.get("turn") if r is Dictionary else J.g(r, "turn"))))) or J.lt(L_GameGateRules.afterWard(P_, L_GameRuns.allyDr(P_, d)), (P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")))):
		return null
	var v = guardFront()
	if not (v is Array or v is Dictionary or (v and v == v)):
		return null
	J.del(r, "guard")
	J.fcall(L_GameRuns.log_, [(("Guard: " + J.s((v.get("nick") if v is Dictionary else J.g(v, "nick")))) + " steps in front of you and takes the killing blow."), "ok"])
	J.fcall(L_Scenes.sfx, ["guardblow"])
	return v

static func tetherFront():
	var _f1 = func(a = null, b = null):
		return (J.n((b.get("hp") if b is Dictionary else J.g(b, "hp"))) - J.n((a.get("hp") if a is Dictionary else J.g(a, "hp"))))
	var _t3 = null
	if J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))):
		var _f4 = func(a_1 = null, b_1 = null):
			return (J.n((b_1.get("hp") if b_1 is Dictionary else J.g(b_1, "hp"))) - J.n((a_1.get("hp") if a_1 is Dictionary else J.g(a_1, "hp"))))
		var _t5 = J.gi(J.mc_sort(L_GameGateRules.frontOf((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), _f4), 0.0)
		_t3 = (_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else null)
	else:
		_t3 = null
	return _t3

static func tetherCap(d = null):
	if (not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) or not J.t(tetherFront())):
		return d
	var cap = J.m_max_v([1.0, J.m_round((J.n(L_GamePlayer.pMax()) * J.n(L_GameAsc.ascTether())))])
	return J.m_min_v([d, cap])

static func tetherBlow(d = null):
	var t = tetherFront()
	var cap = J.m_max_v([1.0, J.m_round((J.n(L_GamePlayer.pMax()) * J.n(L_GameAsc.ascTether())))])
	if (not (t is Array or t is Dictionary or (t and t == t)) or J.le(d, cap)):
		return d
	var took = L_GameRuns.hurtAlly(t, (J.n(d) - J.n(cap)))
	L_GamePlayer.tally("tethered")
	J.fcall(L_GameRuns.log_, [(((("Soul Tether: " + J.s((t.get("nick") if t is Dictionary else J.g(t, "nick")))) + " takes ") + J.s(took)) + " of the blow for you."), "ok"])
	L_Fx.fxe("hurt", t, {})
	return cap

static func loreCheck():
	if (not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) or not J.t((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))):
		return null
	if L_GameData.S is Dictionary: L_GameData.S["story"] = ((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")) if J.t((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story"))) else {})
	else: J.sk(L_GameData.S, "story", ((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")) if J.t((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story"))) else {}))
	var _f1 = func(st = null):
		if (not J.t((st.get("when") if st is Dictionary else J.g(st, "when"))) or J.t(J.gi((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), (st.get("id") if st is Dictionary else J.g(st, "id"))))):
			return false
		var _xs2 = J.exc_save()
		return (not not J.t(J.mcall(st, "when", [])))
	var due = J.mc_filter(STORY, _f1)
	if ((float(due.size()) if due is Array else J.length_(due)) > 2.0):
		var _f3 = func(st_1 = null):
			J.si((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), (st_1.get("id") if st_1 is Dictionary else J.g(st_1, "id")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
		J.mc_forEach(due, _f3)
		L_GamePlayer.notify((("The Ledger remembers " + J.s((float(due.size()) if due is Array else J.length_(due)))) + " passages of your story. Read them on the Story page (the Ledger)."), "story")
		return null
	for st_2 in J.iter(due):
		unlockStory((st_2.get("id") if st_2 is Dictionary else J.g(st_2, "id")), ((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")) if (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise") and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) else null))
		pass

static func PAGE_LV(i = null):
	return (1.0 if J.ge(i, L_GameAbbey.ABBEY_PAGES) else (2.0 + (J.n(i) * J.n(PAGE_STEP))))

static func nextPage():
	var n = ((L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages")) if J.t((L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages"))) else 0.0)
	return (n if ((J.lt(n, (float(LORE_PAGES.size()) if LORE_PAGES is Array else J.length_(LORE_PAGES))) and J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), PAGE_LV(n))) and (not J.t(L_GameAbbey.abbeyPage(n)) or not not (((((J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and J.eq(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "di"), L_GameData.ABBEY)) and not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tw"))) and not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rift"))) and not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "siege"))) and not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "trial"))))) else (-1.0))

static func findPage(src = null, r = null):
	var n = nextPage()
	if (J.lt(n, 0.0) or not J.lt(J.m_random(), (J.gi(PAGE_CHANCE, src) if J.t(J.gi(PAGE_CHANCE, src)) else 0.0))):
		return false
	if L_GameData.S is Dictionary: L_GameData.S["pages"] = J.add(n, 1.0)
	else: J.sk(L_GameData.S, "pages", J.add(n, 1.0))
	L_GamePlayer.tally("pages")
	L_GameResearch.rsGain((L_GameResearch.RS_SRC.get("page") if L_GameResearch.RS_SRC is Dictionary else J.g(L_GameResearch.RS_SRC, "page")), "a page")
	var P0 = J.gi(LORE_PAGES, n)
	var m = (((((("You find a torn page of the Ledger (" + J.s(J.add(n, 1.0))) + "/") + J.s((float(LORE_PAGES.size()) if LORE_PAGES is Array else J.length_(LORE_PAGES)))) + "): \"") + J.s((P0.get("t") if P0 is Dictionary else J.g(P0, "t")))) + "\". Read it on the Story page (the Ledger).")
	if ((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("events") if r is Dictionary else J.g(r, "events")))):
		J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": m, "c": "story"})
		pass
	else:
		L_GamePlayer.notify(m, "story")
		pass
	L_GamePlayer.moment(((("Torn page " + J.s(J.add(n, 1.0))) + "/") + J.s((float(LORE_PAGES.size()) if LORE_PAGES is Array else J.length_(LORE_PAGES)))), "gold")
	return true

static func unlockStory(id = null, r = null):
	var st = J.gi(STORY_BY, id)
	if not (st is Array or st is Dictionary or (st and st == st)):
		return false
	if L_GameData.S is Dictionary: L_GameData.S["story"] = ((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")) if J.t((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story"))) else {})
	else: J.sk(L_GameData.S, "story", ((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")) if J.t((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story"))) else {}))
	if J.t(J.gi((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), id)):
		return false
	J.si((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), id, (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
	var m = ((("From the Ledger, \"" + J.s((st.get("t") if st is Dictionary else J.g(st, "t")))) + "\": ") + J.s((st.get("m") if st is Dictionary else J.g(st, "m"))))
	if (r is Array or r is Dictionary or (r and r == r)):
		J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": m, "c": "story"})
		pass
	else:
		L_GamePlayer.notify(m, "story")
		pass
	return true

static func bossSpeaks(e = null, when_ = null):
	var L_ = J.gi(BOSS_LINES, (e.get("base") if e is Dictionary else J.g(e, "base")))
	if not (L_ is Array or L_ is Dictionary or (L_ and L_ == L_)):
		return null
	J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + ": \"") + J.s(J.gi(L_, (0.0 if (when_ is String and when_ == "hi") else 1.0)))) + "\""), "boss"])

static func allMins():
	var _f1 = func(x = null):
		return ((x.get("units") if x is Dictionary else J.g(x, "units")) if J.t((x.get("units") if x is Dictionary else J.g(x, "units"))) else [])
	return J.mcall((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), "concat", J.concat_all([[((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), ((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")) if J.t((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))) else [])], J.to_array(J.mc_map(((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids")) if J.t((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids"))) else []), _f1))]))

static func bondKey(a = null, b = null):
	return ((J.s(J.m_min_v([a, b])) + "-") + J.s(J.m_max_v([a, b])))

static func moodOn(m = null):
	return (not not (((m is Array or m is Dictionary or (m and m == m)) and J.t((m.get("mood") if m is Dictionary else J.g(m, "mood")))) and J.ge(J.g((m.get("mood") if m is Dictionary else J.g(m, "mood")), "u"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))))

static func bondMul(m = null):
	return (J.n((J.add(1.0, BOND_ATK) if ((m is Array or m is Dictionary or (m and m == m)) and J.t((m.get("bond") if m is Dictionary else J.g(m, "bond")))) else 1.0)) * J.n((J.add(1.0, (BOND_VENGE if J.eq(J.g((m.get("mood") if m is Dictionary else J.g(m, "mood")), "k"), "v") else BOND_GRIEF)) if J.t(moodOn(m)) else 1.0)))

static func bondMate(m = null):
	var _f1 = func(x = null):
		return ((not J.eq(x, m)) if J.t(J.eq((x.get("uid") if x is Dictionary else J.g(x, "uid")), J.g((m.get("bond") if m is Dictionary else J.g(m, "bond")), "u"))) else J.eq((x.get("uid") if x is Dictionary else J.g(x, "uid")), J.g((m.get("bond") if m is Dictionary else J.g(m, "bond")), "u")))
	var _t3 = null
	if ((m is Array or m is Dictionary or (m and m == m)) and J.t((m.get("bond") if m is Dictionary else J.g(m, "bond")))):
		var _f4 = func(x_1 = null):
			return (J.eq((x_1.get("uid") if x_1 is Dictionary else J.g(x_1, "uid")), J.g((m.get("bond") if m is Dictionary else J.g(m, "bond")), "u")) and (not J.eq(x_1, m)))
		var _t5 = J.mc_find(allMins(), _f4)
		_t3 = (_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else null)
	else:
		_t3 = null
	return _t3

static func bondName(m = null):
	var p = bondMate(m)
	return ((p.get("nick") if p is Dictionary else J.g(p, "nick")) if (p is Array or p is Dictionary or (p and p == p)) else (J.g((m.get("bond") if m is Dictionary else J.g(m, "bond")), "n") if J.t((m.get("bond") if m is Dictionary else J.g(m, "bond"))) else ""))

static func bondsClean():
	var all = allMins()
	for m in J.iter(all):
		if not J.t((m.get("bond") if m is Dictionary else J.g(m, "bond"))):
			continue
			pass
		var _f1 = func(x = null):
			return ((not J.eq(x, m)) if J.t(J.eq((x.get("uid") if x is Dictionary else J.g(x, "uid")), J.g((m.get("bond") if m is Dictionary else J.g(m, "bond")), "u"))) else J.eq((x.get("uid") if x is Dictionary else J.g(x, "uid")), J.g((m.get("bond") if m is Dictionary else J.g(m, "bond")), "u")))
		var p = J.mc_find(all, _f1)
		if ((not (p is Array or p is Dictionary or (p and p == p)) or not J.t((p.get("bond") if p is Dictionary else J.g(p, "bond")))) or (not J.eq(J.g((p.get("bond") if p is Dictionary else J.g(p, "bond")), "u"), (m.get("uid") if m is Dictionary else J.g(m, "uid"))))):
			J.del(m, "bond")
			L_GamePlayer.syncMinion(m)
			pass
		pass

static func bondsRoom__f():
	var _t1 = ((L_GameData.S.get("bondT") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bondT")) if (J.t((L_GameData.S.get("bondT") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bondT"))) and J.eq(J.typeof_((L_GameData.S.get("bondT") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bondT"))), "object")) else {})
	if L_GameData.S is Dictionary: L_GameData.S["bondT"] = _t1
	else: J.sk(L_GameData.S, "bondT", _t1)
	var T_ = _t1
	var _f2 = func(m = null):
		var _t3 = (J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0) if J.t((not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall"))))) else (not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))))
		return ((not J.t((m.get("bond") if m is Dictionary else J.g(m, "bond")))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	var live = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f2)
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var i = 0.0
	var _first4 = true
	while true:
		if not _first4:
			i = J.n(i) + 1.0
			pass
		_first4 = false
		if not (J.lt(i, (float(live.size()) if live is Array else J.length_(live)))):
			break
		var j = J.add(i, 1.0)
		var _first5 = true
		while true:
			if not _first5:
				j = J.n(j) + 1.0
				pass
			_first5 = false
			if not (J.lt(j, (float(live.size()) if live is Array else J.length_(live)))):
				break
			var k = bondKey(J.g(J.gi(live, i), "uid"), J.g(J.gi(live, j), "uid"))
			J.si(T_, k, J.add((J.gi(T_, k) if J.t(J.gi(T_, k)) else 0.0), 1.0))
			pass
		pass
	var _f6 = func(m_1 = null):
		return ((not J.t((m_1.get("bond") if m_1 is Dictionary else J.g(m_1, "bond")))) if J.t((not J.t((m_1.get("thrall") if m_1 is Dictionary else J.g(m_1, "thrall"))))) else (not J.t((m_1.get("thrall") if m_1 is Dictionary else J.g(m_1, "thrall")))))
	var _f7 = func(m_2 = null):
		return [(m_2.get("uid") if m_2 is Dictionary else J.g(m_2, "uid")), m_2]
	var free = J.new_obj("Map", [J.mc_map(J.mc_filter(allMins(), _f6), _f7)])
	for k_1 in J.iter(J.call_static("Object", "keys", [T_])):
		var _d8 = J.mc_map(J.mc_split(k_1, "-"), J.builtin("Number"))
		var a = (_d8[0] if _d8 is Array and _d8.size() > 0 else J.gi(_d8, 0.0))
		var b = (_d8[1] if _d8 is Array and _d8.size() > 1 else J.gi(_d8, 1.0))
		if (not J.mc_has(free, a) or not J.mc_has(free, b)):
			J.del(T_, k_1)
			pass
		pass
	var _f9 = func(k_2 = null):
		return J.ge(J.gi(T_, k_2), BOND_ROOMS)
	var _f10 = func(x = null, y = null):
		return (J.n(J.gi(T_, y)) - J.n(J.gi(T_, x)))
	for k_3 in J.iter(J.mc_sort(J.mc_filter(J.call_static("Object", "keys", [T_]), _f9), _f10)):
		var _d11 = J.mc_map(J.mc_split(k_3, "-"), J.builtin("Number"))
		var a_1 = (_d11[0] if _d11 is Array and _d11.size() > 0 else J.gi(_d11, 0.0))
		var b_1 = (_d11[1] if _d11 is Array and _d11.size() > 1 else J.gi(_d11, 1.0))
		var A_ = J.mc_get(free, a_1)
		var B = J.mc_get(free, b_1)
		if (J.t((A_.get("bond") if A_ is Dictionary else J.g(A_, "bond"))) or J.t((B.get("bond") if B is Dictionary else J.g(B, "bond")))):
			continue
			pass
		if A_ is Dictionary: A_["bond"] = {"u": (B.get("uid") if B is Dictionary else J.g(B, "uid")), "n": (B.get("nick") if B is Dictionary else J.g(B, "nick"))}
		else: J.sk(A_, "bond", {"u": (B.get("uid") if B is Dictionary else J.g(B, "uid")), "n": (B.get("nick") if B is Dictionary else J.g(B, "nick"))})
		if B is Dictionary: B["bond"] = {"u": (A_.get("uid") if A_ is Dictionary else J.g(A_, "uid")), "n": (A_.get("nick") if A_ is Dictionary else J.g(A_, "nick"))}
		else: J.sk(B, "bond", {"u": (A_.get("uid") if A_ is Dictionary else J.g(A_, "uid")), "n": (A_.get("nick") if A_ is Dictionary else J.g(A_, "nick"))})
		L_GamePlayer.syncMinion(A_)
		L_GamePlayer.syncMinion(B)
		L_GamePlayer.tally("bonds")
		L_GameStory.stAdd(A_, "bd", (B.get("nick") if B is Dictionary else J.g(B, "nick")))
		L_GameStory.stAdd(B, "bd", (A_.get("nick") if A_ is Dictionary else J.g(A_, "nick")))
		var m_3 = (((((J.s((A_.get("nick") if A_ is Dictionary else J.g(A_, "nick"))) + " and ") + J.s((B.get("nick") if B is Dictionary else J.g(B, "nick")))) + " have fought ") + J.s(BOND_ROOMS)) + " rooms side by side. They are Bonded.")
		if ((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("events") if r is Dictionary else J.g(r, "events")))):
			J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": m_3, "c": "ok"})
			pass
		else:
			L_GamePlayer.notify(m_3, "ok")
			pass
		pass
	for k_4 in J.iter(J.call_static("Object", "keys", [T_])):
		var _d12 = J.mc_map(J.mc_split(k_4, "-"), J.builtin("Number"))
		var a_2 = (_d12[0] if _d12 is Array and _d12.size() > 0 else J.gi(_d12, 0.0))
		var b_2 = (_d12[1] if _d12 is Array and _d12.size() > 1 else J.gi(_d12, 1.0))
		if (J.t(J.g(J.mc_get(free, a_2), "bond")) or J.t(J.g(J.mc_get(free, b_2), "bond"))):
			J.del(T_, k_4)
			pass
		pass

static func setMood(p = null, k = null, n = null, u = null):
	if p is Dictionary: p["mood"] = {"k": k, "u": u, "n": n}
	else: J.sk(p, "mood", {"k": k, "u": u, "n": n})
	J.del(p, "bond")
	L_GamePlayer.syncMinion(p)
	if p is Dictionary: p["hp"] = J.m_min_v([(p.get("hp") if p is Dictionary else J.g(p, "hp")), (p.get("maxHp") if p is Dictionary else J.g(p, "maxHp"))])
	else: J.sk(p, "hp", J.m_min_v([(p.get("hp") if p is Dictionary else J.g(p, "hp")), (p.get("maxHp") if p is Dictionary else J.g(p, "maxHp"))]))

static func bondFall(m = null, at = null):
	if not (m is Array or m is Dictionary or (m and m == m)):
		return null
	if not J.t((m.get("bond") if m is Dictionary else J.g(m, "bond"))):
		return (J.g((m.get("mood") if m is Dictionary else J.g(m, "mood")), "n") if (J.t((m.get("mood") if m is Dictionary else J.g(m, "mood"))) and J.t(moodOn(m))) else null)
	var n = bondName(m)
	var p = bondMate(m)
	var raid = (((at.get("raid") if at is Dictionary else J.g(at, "raid")) != null) if J.t((not not (at is Array or at is Dictionary or (at and at == at)))) else (not not (at is Array or at is Dictionary or (at and at == at))))
	if (p is Array or p is Dictionary or (p and p == p)):
		var v = (J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), p) if J.t((not (raid is Array or raid is Dictionary or (raid and raid == raid)))) else (not (raid is Array or raid is Dictionary or (raid and raid == raid))))
		setMood(p, ("v" if (v is Array or v is Dictionary or (v and v == v)) else "g"), (m.get("nick") if m is Dictionary else J.g(m, "nick")), ((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")) if ((v is Array or v is Dictionary or (v and v == v)) or (raid is Array or raid is Dictionary or (raid and raid == raid))) else J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0)))
		L_GamePlayer.notify(((((J.s((p.get("nick") if p is Dictionary else J.g(p, "nick"))) + " saw ") + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + " fall and is Vengeful until dawn.") if (v is Array or v is Dictionary or (v and v == v)) else (((J.s((p.get("nick") if p is Dictionary else J.g(p, "nick"))) + " grieves for ") + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + ".")), ("ok" if (v is Array or v is Dictionary or (v and v == v)) else "bad"))
		pass
	else:
		if L_GameData.S is Dictionary: L_GameData.S["bondPend"] = ((L_GameData.S.get("bondPend") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bondPend")) if J.t((L_GameData.S.get("bondPend") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bondPend"))) else {})
		else: J.sk(L_GameData.S, "bondPend", ((L_GameData.S.get("bondPend") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bondPend")) if J.t((L_GameData.S.get("bondPend") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bondPend"))) else {}))
		J.si((L_GameData.S.get("bondPend") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bondPend")), J.g((m.get("bond") if m is Dictionary else J.g(m, "bond")), "u"), {"n": (m.get("nick") if m is Dictionary else J.g(m, "nick"))})
		pass
	return (n if (n is Array or n is Dictionary or (n and n == n)) else null)

static func bondsDawn():
	var P_ = ((L_GameData.S.get("bondPend") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bondPend")) if J.t((L_GameData.S.get("bondPend") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bondPend"))) else {})
	if L_GameData.S is Dictionary: L_GameData.S["bondPend"] = {}
	else: J.sk(L_GameData.S, "bondPend", {})
	for m in J.iter(allMins()):
		var q = J.gi(P_, (m.get("uid") if m is Dictionary else J.g(m, "uid")))
		if (q is Array or q is Dictionary or (q and q == q)):
			setMood(m, "g", (q.get("n") if q is Dictionary else J.g(q, "n")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			L_GamePlayer.notify((((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " grieves for ") + J.s((q.get("n") if q is Dictionary else J.g(q, "n")))) + "."), "bad")
			pass
		else:
			if (J.t((m.get("mood") if m is Dictionary else J.g(m, "mood"))) and not J.t(moodOn(m))):
				J.del(m, "mood")
				L_GamePlayer.syncMinion(m)
				pass
		pass
	bondsClean()

static func bondsFix(g = null):
	var _f1 = func(x = null):
		return ((x.get("units") if x is Dictionary else J.g(x, "units")) if J.t((x.get("units") if x is Dictionary else J.g(x, "units"))) else [])
	var all = J.mcall((g.get("army") if g is Dictionary else J.g(g, "army")), "concat", J.concat_all([[((g.get("reserve") if g is Dictionary else J.g(g, "reserve")) if J.t((g.get("reserve") if g is Dictionary else J.g(g, "reserve"))) else []), ((g.get("waiting") if g is Dictionary else J.g(g, "waiting")) if J.t((g.get("waiting") if g is Dictionary else J.g(g, "waiting"))) else [])], J.to_array(J.mc_map(((g.get("raids") if g is Dictionary else J.g(g, "raids")) if J.t((g.get("raids") if g is Dictionary else J.g(g, "raids"))) else []), _f1))]))
	for m in J.iter(all):
		var _f2 = func(x_1 = null):
			var _t3 = (J.eq((x_1.get("uid") if x_1 is Dictionary else J.g(x_1, "uid")), J.g((m.get("bond") if m is Dictionary else J.g(m, "bond")), "u")) if J.t((not J.eq(x_1, m))) else (not J.eq(x_1, m)))
			return (J.eq(J.g((x_1.get("bond") if x_1 is Dictionary else J.g(x_1, "bond")), "u"), (m.get("uid") if m is Dictionary else J.g(m, "uid"))) if J.t(((x_1.get("bond") if x_1 is Dictionary else J.g(x_1, "bond")) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)) else ((x_1.get("bond") if x_1 is Dictionary else J.g(x_1, "bond")) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3))
		if (J.t((m.get("bond") if m is Dictionary else J.g(m, "bond"))) and not ((J.eq(J.typeof_((m.get("bond") if m is Dictionary else J.g(m, "bond"))), "object") and J.t(L_GamePlayer.fin(J.g((m.get("bond") if m is Dictionary else J.g(m, "bond")), "u")))) and J.mc_some(all, _f2))):
			J.del(m, "bond")
			pass
		if (J.t((m.get("mood") if m is Dictionary else J.g(m, "mood"))) and not ((J.eq(J.typeof_((m.get("mood") if m is Dictionary else J.g(m, "mood"))), "object") and (J.eq(J.g((m.get("mood") if m is Dictionary else J.g(m, "mood")), "k"), "v") or J.eq(J.g((m.get("mood") if m is Dictionary else J.g(m, "mood")), "k"), "g"))) and J.t(L_GamePlayer.fin(J.g((m.get("mood") if m is Dictionary else J.g(m, "mood")), "u"))))):
			J.del(m, "mood")
			pass
		pass
	for m_1 in J.iter(all):
		if J.t((m_1.get("bond") if m_1 is Dictionary else J.g(m_1, "bond"))):
			var _t4 = L_GamePhasesTown.cleanNick(J.s((J.g((m_1.get("bond") if m_1 is Dictionary else J.g(m_1, "bond")), "n") if J.t(J.g((m_1.get("bond") if m_1 is Dictionary else J.g(m_1, "bond")), "n")) else "")))
			if m_1 is Dictionary: m_1["bond"] = {"u": J.g((m_1.get("bond") if m_1 is Dictionary else J.g(m_1, "bond")), "u"), "n": (_t4 if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else "Nameless")}
			else: J.sk(m_1, "bond", {"u": J.g((m_1.get("bond") if m_1 is Dictionary else J.g(m_1, "bond")), "u"), "n": (_t4 if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else "Nameless")})
			pass
		if J.t((m_1.get("mood") if m_1 is Dictionary else J.g(m_1, "mood"))):
			var _t5 = L_GamePhasesTown.cleanNick(J.s((J.g((m_1.get("mood") if m_1 is Dictionary else J.g(m_1, "mood")), "n") if J.t(J.g((m_1.get("mood") if m_1 is Dictionary else J.g(m_1, "mood")), "n")) else "")))
			if m_1 is Dictionary: m_1["mood"] = {"k": J.g((m_1.get("mood") if m_1 is Dictionary else J.g(m_1, "mood")), "k"), "u": J.m_floor(J.g((m_1.get("mood") if m_1 is Dictionary else J.g(m_1, "mood")), "u")), "n": (_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else "Nameless")}
			else: J.sk(m_1, "mood", {"k": J.g((m_1.get("mood") if m_1 is Dictionary else J.g(m_1, "mood")), "k"), "u": J.m_floor(J.g((m_1.get("mood") if m_1 is Dictionary else J.g(m_1, "mood")), "u")), "n": (_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else "Nameless")})
			pass
		pass
	if J.has_key(g, "bondT"):
		var T_ = ((g.get("bondT") if g is Dictionary else J.g(g, "bondT")) if ((J.t((g.get("bondT") if g is Dictionary else J.g(g, "bondT"))) and J.eq(J.typeof_((g.get("bondT") if g is Dictionary else J.g(g, "bondT"))), "object")) and not J.call_static("Array", "isArray", [(g.get("bondT") if g is Dictionary else J.g(g, "bondT"))])) else {})
		if g is Dictionary: g["bondT"] = {}
		else: J.sk(g, "bondT", {})
		for k in J.iter(J.call_static("Object", "keys", [T_])):
			if ((J.mc_test(_RE0, k) and J.t(L_GamePlayer.fin(J.gi(T_, k)))) and J.gt(J.gi(T_, k), 0.0)):
				J.si((g.get("bondT") if g is Dictionary else J.g(g, "bondT")), k, J.m_min_v([BOND_ROOMS, J.m_floor(J.gi(T_, k))]))
				pass
			pass
		pass
	if J.has_key(g, "bondPend"):
		var Q = ((g.get("bondPend") if g is Dictionary else J.g(g, "bondPend")) if ((J.t((g.get("bondPend") if g is Dictionary else J.g(g, "bondPend"))) and J.eq(J.typeof_((g.get("bondPend") if g is Dictionary else J.g(g, "bondPend"))), "object")) and not J.call_static("Array", "isArray", [(g.get("bondPend") if g is Dictionary else J.g(g, "bondPend"))])) else {})
		if g is Dictionary: g["bondPend"] = {}
		else: J.sk(g, "bondPend", {})
		for k_1 in J.iter(J.call_static("Object", "keys", [Q])):
			if ((J.mc_test(_RE1, k_1) and J.t(J.gi(Q, k_1))) and J.eq(J.typeof_(J.g(J.gi(Q, k_1), "n")), "string")):
				var _t6 = L_GamePhasesTown.cleanNick(J.g(J.gi(Q, k_1), "n"))
				J.si((g.get("bondPend") if g is Dictionary else J.g(g, "bondPend")), k_1, {"n": (_t6 if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else "Nameless")})
				pass
			pass
		pass

static func bondPairs():
	var seen = J.new_obj("Set", [])
	var out = []
	for m in J.iter(allMins()):
		if (J.t((m.get("bond") if m is Dictionary else J.g(m, "bond"))) and not J.mc_has(seen, (m.get("uid") if m is Dictionary else J.g(m, "uid")))):
			var p = bondMate(m)
			if (p is Array or p is Dictionary or (p and p == p)):
				J.mc_add(seen, (p.get("uid") if p is Dictionary else J.g(p, "uid")))
				J.mc_push(out, [m, p])
				pass
			J.mc_add(seen, (m.get("uid") if m is Dictionary else J.g(m, "uid")))
			pass
		pass
	return out

static func bondNear():
	var T_ = ((L_GameData.S.get("bondT") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bondT")) if J.t((L_GameData.S.get("bondT") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bondT"))) else {})
	var all = allMins()
	var _f1 = func(k = null):
		var _d2 = J.mc_map(J.mc_split(k, "-"), J.builtin("Number"))
		var a = (_d2[0] if _d2 is Array and _d2.size() > 0 else J.gi(_d2, 0.0))
		var b = (_d2[1] if _d2 is Array and _d2.size() > 1 else J.gi(_d2, 1.0))
		var _f3 = func(m = null):
			return J.eq((m.get("uid") if m is Dictionary else J.g(m, "uid")), a)
		var _f4 = func(m_1 = null):
			return J.eq((m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")), b)
		return {"a": J.mc_find(all, _f3), "b": J.mc_find(all, _f4), "n": J.gi(T_, k)}
	var _f5 = func(x = null):
		return ((x.get("b") if x is Dictionary else J.g(x, "b")) if J.t((x.get("a") if x is Dictionary else J.g(x, "a"))) else (x.get("a") if x is Dictionary else J.g(x, "a")))
	var _f6 = func(x_1 = null, y = null):
		return (J.n((y.get("n") if y is Dictionary else J.g(y, "n"))) - J.n((x_1.get("n") if x_1 is Dictionary else J.g(x_1, "n"))))
	return J.mc_sort(J.mc_filter(J.mc_map(J.call_static("Object", "keys", [T_]), _f1), _f5), _f6)

static func chainGold(k = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	return J.m_max_v([1.0, J.m_round(((((10.0 + (J.n((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl"))) * 4.0)) * J.n(J.add(1.0, ((r.get("di") if r is Dictionary else J.g(r, "di")) if ((r is Array or r is Dictionary or (r and r == r)) and J.t(J.gi(L_GameData.RK, (r.get("di") if r is Dictionary else J.g(r, "di"))))) else 0.0)))) * J.n(L_GameData.ngpReward())) * J.n(k)))])

static func chainHp(f = null):
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var d = J.m_max_v([0.0, J.m_min_v([(J.n((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp"))) - 1.0), J.m_round((J.n(L_GamePlayer.pMax()) * J.n(f)))])])
	var _o1 = P_
	var _t2 = (J.n((_o1.get("hp") if _o1 is Dictionary else J.g(_o1, "hp"))) - J.n(d))
	if _o1 is Dictionary: _o1["hp"] = _t2
	else: J.sk(_o1, "hp", _t2)
	return d

static func chainGear():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var it = L_GameRuns.addItem(L_GameData.pickRow(L_GameData.tableFor((r.get("di") if r is Dictionary else J.g(r, "di")), "vanguard", false, true)))
	if (it is Array or it is Dictionary or (it and it == it)):
		J.mc_push((r.get("spoils") if r is Dictionary else J.g(r, "spoils")), (it.get("u") if it is Dictionary else J.g(it, "u")))
		if r is Dictionary: r["items"] = J.add(((r.get("items") if r is Dictionary else J.g(r, "items")) if J.t((r.get("items") if r is Dictionary else J.g(r, "items"))) else 0.0), 1.0)
		else: J.sk(r, "items", J.add(((r.get("items") if r is Dictionary else J.g(r, "items")) if J.t((r.get("items") if r is Dictionary else J.g(r, "items"))) else 0.0), 1.0))
		pass
	return it

static func chainCoin(g = null):
	var _o1 = L_GameData.S
	var _t2 = J.add(J.g(_o1, "gold"), g)
	J.sk_acc(_o1, "gold", _t2)
	J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "goldTot", J.add((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "goldTot") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "goldTot")) else 0.0), g))
	J.fcall(L_Scenes.sfx, ["coin"])

static func chainXp():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var e = L_GameRuns.makeEnemy((r.get("di") if r is Dictionary else J.g(r, "di")), J.add(J.g(J.gi(L_GameData.RK, (r.get("di") if r is Dictionary else J.g(r, "di"))), "lv"), J.m_floor(J.div(J.n((r.get("room") if r is Dictionary else J.g(r, "room"))), 2.0))), false)
	var xp = J.m_round((J.n(L_GameRuns.killXp(e)) * 2.0))
	var _o1 = r
	var _t2 = J.add((_o1.get("gained") if _o1 is Dictionary else J.g(_o1, "gained")), xp)
	if _o1 is Dictionary: _o1["gained"] = _t2
	else: J.sk(_o1, "gained", _t2)
	var _o3 = r
	var _t4 = J.add((_o3.get("ups") if _o3 is Dictionary else J.g(_o3, "ups")), L_GamePlayer.addXp(xp))
	if _o3 is Dictionary: _o3["ups"] = _t4
	else: J.sk(_o3, "ups", _t4)
	return xp

static func chainLoot(g = null, it = null):
	return ((J.s(g) + " gold. ") + ((("Gear: " + J.s(J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "name"))) + ".") if (it is Array or it is Dictionary or (it and it == it)) else "There was gear too, but your bag is full."))

static func chainSt(id = null):
	var _t1 = (J.gi((L_GameData.S.get("chains") if L_GameData.S is Dictionary else J.g(L_GameData.S, "chains")), id) if J.t((L_GameData.S.get("chains") if L_GameData.S is Dictionary else J.g(L_GameData.S, "chains"))) else (L_GameData.S.get("chains") if L_GameData.S is Dictionary else J.g(L_GameData.S, "chains")))
	return (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else null)

static func chainOk(k = null):
	var E_ = J.gi(L_GameGateRules.EVENTS, k)
	var _t2 = (not J.t((E_.get("chain") if E_ is Dictionary else J.g(E_, "chain"))))
	if not (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)):
		var _t3 = ((not not J.t((E_.get("start") if E_ is Dictionary else J.g(E_, "start")))) and (not J.t(chainSt((E_.get("chain") if E_ is Dictionary else J.g(E_, "chain"))))))
		_t2 = (L_GameValley.chainGate(k) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	return _t2

static func chainDue():
	var _f1 = func(id = null):
		var c = chainSt(id)
		var _t2 = (J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (c.get("d") if c is Dictionary else J.g(c, "d"))) if J.t((J.gi(CHAIN_NEXT, (c.get("s") if c is Dictionary else J.g(c, "s"))) if (c is Array or c is Dictionary or (c and c == c)) else c)) else (J.gi(CHAIN_NEXT, (c.get("s") if c is Dictionary else J.g(c, "s"))) if (c is Array or c is Dictionary or (c and c == c)) else c))
		return (L_GameValley.chainGate(J.gi(CHAIN_NEXT, (c.get("s") if c is Dictionary else J.g(c, "s")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var due = J.mc_filter(CHAIN_IDS, _f1)
	if (not J.t((float(due.size()) if due is Array else J.length_(due))) or J.ge(J.m_random(), CHAIN_BACK)):
		return null
	return J.gi(CHAIN_NEXT, J.g(chainSt(L_GameData.pick(due)), "s"))

static func chainResolve(ev = null, ch = null):
	var E_ = J.gi(L_GameGateRules.EVENTS, (ev.get("id") if ev is Dictionary else J.g(ev, "id")))
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var _t1 = ((L_GameData.S.get("chains") if L_GameData.S is Dictionary else J.g(L_GameData.S, "chains")) if J.t((L_GameData.S.get("chains") if L_GameData.S is Dictionary else J.g(L_GameData.S, "chains"))) else {})
	if L_GameData.S is Dictionary: L_GameData.S["chains"] = _t1
	else: J.sk(L_GameData.S, "chains", _t1)
	var C = _t1
	var _f2 = func(s = null):
		J.si(C, (E_.get("chain") if E_ is Dictionary else J.g(E_, "chain")), {"s": s, "d": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), CHAIN_DAYS)})
	var go = _f2
	var _f3 = func():
		J.si(C, (E_.get("chain") if E_ is Dictionary else J.g(E_, "chain")), {"s": "end"})
		L_GamePlayer.tally("chains")
	var end = _f3
	var _f4 = func(o = null):
		return (not J.eq((o[0] if o is Array and o.size() > 0 else J.gi(o, 0.0)), ch))
	if (J.mc_every(J.g(E_, "opts"), _f4) or (J.t((E_.get("off") if E_ is Dictionary else J.g(E_, "off"))) and J.t(J.mcall(E_, "off", [ch])))):
		return null
	if (ch is String and ch == "pass"):
		return ({"m": "You leave it be.", "c": ""} if J.t((E_.get("start") if E_ is Dictionary else J.g(E_, "start"))) else {"m": "You turn away. It will find you again.", "c": ""})
	var id = (ev.get("id") if ev is Dictionary else J.g(ev, "id"))
	if ((id is String and id == "priest") and (ch is String and ch == "spare")):
		var d = chainHp(0.1)
		J.fcall(go, ["spared"])
		return {"m": (("You bind the priest's wounds for " + J.s(d)) + " HP of your own. He limps into the dark without a word."), "c": ""}
	if ((id is String and id == "priest") and (ch is String and ch == "finish")):
		var xp = chainXp()
		J.fcall(go, ["slain"])
		return {"m": (("You finish the priest. +" + J.s(xp)) + " XP. Someone will miss him."), "c": "ok"}
	if ((id is String and id == "priest_back") and (ch is String and ch == "bless")):
		if P_ is Dictionary: P_["hp"] = L_GamePlayer.pMax()
		else: J.sk(P_, "hp", L_GamePlayer.pMax())
		if r is Dictionary: r["bless"] = true
		else: J.sk(r, "bless", true)
		J.fcall(end, [])
		return {"m": "The priest blesses you in the name of a god you do not know. You are whole, and you and your army hit 15% harder for the rest of this gate.", "c": "ok"}
	if ((id is String and id == "priest_back") and (ch is String and ch == "warn")):
		var g = chainGold(1.5)
		var it = chainGear()
		chainCoin(g)
		J.fcall(end, [])
		return {"m": ("He shows you where his order hid its tithe: " + J.s(chainLoot(g, it))), "c": "ok"}
	if ((id is String and id == "priest_kin") and (ch is String and ch == "fight")):
		var d_1 = chainHp(0.2)
		var xp_1 = chainXp()
		J.fcall(end, [])
		return {"m": (((("You cut through the grey brothers. It costs " + J.s(d_1)) + " HP; +") + J.s(xp_1)) + " XP."), "c": "bad"}
	if ((id is String and id == "priest_kin") and (ch is String and ch == "pay")):
		var g_1 = chainGold(1.0)
		var _o5 = L_GameData.S
		var _t6 = (J.n(J.g(_o5, "gold")) - J.n(g_1))
		J.sk_acc(_o5, "gold", _t6)
		J.fcall(end, [])
		return {"m": (("You pay " + J.s(g_1)) + " gold in blood money. The brothers let you pass."), "c": ""}
	if ((id is String and id == "reliquary") and (ch is String and ch == "loot")):
		var g_2 = chainGold(1.0)
		var it_1 = chainGear()
		chainCoin(g_2)
		J.fcall(go, ["looted"])
		return {"m": ("You prise the silver off the saint: " + J.s(chainLoot(g_2, it_1))), "c": "ok"}
	if ((id is String and id == "reliquary") and (ch is String and ch == "offer")):
		var g_3 = chainGold(0.5)
		var _o7 = L_GameData.S
		var _t8 = (J.n(J.g(_o7, "gold")) - J.n(g_3))
		J.sk_acc(_o7, "gold", _t8)
		J.fcall(go, ["offered"])
		return {"m": (("You leave " + J.s(g_3)) + " gold at the saint's feet and close the lid."), "c": ""}
	if ((id is String and id == "relic_curse") and (ch is String and ch == "endure")):
		var d_2 = chainHp(0.25)
		J.fcall(end, [])
		return {"m": (("The curse wrings " + J.s(d_2)) + " HP out of you, then lets go for good."), "c": "bad"}
	if ((id is String and id == "relic_curse") and (ch is String and ch == "return")):
		var g_4 = chainGold(1.5)
		var _o9 = L_GameData.S
		var _t10 = (J.n(J.g(_o9, "gold")) - J.n(g_4))
		J.sk_acc(_o9, "gold", _t10)
		J.fcall(end, [])
		return {"m": (("You leave " + J.s(g_4)) + " gold in the dust. The faces fade from the shadows."), "c": ""}
	if ((id is String and id == "relic_gift") and (ch is String and ch == "take")):
		var got = L_GamePhasesTown.gainSoul()
		var it_2 = chainGear()
		if P_ is Dictionary: P_["mana"] = L_GamePlayer.pMana()
		else: J.sk(P_, "mana", L_GamePlayer.pMana())
		J.fcall(end, [])
		return {"m": ((("The saint's gift: full mana" + (((((". A Soul (" + J.s((r.get("souls") if r is Dictionary else J.g(r, "souls")))) + "/") + J.s(L_GamePhasesTown.SOUL_MAX)) + ")") if (got is Array or got is Dictionary or (got and got == got)) else "")) + ((". Gear: " + J.s(J.g(J.gi(L_GameData.ITEM, (it_2.get("id") if it_2 is Dictionary else J.g(it_2, "id"))), "name"))) if (it_2 is Array or it_2 is Dictionary or (it_2 and it_2 == it_2)) else "")) + "."), "c": "ok"}
	if ((id is String and id == "deserter") and (ch is String and ch == "pay")):
		var g_5 = chainGold(0.8)
		var _o11 = L_GameData.S
		var _t12 = (J.n(J.g(_o11, "gold")) - J.n(g_5))
		J.sk_acc(_o11, "gold", _t12)
		J.fcall(go, ["paid"])
		return {"m": (("You pay the deserter " + J.s(g_5)) + " gold. He swears he will find you again."), "c": ""}
	if ((id is String and id == "deserter") and (ch is String and ch == "bread")):
		J.fcall(go, [("fedTrue" if (J.m_random() < 0.5) else "fedFalse")])
		return {"m": "You share your bread. The deserter eats like a wolf and slips away.", "c": ""}
	if ((id is String and id == "deserter_true") and (ch is String and ch == "take")):
		var g_6 = chainGold(2.0)
		var it_3 = chainGear()
		chainCoin(g_6)
		J.fcall(end, [])
		return {"m": ("The deserter's cache: " + J.s(chainLoot(g_6, it_3))), "c": "ok"}
	if ((id is String and id == "deserter_false") and (ch is String and ch == "fight")):
		var d_3 = chainHp(0.25)
		var xp_2 = chainXp()
		J.fcall(end, [])
		return {"m": (((("You fight your way out. It costs " + J.s(d_3)) + " HP; +") + J.s(xp_2)) + " XP."), "c": "bad"}
	if ((id is String and id == "deserter_false") and (ch is String and ch == "pay")):
		var g_7 = chainGold(1.2)
		var _o13 = L_GameData.S
		var _t14 = (J.n(J.g(_o13, "gold")) - J.n(g_7))
		J.sk_acc(_o13, "gold", _t14)
		J.fcall(end, [])
		return {"m": (("You buy the deserter off for " + J.s(g_7)) + " gold. You will not see him again."), "c": ""}
	return L_GameValley.valleyChain(id, ch, go, end)

static func chainsFix(g = null):
	if not J.has_key(g, "chains"):
		return null
	var C = ((g.get("chains") if g is Dictionary else J.g(g, "chains")) if ((J.t((g.get("chains") if g is Dictionary else J.g(g, "chains"))) and J.eq(J.typeof_((g.get("chains") if g is Dictionary else J.g(g, "chains"))), "object")) and not J.call_static("Array", "isArray", [(g.get("chains") if g is Dictionary else J.g(g, "chains"))])) else {})
	if g is Dictionary: g["chains"] = {}
	else: J.sk(g, "chains", {})
	var _f1 = func(id = null):
		return J.mc_includes(CHAIN_IDS, id)
	for id_1 in J.iter(J.mc_filter(J.call_static("Object", "keys", [C]), _f1)):
		var c = J.gi(C, id_1)
		if (not (c is Array or c is Dictionary or (c and c == c)) or (not J.eq(J.typeof_(c), "object"))):
			continue
			pass
		if J.eq((c.get("s") if c is Dictionary else J.g(c, "s")), "end"):
			J.si((g.get("chains") if g is Dictionary else J.g(g, "chains")), id_1, {"s": "end"})
			pass
		else:
			if (((J.t(J.gi(CHAIN_NEXT, (c.get("s") if c is Dictionary else J.g(c, "s")))) and J.eq(J.g(J.gi(L_GameGateRules.EVENTS, J.gi(CHAIN_NEXT, (c.get("s") if c is Dictionary else J.g(c, "s")))), "chain"), id_1)) and J.eq(J.typeof_((c.get("d") if c is Dictionary else J.g(c, "d"))), "number")) and J.is_finite_((c.get("d") if c is Dictionary else J.g(c, "d")))):
				J.si((g.get("chains") if g is Dictionary else J.g(g, "chains")), id_1, {"s": (c.get("s") if c is Dictionary else J.g(c, "s")), "d": J.m_floor((c.get("d") if c is Dictionary else J.g(c, "d")))})
				pass
		pass

static func mausN():
	var _f1 = func(e = null):
		return (e.get("maus") if e is Dictionary else J.g(e, "maus"))
	return (J.m_min_v([MAUS_MAX, J.length_(J.mc_filter((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), _f1))]) if ((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")))) else 0.0)

static func mausCost():
	var _t1 = J.gi(MAUS_COST, mausN())
	return (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else 0.0)

static func canMaus(e = null):
	var _t1 = (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") if J.t(((not J.t((e.get("maus") if e is Dictionary else J.g(e, "maus")))) if J.t((not not (e is Array or e is Dictionary or (e and e == e)))) else (not not (e is Array or e is Dictionary or (e and e == e))))) else ((not J.t((e.get("maus") if e is Dictionary else J.g(e, "maus")))) if J.t((not not (e is Array or e is Dictionary or (e and e == e)))) else (not not (e is Array or e is Dictionary or (e and e == e)))))
	var _t2 = (J.lt(mausN(), MAUS_MAX) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	return (J.ge(J.g(L_GameData.S, "gold"), mausCost()) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)

static func raiseMaus(i = null):
	var e = J.gi(((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else []), i)
	if not J.t(canMaus(e)):
		return false
	var _o1 = L_GameData.S
	var _t2 = (J.n(J.g(_o1, "gold")) - J.n(mausCost()))
	J.sk_acc(_o1, "gold", _t2)
	if e is Dictionary: e["maus"] = 1.0
	else: J.sk(e, "maus", 1.0)
	L_GamePlayer.tally("maus")
	L_GamePlayer.syncArmy()
	J.fcall(L_Scenes.sfx, ["raise"])
	return true

static func extraMul(m = null, k = null):
	return ((((((((J.n(J.add(1.0, (J.add(J.add(L_GameArmy.nameK((m.get("role") if m is Dictionary else J.g(m, "role"))), L_GameArmy.mfStat(m)), (0.0 if (k is String and k == "atk") else L_GameArmy.specHp(m))) if (m is Array or m is Dictionary or (m and m == m)) else 0.0))) * ((J.n(bondMul(m)) * J.n(L_GameAsc.ascReadK(m))) if (k is String and k == "atk") else ((J.n(J.add(J.add(J.add(1.0, L_GamePlayer.hv("head")), L_GamePlayer.hv("fallen")), L_GamePlayer.hv("insc"))) * J.n(L_GameTown2.townHpK(m))) * J.n(L_GamePlayer.hv("ascHp"))))) * (1.0 + (J.n(MAUS_K) * J.n(L_GamePlayer.hv("maus"))))) * J.n(J.add(1.0, L_GamePlayer.hv("chain")))) * J.n((J.add(J.add(1.0, L_GameRivalArc.RECL_K), (L_GameRivalArc.BOOK_K if J.t(L_GamePlayer.hv("book")) else 0.0)) if ((m is Array or m is Dictionary or (m and m == m)) and J.t((m.get("recl") if m is Dictionary else J.g(m, "recl")))) else 1.0))) * (((J.n(L_GamePlayer.hv("choir")) * J.n(L_GamePlayer.hv("night"))) * J.n(L_GamePlayer.hv("form"))) if (k is String and k == "atk") else 1.0)) * J.n(L_GameWorkshop.consK(m, k))) * J.n(J.add(1.0, L_GameLines.lineK(m)))) * J.n(L_GameMarks.mkPitScarK(m, k)))

static var _RE0 = J.re("^\\d+-\\d+$", "")
static var _RE1 = J.re("^\\d+$", "")

# Translated from src/ui-codex.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_UiCodex
extends RefCounted

static var CODEX = null
static var CDX_ROLE = null
static var CDX_DOT = null
static var CDX_REC = null
static var CX_PATHS = null
static var CX_ENT = null
static var CX_SEEN_KEY = null
static var CXS = null
static var H_CX = null

static func _top():
	CODEX = J.data("ui_codex", "CODEX")
	CDX_ROLE = J.data("ui_codex", "CDX_ROLE")
	CDX_DOT = {"poison": (((("From Venomous minions and the Grave Gas upgrade of Corpse Explosion. 15% of the poisoner's attack (Grave Gas: 15% of your Siphon) each turn for 3 turns. The " + J.s(J.g((L_GameProgression.CAPS.get("rot2") if L_GameProgression.CAPS is Dictionary else J.g(L_GameProgression.CAPS, "rot2")), "name"))) + " capstone poisons too: ") + J.s(J.m_round((J.n(L_GameProgression.CAP_BLOOM) * 100.0)))) + "% of your Siphon, 3 turns."), "bleed": (((("From an enemy striker's crit. 30% of its attack each turn for 2 turns. Your Strike with the " + J.s(J.gi(J.g((L_GameFaithStory.SKILL_MODS.get("edge") if L_GameFaithStory.SKILL_MODS is Dictionary else J.g(L_GameFaithStory.SKILL_MODS, "edge")), "b"), 0.0))) + " upgrade bleeds its target too, for ") + J.s(J.m_round((J.n(L_GameFaithStory.BLOODLET) * 100.0)))) + "% of the hit."), "burn": (((("From a Cinder Wave. 15% of the boss's attack each turn for 2 turns. " + J.s(J.g((L_GameSkillsMarket.TRAITS.get("cinderborn") if L_GameSkillsMarket.TRAITS is Dictionary else J.g(L_GameSkillsMarket.TRAITS, "cinderborn")), "name"))) + " minions burn their target too, for ") + J.s(J.m_round((J.n(L_GameGateRules.CINDER_K) * 100.0)))) + "% of their attack."), "blight": "Rot. From Necrotic minions (10% of their attack, 2 turns), Plaguebearer elites (20% of their attack, 2 turns) and the Grave Gas upgrade of Corpse Explosion (10% of your Siphon, 3 turns). It deals that damage each turn, and its bearer receives half the healing (an enemy mender's too). Black Eclipse makes your blight 20% stronger."}
	CDX_REC = J.data("ui_codex", "CDX_REC")
	CX_PATHS = J.data("ui_codex", "CX_PATHS")
	CX_ENT = {"&middot;": "·", "&amp;": "&", "&rarr;": "→", "&minus;": "−", "&quot;": "\"", "&#39;": "'", "&lt;": "<", "&gt;": ">", "&nbsp;": " "}
	CX_SEEN_KEY = "lotd-cx-seen"
	CXS = {}
	H_CX = J.data("ui_codex", "H_CX")
	var _f1 = func(c = null):
		return J.eq((c[0] if c is Array and c.size() > 0 else J.gi(c, 0.0)), "fusion")
	J.mc_splice(CODEX, (J.mc_findIndex(CODEX, _f1) + 1.0), 0.0, ["bonds", "Bonds"])
	var _f2 = func(c_1 = null):
		return J.eq((c_1[0] if c_1 is Array and c_1.size() > 0 else J.gi(c_1, 0.0)), "rooms")
	J.mc_splice(CODEX, (J.mc_findIndex(CODEX, _f2) + 1.0), 0.0, ["chains", "Event chains"])

static func cxRow(title = null, body = null, tag = null):
	return ((((("<div class=\"tt-row cx-row\"><div><h4>" + J.s(title)) + (((" <span class=\"u-tag\">" + J.s(tag)) + "</span>") if (tag is Array or tag is Dictionary or (tag and tag == tag)) else "")) + "</h4><div class=\"u-sub\">") + J.s(body)) + "</div></div></div>")

static func cxP(t = null):
	return (("<p class=\"help-p\">" + J.s(t)) + "</p>")

static func cxList(a = null):
	return (("<div class=\"items\">" + J.mc_join(a, "")) + "</div>")

static func metName(n = null):
	return (not not (J.t((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills"))) and J.gt(J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), n), 0.0)))

static func cxAskHTML():
	var _f1 = func(_p0 = null, i = null):
		var q = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		var L_ = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		var _f2 = func(_p0 = null):
			var k = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var t = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			var _f3 = func(c = null):
				return J.eq((c[0] if c is Array and c.size() > 0 else J.gi(c, 0.0)), k)
			var _t5 = (((("<li><button class=\"linkbtn\" data-a=\"cxpath\" data-k=\"" + J.s(i)) + "|") + J.s(k)) + "\">")
			var _f6 = func(c_1 = null):
				return J.eq((c_1[0] if c_1 is Array and c_1.size() > 0 else J.gi(c_1, 0.0)), k)
			var _t7 = J.mc_find(CODEX, _f6)
			var _f8 = func(c_2 = null):
				return J.eq((c_2[0] if c_2 is Array and c_2.size() > 0 else J.gi(c_2, 0.0)), k)
			var _f11 = func(c_3 = null):
				return J.eq((c_3[0] if c_3 is Array and c_3.size() > 0 else J.gi(c_3, 0.0)), k)
			var _t13 = ((_t5 + J.s(J.gi((_t7 if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else [k, k]), 1.0))) + "</button>")
			var _f14 = func(c_4 = null):
				return J.eq((c_4[0] if c_4 is Array and c_4.size() > 0 else J.gi(c_4, 0.0)), k)
			var _t16 = J.mc_toLowerCase(t)
			var _f17 = func(c_5 = null):
				return J.eq((c_5[0] if c_5 is Array and c_5.size() > 0 else J.gi(c_5, 0.0)), k)
			var _t18 = J.mc_find(CODEX, _f17)
			return ((_t13 + ("" if J.eq(_t16, J.mc_toLowerCase(J.gi((_t18 if (_t18 is Array or _t18 is Dictionary or (_t18 and _t18 == _t18)) else [k, k]), 1.0))) else ((" <span class=\"u-sub\">" + J.s(t)) + "</span>"))) + "</li>")
		return (((("<div class=\"cx-q1\"><p class=\"group-h\">" + J.s(q)) + "</p><ol class=\"cx-path\">") + J.mc_join(J.mc_map(L_, _f2), "")) + "</ol></div>")
	return (((J.s(cxP("If you came with a question, start here: each one walks a few pages in order. Every page of the Codex is listed under the questions.")) + "<div class=\"cx-ask\">") + J.mc_join(J.mc_map(CX_PATHS, _f1), "")) + "</div>")

static func cxPathStrip(k = null):
	var P_ = J.gi(CX_PATHS, (L_UiIcons.ui.get("cxp") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "cxp")))
	if not (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)):
		return ""
		pass
	var _f1 = func(x = null):
		return J.eq((x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0)), k)
	var i = J.mc_findIndex((P_[1] if P_ is Array and P_.size() > 1 else J.gi(P_, 1.0)), _f1)
	if J.lt(i, 0.0):
		return ""
		pass
	var nx = J.gi((P_[1] if P_ is Array and P_.size() > 1 else J.gi(P_, 1.0)), J.add(i, 1.0))
	var _f2 = func(x_1 = null):
		var _f3 = func(c = null):
			return J.eq((c[0] if c is Array and c.size() > 0 else J.gi(c, 0.0)), x_1)
		var _t4 = J.mc_find(CODEX, _f3)
		return J.gi((_t4 if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else [x_1, x_1]), 1.0)
	var nm = _f2
	return (((((((((("<p class=\"q-note cx-strip\"><b>" + J.s((P_[0] if P_ is Array and P_.size() > 0 else J.gi(P_, 0.0)))) + "</b> <span>") + J.s(J.add(i, 1.0))) + " of ") + J.s(J.length_((P_[1] if P_ is Array and P_.size() > 1 else J.gi(P_, 1.0))))) + ": ") + J.s(J.gi(J.gi((P_[1] if P_ is Array and P_.size() > 1 else J.gi(P_, 1.0)), i), 1.0))) + ".</span> ") + ((((((("<button class=\"linkbtn\" data-a=\"cxpath\" data-k=\"" + J.s((L_UiIcons.ui.get("cxp") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "cxp")))) + "|") + J.s((nx[0] if nx is Array and nx.size() > 0 else J.gi(nx, 0.0)))) + "\">Then: ") + J.s(J.fcall(nm, [(nx[0] if nx is Array and nx.size() > 0 else J.gi(nx, 0.0))]))) + "</button>") if (nx is Array or nx is Dictionary or (nx and nx == nx)) else "<button class=\"linkbtn\" data-a=\"cx\" data-k=\"ask\">Back to the questions</button>")) + "</p>")

static func codexSection(k = null):
	if (k is String and k == "ask"):
		return cxAskHTML()
		pass
	if (k is String and k == "road"):
		return L_GamePacing.roadHTML()
		pass
	if (k is String and k == "capstones"):
		return L_UiProgression.cxCapHTML()
		pass
	if (k is String and k == "pacts"):
		return L_UiProgression.cxPactHTML()
		pass
	var _f1 = func(v = null):
		return (J.s(J.m_round((J.n(v) * 100.0))) + "%")
	var pct_ = _f1
	if (k is String and k == "basics"):
		var _f2 = func(s = null):
			return cxRow(J.gi(J.gi(L_GameData.STATL, s), 0.0), (("Can appear as a bonus line." if J.t(J.gi(L_GameData.ROLL_KEYS, s)) else "Only on base stats and uniques.") + (" Measured in percent." if J.t(J.gi(J.gi(L_GameData.STATL, s), 1.0)) else "")))
		var _f3 = func(k_1 = null):
			return cxRow(J.g(J.gi(L_GameAsc.ASC_RULES, k_1), "name"), ((J.s(J.g(J.gi(L_GameAsc.ASC_RULES, k_1), "desc")) + " ") + J.s(J.g(J.gi(L_GameAsc.ASC_RULES, k_1), "rew"))), ("Chosen" if J.mc_includes(L_GameAsc.ascRules(), k_1) else ""))
		var _f4 = func(t = null):
			return cxRow((t.get("name") if t is Dictionary else J.g(t, "name")), (((((J.s((t.get("at") if t is Dictionary else J.g(t, "at"))) + " kills") + (((" (" + J.s((t.get("bossAt") if t is Dictionary else J.g(t, "bossAt")))) + " for bosses, Tower wardens and secret masters)") if ((t.get("bossAt") if t is Dictionary else J.g(t, "bossAt")) != null) else "")) + ". ") + J.s(L_GameData.masteryGives(t))) + "."))
		var _f5 = func(R = null, i = null):
			return cxRow(("Rank " + J.s(J.gi(L_GameData.RANKS, i))), (((((((((((("Vane Abbey alone, opened by its keys" if J.eq(i, L_GameData.ABBEY) else (("Your rank at level " + J.s((R.get("unlock") if R is Dictionary else J.g(R, "unlock")))) + "+")) + ". Rank ") + J.s(J.gi(L_GameData.RANKS, i))) + " foes have ") + J.s((R.get("hp") if R is Dictionary else J.g(R, "hp")))) + "x HP and ") + J.s((R.get("atk") if R is Dictionary else J.g(R, "atk")))) + "x attack, give ") + J.s((R.get("xp") if R is Dictionary else J.g(R, "xp")))) + "x XP and are ") + J.s((R.get("pen") if R is Dictionary else J.g(R, "pen")))) + "% harder to raise."))
		return (((((((((((((((((((((((((((((((J.s(J.add(J.add(cxP((((((((((((((("A day has " + J.s(L_GameData.WATCHES)) + " watches. Entering a gate or the Tower uses one; when the last is spent the day ends. The daily quest asks you to defeat ") + J.s((L_GameData.QUEST.get("kills") if L_GameData.QUEST is Dictionary else J.g(L_GameData.QUEST, "kills")))) + " foes, clear ") + J.s((L_GameData.QUEST.get("rooms") if L_GameData.QUEST is Dictionary else J.g(L_GameData.QUEST, "rooms")))) + " rooms (gate rooms or Tower floors) and clear ") + J.s((L_GameData.QUEST.get("clears") if L_GameData.QUEST is Dictionary else J.g(L_GameData.QUEST, "clears")))) + " dungeon. Finish it for ") + J.s(L_GameData.QUEST_PTS)) + " stat point") + ("s" if J.gt(L_GameData.QUEST_PTS, 1.0) else "")) + " and ") + J.s(J.fcall(pct_, [L_GameData.QUEST_XP]))) + " of a level in XP. Leave it unfinished and it simply lapses at dawn, at no cost.")), cxP((((((((("Each level gives 3 stat points and 1 skill point. Falling in a fight loses that room's spoils and " + J.s(J.fcall(pct_, [(L_GameData.DIFF.get("deathXp") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "deathXp"))]))) + " of a level in XP. Going on to the next room heals ") + J.s(J.fcall(pct_, [(L_GameData.DIFF.get("heal") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "heal"))]))) + " of your HP, restores ") + J.s(J.fcall(pct_, [(L_GameData.DIFF.get("mana") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "mana"))]))) + " of your mana and heals your minions ") + J.s(J.fcall(pct_, [(L_GameData.DIFF.get("mheal") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "mheal"))]))) + "."))), cxP("After a fall in a gate room, a Tower floor or the Rift, Retry on the defeat screen starts that room over as it began: the same foes at full strength, you and your army as you stood when you entered, and no watch spent. The XP loss stands, potions you drank stay drunk, and the defeat screen names the blow that felled you. Sieges, Trials and rooms the rival stood in cannot be retried."))) + "<p class=\"group-h\">Stats</p>") + J.s(cxList([cxRow("Strength", (((((((((("Strike damage: 3 + 2.2 per point + your level + gear. Also " + J.s(L_GamePlayer.STR_CRIT)) + "% crit chance per point (up to ") + J.s(L_GamePlayer.STR_CRIT_CAP)) + "%), 1% of foe armor pierced by Strike per ") + J.s(L_GamePlayer.STR_PEN)) + " points (up to ") + J.s(L_GamePlayer.STR_PEN_CAP)) + "%), and ") + J.s(L_GamePlayer.STR_MINION)) + "% minion attack per point.")), cxRow("Constitution", (((((((((((("Max HP: 24 + " + J.s(L_GamePlayer.CON_HP)) + " per point + 4 per level + gear. Also ") + J.s(L_GamePlayer.CON_DR)) + "% less damage taken per point (up to ") + J.s(L_GamePlayer.CON_DR_CAP)) + "%), ") + J.s(L_GamePlayer.CON_HEAL)) + "% more healing received per point (up to ") + J.s(L_GamePlayer.CON_HEAL_CAP)) + "%) and ") + J.s(L_GamePlayer.CON_MINION)) + "% minion max HP per point.")), cxRow("Intelligence", (((("Mana (6 per point), Soul Siphon (2.8 per point), Bone Ward (3 per point), " + J.s(L_GamePlayer.INT_SKILL)) + "% skill damage per point (Bone Spear, Corpse Explosion, Grave Chill and Reap) and ") + J.s(L_GamePlayer.INT_MINION)) + "% minion attack per point.")), cxRow("Will", (((((("Mana (3 per point), one army slot per 2.5 points, " + J.s(L_GameRuns.RAISE_WILL)) + "% raise chance per point, 2% minion power per point, and ") + J.s(L_GameRuns.SHATTER_WILL)) + "% less chance per point that a downed minion shatters (never below ") + J.s(L_GameRuns.SHATTER_MIN)) + "%).")), cxRow("Endurance", (((((("Past turn " + J.s(L_GameData.ENDURE_FROM)) + " of a fight, you and your army deal ") + J.s((J.n(L_GameData.CON_ENDURE) * 100.0))) + "% more damage per 10 Constitution for every further turn, up to +") + J.s(J.m_round((J.n(L_GameData.CON_ENDURE_CAP) * 100.0)))) + "%. Gates rarely last that long; the Tower, the Rift, secret masters and sieges do.")), cxRow("Command", ((((((((("Your army's power is the average attack and max HP of its " + J.s(L_GamePlayer.CMD_TOP)) + " strongest minions; empty places count as nothing. Strike gains ") + J.s(L_GamePlayer.CMD_STR)) + "% of that attack per Strength point, Soul Siphon and the skills built on it ") + J.s(L_GamePlayer.CMD_INT)) + "% per Intelligence point, and max HP ") + J.s(L_GamePlayer.CMD_CON)) + "% of that HP per Constitution point. It is measured as each room begins and in town, so it holds through a fight.") + (((((((" Now: +" + J.s(L_GamePlayer.cmdAtk())) + " Strike, +") + J.s(L_GamePlayer.cmdSiph())) + " Siphon, +") + J.s(L_GamePlayer.cmdHp())) + " max HP.") if J.t(J.g(L_GamePlayer.cmd(), "a")) else ""))), cxRow("Limits", (("Strike crits 10% of the time before Strength, gear and skills. All your damage reduction together (Constitution, titles, sets, faith and Calcified Hide) stops at " + J.s(L_GamePlayer.DR_CAP)) + "%."))]))) + "<p class=\"group-h\">Everything gear can give</p>") + J.s(cxList(J.mc_map(J.call_static("Object", "keys", [L_GameData.STATL]), _f2)))) + "<p class=\"group-h\">New Game+</p>") + J.s(cxP((((("Clear the Throne of Ash and Settings offers New Game+: start again at level 1 with your titles, bestiary, story and one unique of your choice. Foes get " + J.s(J.m_round((J.n(L_GameData.NGP_FOE) * 100.0)))) + "% more HP and attack and pay ") + J.s(J.m_round((J.n(L_GameData.NGP_REWARD) * 100.0)))) + "% more XP and gold, and each New Game+ stacks.")))) + "<p class=\"group-h\">Ascension</p>") + J.s(cxP("Each New Game+ is an ascension level. Starting a cycle, pick one rule from three: it makes one thing harder and pays for it, and it stays for every later cycle. The three on offer are fixed for each level. The Quiet Valley draws no rule; the Keeper's Cycle takes two from four."))) + J.s(cxList(J.mc_map(L_GameAsc.ASC_IDS, _f3)))) + "<p class=\"group-h\">Rewritten gates</p>") + J.s(cxP((("Every ascension cycle but the Quiet Valley, the Ledger writes over one gate, never the same twice in a row. Its boss returns in Ledger form: in its second phase from the start, with a move borrowed from another gate's boss, its heart paid twice. Two of its kinds come back Ink-Wet, with another kit, " + J.s(J.m_round(((J.n(L_GameAsc.RW_HP) - 1.0) * 100.0)))) + "% more HP and twice the trophies. The gate card shows the seal.")))) + J.s((cxP((("This cycle: " + J.s(J.g(J.gi(L_GameData.DUNGEONS, L_GameAsc.rwGate()), "name"))) + (", cleared." if J.t(J.g(J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "rw"), "clr")) else "."))) if J.ge(L_GameAsc.rwGate(), 0.0) else ""))) + "<p class=\"group-h\">Carries</p>") + J.s(cxP((((("Besides the unique, one more thing crosses into a new cycle (two into the Quiet Valley): a trait from one of your minions, given to your first raise; a building at level " + J.s(L_GameAsc.CARRY_BUILD)) + "; a Riftborn piece at half its depth; or a heartforged piece with its lines at ") + J.s(J.m_round((J.n(L_GameAsc.CARRY_HF) * 100.0)))) + "%.")))) + "<p class=\"group-h\">Bestiary</p>") + J.s(cxP((("Defeat " + J.s(L_GameData.KNOW_AT)) + " of one kind of foe to study it: its drop table opens in the bestiary. Foes you have not met stay hidden, here and there.")))) + "<p class=\"group-h\">Mastery</p>") + J.s(cxP("Keep killing one kind of foe and you master it. Elites count as their base kind. New Game+ keeps the bestiary, so mastery carries over."))) + J.s(cxP((("Bosses, Tower wardens and secret masters need far fewer kills. With the " + J.s(J.gi(J.g((L_GameFaithStory.SKILL_MODS.get("scholar") if L_GameFaithStory.SKILL_MODS is Dictionary else J.g(L_GameFaithStory.SKILL_MODS, "scholar")), "b"), 0.0))) + " upgrade of Forbidden Lore every second kill counts twice. The bestiary shows each kind's tier and how far it is to the next.")))) + J.s(cxList(J.mc_map(L_GameData.MASTERY, _f4)))) + "<p class=\"group-h\">What the Ledger tells you</p>") + J.s(cxP("The better you know a kind of foe, the more its card tells you in battle; its intent's tooltip carries the detail. Each tier keeps what the ones before it show."))) + J.s(cxList([cxRow("Unknown", "What it will do next, and to whom."), cxRow("Studied", "About how hard its blow lands, after your damage reduction and ward, and whether it can crit."), cxRow("Known", "Its move after that, marked then likely, and its elite affixes explained."), cxRow("Mastered", "The damage of a boss's signature move, and on whom it falls."), cxRow("Ledgered", "The answers you still hold for boss moves and heavy blows on you.")]))) + J.s(cxP("The doors between rooms read the same way. When most of a gate's kinds are Studied, a fight or bloodied-arch door names the foes behind it, the elite and its affixes; when most are Known, their rows and levels too. Once the gate's master is Ledgered, its door names the signature move and what answers it."))) + J.s(cxP("Orders always show what they would do now: Taunt how many planned blows it pulls, Bone Shield the ward it adds, Focus breaks this on a charging boss, and Execute on foes below 40% HP."))) + "<p class=\"group-h\">Lore</p>") + J.s(cxP((((((((((((("The Ledger tells its story in four acts as you play, and " + J.s((float(L_GameFaithStory.LORE_PAGES.size()) if L_GameFaithStory.LORE_PAGES is Array else J.length_(L_GameFaithStory.LORE_PAGES)))) + " torn pages tell its history in order. Bosses (") + J.s(J.fcall(pct_, [(L_GameFaithStory.PAGE_CHANCE.get("boss") if L_GameFaithStory.PAGE_CHANCE is Dictionary else J.g(L_GameFaithStory.PAGE_CHANCE, "boss"))]))) + "), Tower wardens (") + J.s(J.fcall(pct_, [(L_GameFaithStory.PAGE_CHANCE.get("warden") if L_GameFaithStory.PAGE_CHANCE is Dictionary else J.g(L_GameFaithStory.PAGE_CHANCE, "warden"))]))) + "), elites (") + J.s(J.fcall(pct_, [(L_GameFaithStory.PAGE_CHANCE.get("elite") if L_GameFaithStory.PAGE_CHANCE is Dictionary else J.g(L_GameFaithStory.PAGE_CHANCE, "elite"))]))) + ") and sealed coffers (") + J.s(J.fcall(pct_, [(L_GameFaithStory.PAGE_CHANCE.get("coffer") if L_GameFaithStory.PAGE_CHANCE is Dictionary else J.g(L_GameFaithStory.PAGE_CHANCE, "coffer"))]))) + ") may hold the next page, and secret masters always do; page N waits until level ") + J.s(L_GameFaithStory.PAGE_LV(0.0))) + " + 3 per page. Read them on the Story page.")))) + "<p class=\"group-h\">Saving</p>") + J.s(cxP((((("The game saves itself after every action. Settings holds " + J.s(L_GamePlayer.SLOTS_N)) + " save slots, save codes and save files, and the first save of each day is kept as a backup (") + J.s(L_GamePlayer.BAK_N)) + " days back).")))) + "<p class=\"group-h\">Ranks</p>") + J.s(cxList(J.mc_map(L_GameData.RK, _f5))))
		pass
	if (k is String and k == "raising"):
		var _f6 = func(t_1 = null):
			return (t_1.get("raise") if t_1 is Dictionary else J.g(t_1, "raise"))
		var _f7 = func(t_2 = null):
			return (((J.s((t_2.get("name") if t_2 is Dictionary else J.g(t_2, "name"))) + " ") + J.s((t_2.get("raise") if t_2 is Dictionary else J.g(t_2, "raise")))) + "%")
		var _f8 = func(R_1 = null, i_1 = null):
			return (((J.s(J.gi(L_GameData.RANKS, i_1)) + " ") + J.s((R_1.get("pen") if R_1 is Dictionary else J.g(R_1, "pen")))) + "%")
		var _f9 = func(k_2 = null):
			return ((((J.s(J.g(J.gi(L_GameGateRules.CORPSE_CONDS, k_2), "name")) + " ") + ("+" if J.gt(J.g(J.gi(L_GameGateRules.CORPSE_CONDS, k_2), "raise"), 0.0) else "")) + J.s(J.g(J.gi(L_GameGateRules.CORPSE_CONDS, k_2), "raise"))) + "%")
		var _f10 = func(k_3 = null):
			var K = J.gi(L_GameGateRules.CORPSE_CONDS, k_3)
			var T_ = J.gi(L_GameSkillsMarket.TRAITS, (K.get("trait") if K is Dictionary else J.g(K, "trait")))
			return cxRow((K.get("name") if K is Dictionary else J.g(K, "name")), ((((J.s((K.get("when") if K is Dictionary else J.g(K, "when"))) + " Rises ") + J.s((T_.get("name") if T_ is Dictionary else J.g(T_, "name")))) + ": ") + J.s((T_.get("desc") if T_ is Dictionary else J.g(T_, "desc")))), ((("+" if J.gt((K.get("raise") if K is Dictionary else J.g(K, "raise")), 0.0) else "") + J.s((K.get("raise") if K is Dictionary else J.g(K, "raise")))) + "%"))
		return ((((((((((((J.s(J.add(cxP((((((((((((((((("After a room, every foe that fell leaves a body. Raising one costs mana and can fail: the chance starts at " + J.s(L_GameRuns.RAISE_BASE)) + "% and rises with Will (") + J.s(L_GameRuns.RAISE_WILL)) + "% a point), your level above the body's, gear, the Ossuary and Master of Bones. Deeper ranks are harder to raise; elites cost ") + J.s(L_GameRuns.RAISE_ELITE)) + "% and bosses ") + J.s(L_GameRuns.RAISE_BOSS)) + "%. Each boss already in your army or Reserve takes ") + J.s(L_GameRuns.RAISE_BOSS_EACH)) + "% more off a boss body. Odds stay between ") + J.s(L_GameRuns.RAISE_MIN)) + "% and ") + J.s(L_GameRuns.RAISE_MAX)) + "% (") + J.s(L_GameRuns.SALT_CAP)) + "% with salts).")), cxP((((("Grave Salts add " + J.s(L_GameRuns.SALT_BONUS)) + "% to one attempt. A wounded straggler between rooms can be raised for free at +") + J.s(L_GameGateRules.STRAGGLER_BONUS)) + "%. Bodies you do not raise before moving on are gone. \"Raise the best\" on the raise screen tries every body, most valuable first.")))) + "<p class=\"group-h\">How the chance is made</p>") + J.s(cxList([cxRow("Adds", (((((((((((((("Each Will point adds " + J.s(L_GameRuns.RAISE_WILL)) + "%; each level you stand above the body ") + J.s(L_GameRuns.RAISE_LV)) + "% (and it takes ") + J.s(L_GameRuns.RAISE_LV)) + "% per level below it); Raise chance on gear; each rank of Master of Bones 4%; each Ossuary level ") + J.s(L_GamePhasesTown.B_OSS)) + "%; the ") + J.s(J.g((L_GameGateRules.OMENS.get("paletide") if L_GameGateRules.OMENS is Dictionary else J.g(L_GameGateRules.OMENS, "paletide")), "name"))) + " ") + J.s(L_GameGateRules.OMEN_RAISE)) + "%; and its kind's mastery: ") + J.mc_join(J.mc_map(J.mc_filter(L_GameData.MASTERY, _f6), _f7), ", ")) + ".")), cxRow("Takes away", (((((((("By the body's rank: " + J.mc_join(J.mc_map(L_GameData.RK, _f8), ", ")) + ". An elite ") + J.s(L_GameRuns.RAISE_ELITE)) + "% more, a boss ") + J.s(L_GameRuns.RAISE_BOSS)) + "%. Each boss already in your army or Reserve takes ") + J.s(L_GameRuns.RAISE_BOSS_EACH)) + "% more off a boss body.")), cxRow("Caps", (((((((((((((("The total stays between " + J.s(L_GameRuns.RAISE_MIN)) + "% and ") + J.s(L_GameRuns.RAISE_MAX)) + "%. Grave Salts add ") + J.s(L_GameRuns.SALT_BONUS)) + "% (") + J.s(L_GameFaithStory.SENSE_SALT)) + "% with ") + J.s(J.gi(J.g((L_GameFaithStory.SKILL_MODS.get("thrift") if L_GameFaithStory.SKILL_MODS is Dictionary else J.g(L_GameFaithStory.SKILL_MODS, "thrift")), "b"), 0.0))) + ") and may lift it to ") + J.s(L_GameRuns.SALT_CAP)) + "%. You carry up to ") + J.s(L_GameRuns.SALT_MAX)) + "; the market sells them, and Buy max takes as many as you can carry and afford.")), cxRow("How it died", (("A body's condition adds or takes: " + J.mc_join(J.mc_map(J.call_static("Object", "keys", [L_GameGateRules.CORPSE_CONDS]), _f9), ", ")) + ".")), cxRow("One soul per boss", L_GameRuns.SOUL_BOUND), cxRow("First raise", "The first raise of a new save always answers."), cxRow("Mana", (((("8 mana, 3 more per rank of the body and 4 more for a boss. Corpse Thrift, " + J.s(J.gi(J.g((L_GameFaithStory.SKILL_MODS.get("mastery") if L_GameFaithStory.SKILL_MODS is Dictionary else J.g(L_GameFaithStory.SKILL_MODS, "mastery")), "b"), 0.0))) + " and ") + J.s(J.gi(J.mc_split((L_GameData.FLAGS.get("cheapraise") if L_GameData.FLAGS is Dictionary else J.g(L_GameData.FLAGS, "cheapraise")), ":"), 0.0))) + " make it cheaper; a straggler costs nothing."))]))) + "<p class=\"group-h\">How they died</p>") + J.s(cxP("How a foe dies marks its body. Each body has at most one condition, the first that fits in this order. It changes the raise chance, and the minion rises with the condition's trait in place of its random one (a boss still rolls a second trait, and an elite still keeps an affix)."))) + J.s(cxList(J.mc_map(J.call_static("Object", "keys", [L_GameGateRules.CORPSE_CONDS]), _f10)))) + J.s(cxP((((((((("Minions keep the level they had, share half of each room's XP, and grow up to two levels above you. One downed in a fight shatters when the room ends " + J.s(L_GameRuns.SHATTER_BASE)) + "% of the time, ") + J.s(L_GameRuns.SHATTER_WILL)) + "% less per Will point (never below ") + J.s(L_GameRuns.SHATTER_MIN)) + "%); Grave-bound minions, the ") + J.s(J.gi(J.mc_split((L_GameData.FLAGS.get("bonebank") if L_GameData.FLAGS is Dictionary else J.g(L_GameData.FLAGS, "bonebank")), ":"), 0.0))) + " power and siege nights stop it. Otherwise it binds back together. Released or shattered gear-bearers return their gear to your bag.")))) + "<p class=\"group-h\">Memorial</p>") + J.s(cxP((("A minion that shatters or falls on a raid is written into the Memorial on the Ledger; the released are not. Once a day, in town, honour one of the Greater or older for about the gold of one Bone Altar level: the living army has +" + J.s(J.m_round((J.n(L_GamePhasesTown.MEM_HP) * 100.0)))) + "% max HP until dawn.")))) + J.s(cxP((((((((("In town you may also carve a headstone over any name there and raise it tier by tier with gold. The first tier costs " + J.s(L_GamePhasesTown.HEAD_GOLD)) + " gold and each further tier of that stone costs ") + J.s(L_GamePhasesTown.HEAD_GROW)) + " times the last. Every tier of every headstone gives your minions about +") + J.s((J.n(L_GamePhasesTown.HEAD_K) * 100.0))) + "% max HP for good, less and less the more you carve, never past +") + J.s(J.m_round((J.n(L_GamePhasesTown.HEAD_CAP) * 100.0)))) + "% in all.")))) + J.s(cxP((((((("You may also raise a mausoleum over a name there, at most " + J.s(L_GameFaithStory.MAUS_MAX)) + ", for ") + J.mc_join(L_GameFaithStory.MAUS_COST, ", ")) + " gold in turn. Each gives every minion +") + J.s(J.m_round((J.n(L_GameFaithStory.MAUS_K) * 100.0)))) + "% max HP and attack for good, kept through New Game+.")))) + J.s(cxList([cxRow("Army slots", (("1, plus one per 2.5 Will, one per 4 levels, gear and the Crypt. At most " + J.s(L_GamePlayer.ARMY_CAP)) + ", plus the Crypt's levels.")), cxRow("Gear-bearers", "Armed foes (marked Armed) can wear a weapon, armor and relic from your bag once raised."), cxRow("Bone Altar", "Gold raises a minion one level at once, never past your level + 2."), cxRow("Reserve", (((("Opens with the Necropolis: " + J.s(L_GamePlayer.RESERVE_BASE)) + " places, +") + J.s(L_GamePlayer.RESERVE_CRYPT)) + " per Crypt level. Minions in the Reserve do not fight, take damage or earn XP, and keep their gear. Moving one is free, in town; a full army can raise straight into it."))]))) + "<div class=\"btns\"><button class=\"btn small\" data-a=\"cx\" data-k=\"army\">Army</button><button class=\"btn small\" data-a=\"cx\" data-k=\"reserve\">Reserve</button><button class=\"btn small\" data-a=\"cx\" data-k=\"fusion\">Fusion</button></div>")
		pass
	if (k is String and k == "faith"):
		var _f11 = func(k_4 = null):
			var F = J.gi(L_GamePantheon.FAITH, k_4)
			var _f12 = func(b = null, i_2 = null):
				return (((("<br><b>Rank " + J.s(J.add(i_2, 1.0))) + ":</b> ") + J.s((b.get("t") if b is Dictionary else J.g(b, "t")))) + ".")
			var _f13 = func(o = null):
				return J.g(J.gi(L_GameGateRules.OMENS, o), "name")
			return cxRow((F.get("name") if F is Dictionary else J.g(F, "name")), ((((((((((((((((J.s((F.get("domain") if F is Dictionary else J.g(F, "domain"))) + ". ") + J.s((F.get("about") if F is Dictionary else J.g(F, "about")))) + "<br><b>Vow:</b> ") + J.s((F.get("vow") if F is Dictionary else J.g(F, "vow")))) + "<br><b>Deeds:</b> ") + J.s((F.get("deeds") if F is Dictionary else J.g(F, "deeds")))) + J.mc_join(J.mc_map(J.gi(L_GamePantheon.BOONS, k_4), _f12), "")) + "<br><b>Omens:</b> ") + J.mc_join(J.mc_map(L_GamePantheon.godOmens(k_4), _f13), ", ")) + ".<br><b>Temple chapel:</b> ") + J.s(J.g(J.gi(L_GamePantheon.CHAPELS, k_4), "name"))) + ": ") + J.s(J.g(J.gi(L_GamePantheon.CHAPELS, k_4), "d"))) + ".<br><b>The town:</b> ") + J.s(J.gi(L_GamePantheon.GOD_TOWN, k_4))) + "."), ("Sworn" if J.eq(L_GamePantheon.faithOf(), k_4) else ""))
		return J.add(J.add(J.add(cxP((((((((("Once " + J.s((L_GamePhasesTown.OPEN_AT.get("faith") if L_GamePhasesTown.OPEN_AT is Dictionary else J.g(L_GamePhasesTown.OPEN_AT, "faith")))) + " gates are cleared, from level ") + J.s(L_GamePantheon.FAITH_LV)) + ", the Pantheon on the Necropolis takes an oath to one of five Old Gods, or to none (the Profane path). Devotion is earned by deeds your god likes; every ") + J.s(L_GamePantheon.DEV_STEP)) + " points is a rank, up to ") + J.s(L_GamePantheon.DEV_RANKS)) + ", and each rank opens a boon. Each god asks a vow: break it and you lose a rank and that day's devotion (once a day). Renouncing costs 100 gold per level and starts devotion over. Swearing and renouncing happen in town.")), cxP((((((("In about " + J.s(J.fcall(pct_, [L_GameGateRules.FAITH_EVENT]))) + " of the events between rooms a sworn necromancer meets a shrine: their own god's (pray: heal, refill mana, +") + J.s(L_GamePantheon.DEV_SHRINE)) + " devotion), or another god's, which offers a conversion (that god, keeping ") + J.s(J.fcall(pct_, [L_GamePantheon.CONVERT_KEEP]))) + " of your devotion points). The Profane may desecrate another god's shrine instead."))), cxList(J.mc_map(L_GamePantheon.GODS, _f11))), L_GamePantheon.godsReachCx())
		pass
	if (k is String and k == "omens"):
		var _f14 = func(o_1 = null):
			return cxRow(J.g(J.gi(L_GameGateRules.OMENS, o_1), "name"), (J.s(J.g(J.gi(L_GameGateRules.OMENS, o_1), "desc")) + (((" Only " + J.s(J.g(J.gi(L_GamePantheon.FAITH, J.g(J.gi(L_GameGateRules.OMENS, o_1), "god")), "short"))) + " calls it.") if J.t(J.g(J.gi(L_GameGateRules.OMENS, o_1), "god")) else "")), ("Today" if J.eq(L_GameGateRules.omen(), o_1) else ("Tomorrow" if (J.t(L_GamePantheon.forecast()) and J.eq(J.g(L_GamePantheon.forecast(), "id"), o_1)) else "")))
		return J.add(J.add(cxP((((("Once you have cleared a gate, about " + J.s(J.fcall(pct_, [L_GameGateRules.OMEN_CHANCE]))) + " of dawns bring an omen. It lasts the whole day and touches every gate, the Tower and the Rift, but never a siege or a Trial. Today: ") + J.s((J.g(J.gi(L_GameGateRules.OMENS, L_GameGateRules.omen()), "name") if J.t(L_GameGateRules.omen()) else "no omen"))) + ".")), cxP((((("A sworn necromancer sees tomorrow's omen a day ahead. Once a day they may spend " + J.s(L_GamePantheon.CALL_COST)) + " devotion (a rank, or the points past rank ") + J.s(L_GamePantheon.DEV_RANKS)) + ") to call one of their god's two omens for tomorrow, or to ward off the omen foreseen. The Temple at level 5 makes one call a week free. The Profane cannot ward, but once a week calls a random omen for free. Long Night, Rot Bloom and Choir Night never come at dawn: only a god calls them."))), cxList(J.mc_map(J.call_static("Object", "keys", [L_GameGateRules.OMENS]), _f14)))
		pass
	if (k is String and k == "roles"):
		var _f15 = func(r = null):
			return cxRow(J.g(J.gi(L_GameData.ROLES, r), "label"), ((J.s(J.g(J.gi(L_GameData.ROLES, r), "text")) + " ") + J.s(J.gi(CDX_ROLE, r))))
		return (((J.s(J.add(cxP("Every creature, yours or the enemy's, has one of four roles."), cxList(J.mc_map(J.call_static("Object", "keys", [L_GameData.ROLES]), _f15)))) + "<p class=\"group-h\">Rows</p>") + J.s(cxP("Every fighter stands in the front row or the back row. Your vanguards and reapers start in front; strikers, menders and you stand at the back. Out of battle, move a minion forward or back on the Army page. Among foes, bosses, vanguards and reapers stand in front."))) + J.s(cxList([cxRow("Melee", "Vanguards and reapers fight up close. While the other side has anyone standing in its front row, they can only strike that row. So enemy melee cannot reach you while one of your minions holds the front, and your vanguards and reapers hit the weakest foe in front when your target stands at the back."), cxRow("Reach", "Strikers, menders and bosses reach any row, with the usual odds. Your Strike, skills and ultimate always hit the foe you choose."), cxRow("Back-row melee", (("A vanguard or reaper you move to the back row is safe from enemy melee while your front holds, but it strikes over the line for only " + J.s(J.fcall(pct_, [L_GameGateRules.BACK_MELEE]))) + " of its damage, cleave included.")), cxRow("Soul Tether", (J.s(L_GameFaithStory.TETHER_TXT) + " A broken front leaves you bare, so keep someone sturdy in it.")), cxRow("What ignores rows", "Taunt pulls every blow onto your vanguards, wherever they stand. Cleaves, blasts and other splash damage hit every row, and so do boss moves.")])))
		pass
	if (k is String and k == "minions"):
		var _f16 = func(D_ = null, di = null):
			var lv = J.g(J.gi(L_GameData.RK, di), "lv")
			var _f17 = func(t_3 = null):
				return {"n": (t_3[0] if t_3 is Array and t_3.size() > 0 else J.gi(t_3, 0.0)), "role": (t_3[1] if t_3 is Array and t_3.size() > 1 else J.gi(t_3, 1.0)), "hf": (t_3[2] if t_3 is Array and t_3.size() > 2 else J.gi(t_3, 2.0)), "af": (t_3[3] if t_3 is Array and t_3.size() > 3 else J.gi(t_3, 3.0)), "boss": false}
			var list = J.mc_concat(J.mc_map((D_.get("mobs") if D_ is Dictionary else J.g(D_, "mobs")), _f17), [{"n": J.gi((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")), 0.0), "role": J.gi((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")), 1.0), "hf": 1.0, "af": 1.0, "boss": true}])
			var _f18 = func(x = null):
				var met = (not not (J.t((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills"))) and J.t(J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), (x.get("n") if x is Dictionary else J.g(x, "n"))))))
				if not (met is Array or met is Dictionary or (met and met == met)):
					return cxRow("???", "Not met yet.")
					pass
				var st = L_GamePlayer.mobStats(di, lv, (x.get("hf") if x is Dictionary else J.g(x, "hf")), (x.get("af") if x is Dictionary else J.g(x, "af")), (x.get("boss") if x is Dictionary else J.g(x, "boss")), false)
				return cxRow((x.get("n") if x is Dictionary else J.g(x, "n")), (((("HP " + J.s((st.get("hp") if st is Dictionary else J.g(st, "hp")))) + " &middot; ATK ") + J.s((st.get("atk") if st is Dictionary else J.g(st, "atk")))) + (" &middot; boss" if J.t((x.get("boss") if x is Dictionary else J.g(x, "boss"))) else "")), J.g(J.gi(L_GameData.ROLES, (x.get("role") if x is Dictionary else J.g(x, "role"))), "label"))
			return ((((("<p class=\"group-h\">" + J.s((D_.get("name") if D_ is Dictionary else J.g(D_, "name")))) + " &middot; Lv ") + J.s(lv)) + "</p>") + J.s(cxList(J.mc_map(list, _f18))))
		return (J.s(cxP((((("What each body rises with at its gate's base foe level, before Will, Grave Pact, gear, traits and evolution. Every level adds " + J.s(J.fcall(pct_, [L_GameData.LV_HP]))) + " HP and ") + J.s(J.fcall(pct_, [L_GameData.LV_ATK]))) + " attack. A raised elite has x1.5 HP and x1.3 attack; a raised boss x3.2 HP and x1.4 attack."))) + J.mc_join(J.mc_map(L_GameData.DUNGEONS, _f16), ""))
		pass
	if (k is String and k == "traits"):
		var _f19 = func(n = null, i_3 = null):
			return cxRow(J.mc_trim(n), (J.s(L_GameSkillsMarket.fxText(J.gi(L_GameSkillsMarket.STAGE_FX, J.add(i_3, 1.0)))) + " and one more trait."), (("+" + J.s(J.gi(L_GameSkillsMarket.EVOLVE_AT, J.add(i_3, 1.0)))) + " levels"))
		var _f20 = func(t_4 = null):
			var _f21 = func(a = null):
				return J.eq(J.g(J.gi(L_GamePhasesTown.AFFIX, a), "trait"), t_4)
			var _f22 = func(a_1 = null):
				return J.g(J.gi(L_GamePhasesTown.AFFIX, a_1), "name")
			var from = J.mc_map(J.mc_filter(L_GamePhasesTown.AFFIX_IDS, _f21), _f22)
			var _f23 = func(k_5 = null):
				return J.eq(J.g(J.gi(L_GameGateRules.CORPSE_CONDS, k_5), "trait"), t_4)
			var _f24 = func(k_6 = null):
				return J.g(J.gi(L_GameGateRules.CORPSE_CONDS, k_6), "name")
			var died = J.mc_map(J.mc_filter(J.call_static("Object", "keys", [L_GameGateRules.CORPSE_CONDS]), _f23), _f24)
			return cxRow(J.g(J.gi(L_GameSkillsMarket.TRAITS, t_4), "name"), ((J.s(J.g(J.gi(L_GameSkillsMarket.TRAITS, t_4), "desc")) + (((" Kept from " + J.s(L_GameSkillsMarket.withArticle(J.mc_join(from, " or ")))) + " elite.") if J.t((float(from.size()) if from is Array else J.length_(from))) else "")) + (((" Rises from " + J.s(L_GameSkillsMarket.withArticle(J.mc_toLowerCase(J.mc_join(died, " or "))))) + " body.") if J.t((float(died.size()) if died is Array else J.length_(died))) else "")))
		return J.add(J.add(J.add(cxP("Each evolution stage also shows on the minion: Greater a darker outline, Elder a glow in its role's colour, Ancient a tenth larger with motes about it, Eternal a halo."), cxP((("Every raised minion rolls one trait (bosses two). It evolves at set levels above the level it was raised at; each stage adds its own buff and one more trait. A raised elite also keeps one of its affixes as a trait. Fusion can stack traits up to " + J.s(L_GamePhasesTown.FUSE_TRAITS)) + "."))), cxList(J.mc_map(J.mc_slice(L_GameSkillsMarket.STAGES, 1.0), _f19))), cxList(J.mc_map(J.mc_concat(["commander"], L_GameSkillsMarket.TRAIT_IDS, L_GameSkillsMarket.AFFIX_TRAITS, L_GameSkillsMarket.DEATH_TRAITS), _f20)))
		pass
	if (k is String and k == "affixes"):
		var _f25 = func(a_2 = null):
			return cxRow(J.g(J.gi(L_GamePhasesTown.AFFIX, a_2), "name"), ((((J.s(J.g(J.gi(L_GamePhasesTown.AFFIX, a_2), "desc")) + " Raised, it becomes ") + J.s(J.g(J.gi(L_GameSkillsMarket.TRAITS, J.g(J.gi(L_GamePhasesTown.AFFIX, a_2), "trait")), "name"))) + ": ") + J.s(J.g(J.gi(L_GameSkillsMarket.TRAITS, J.g(J.gi(L_GamePhasesTown.AFFIX, a_2), "trait")), "desc"))))
		return J.add(cxP((((("About one foe in ten is an elite: " + J.s(J.fcall(pct_, [0.5]))) + " more HP, 30% more attack, more XP, gold, trophies and better drops, and harder to raise. Every elite carries a named affix, two in the ") + J.s(J.g((L_GameData.DUNGEONS[3] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 3 else J.gi(L_GameData.DUNGEONS, 3.0)), "name"))) + " and deeper and from Tower floor 50.")), cxList(J.mc_map(L_GamePhasesTown.AFFIX_IDS, _f25)))
		pass
	if (k is String and k == "bosses"):
		var _f26 = func(D__1 = null):
			var n_1 = J.gi((D__1.get("boss") if D__1 is Dictionary else J.g(D__1, "boss")), 0.0)
			var met_1 = metName(n_1)
			return cxRow((n_1 if (met_1 is Array or met_1 is Dictionary or (met_1 and met_1 == met_1)) else "An unmet boss"), (L_GameBossKits.bossKitTxt(n_1) if (met_1 is Array or met_1 is Dictionary or (met_1 and met_1 == met_1)) else "Meet it to learn its moves."), (D__1.get("name") if D__1 is Dictionary else J.g(D__1, "name")))
		var _f27 = func(n_2 = null, i_4 = null):
			return cxRow(n_2, (J.s(L_GameBossKits.bossKitTxt(n_2)) + ((((". " + J.s(J.gi(J.gi(L_GameSiege2.SBOSS_PASSIVE, n_2), 0.0))) + ": ") + J.s(J.gi(J.gi(L_GameSiege2.SBOSS_PASSIVE, n_2), 1.0))) if J.t(J.gi(L_GameSiege2.SBOSS_PASSIVE, n_2)) else "")), (("Sieges, tier " + J.s(J.add(i_4, 2.0))) if (i_4 is Array or i_4 is Dictionary or (i_4 and i_4 == i_4)) else "Sieges"))
		var _f28 = func(id = null):
			var A_ = J.gi(L_GameGateRules.BOSS_ABIL, id)
			var _f29 = func(n_3 = null):
				return J.mc_includes(J.g(J.gi(L_GameBossKits.BOSS_KIT, n_3), "moves"), id)
			var own = J.mc_filter(J.call_static("Object", "keys", [L_GameBossKits.BOSS_KIT]), _f29)
			var gi = J.mc_indexOf(L_GameGateRules.GATE_ABIL, id)
			var _f30 = func(n_4 = null):
				return (n_4 if (J.eq(n_4, L_GamePhasesTown.SIEGE_BOSS) or J.t(metName(n_4))) else "An unmet boss")
			var who = ("Wardens and secret masters, second phase" if (id is String and id == "sunder") else ("The Pale Sovereign, second phase" if (id is String and id == "mirror") else ("A Tower warden" if J.mc_includes(L_GameBossKits.WARDEN_SIG, id) else ("Abaddon, King of Hell" if (id is String and id == "otherhalf") else (J.mc_join(J.mc_map(own, _f30), ", ") if J.t((float(own.size()) if own is Array else J.length_(own))) else ("The rival" if J.mc_includes(J.call_static("Object", "values", [L_GameBossKits.RIVAL_MOVE]), id) else (J.g(J.gi(L_GameData.DUNGEONS, gi), "name") if J.ge(gi, 0.0) else "")))))))
			return cxRow((A_.get("name") if A_ is Dictionary else J.g(A_, "name")), (((J.s((A_.get("desc") if A_ is Dictionary else J.g(A_, "desc"))) + " Every ") + J.s((A_.get("every") if A_ is Dictionary else J.g(A_, "every")))) + " turns."), (("Telegraphed &middot; " if J.t((A_.get("warn") if A_ is Dictionary else J.g(A_, "warn"))) else "") + J.s(who)))
		var _f31 = func(t_5 = null):
			return cxRow(J.g(J.gi(L_GameBossKits.TWISTS, t_5), "name"), J.g(J.gi(L_GameBossKits.TWISTS, t_5), "desc"), "Second phase")
		var _f32 = func(t_6 = null):
			return cxRow(J.g(J.gi(L_GameBossKits.HALVES, t_6), "name"), J.g(J.gi(L_GameBossKits.HALVES, t_6), "desc"), "A secret master at half HP")
		var _f33 = func(h = null):
			return cxRow(J.g(J.gi(L_GameBossKits.HAZARDS, h), "name"), J.g(J.gi(L_GameBossKits.HAZARDS, h), "desc"), "Hazard")
		var _f34 = func():
			var _f35 = func(B = null, i_5 = null):
				return {"B": B, "i": i_5}
			var _f36 = func(x_1 = null):
				return metName(J.g((x_1.get("B") if x_1 is Dictionary else J.g(x_1, "B")), "name"))
			var met_2 = J.mc_filter(J.mc_map(L_GameData.SECRET, _f35), _f36)
			if not J.t((float(met_2.size()) if met_2 is Array else J.length_(met_2))):
				return ""
				pass
			var _f37 = func(x_2 = null):
				return cxRow(J.g((x_2.get("B") if x_2 is Dictionary else J.g(x_2, "B")), "name"), (((("The secret master of the " + J.s(J.g(J.gi(L_GameData.DUNGEONS, (x_2.get("i") if x_2 is Dictionary else J.g(x_2, "i"))), "name"))) + ". ") + J.s(L_GameBossKits.bossKitTxt(J.g((x_2.get("B") if x_2 is Dictionary else J.g(x_2, "B")), "name")))) + "."), ("Slain" if J.t(L_GamePlayer.T_(("secret_" + J.s((x_2.get("i") if x_2 is Dictionary else J.g(x_2, "i")))))) else "Met"))
			return (("<p class=\"group-h\">Secret masters</p>" + J.s(cxP("Some gates hide an older master. Once a gate is cleared, its boss room very rarely holds that master instead, a little more often on harder difficulty and each time it stays away. It is never weaker than you, fights with the strength of the hardest gate open to you, and grows tougher the further you stand past that gate. It enters its second phase at once and acts faster, alternating its own moves with Sundering Blow, and at half HP a second rule wakes. It pays four times the XP and gold, two legendaries and its heart, and its title."))) + J.s(cxList(J.mc_map(met_2, _f37))))
		return (((((((((J.s(J.add(J.add(cxP("While a move gathers (Charging), the units it will land on are marked Threatened, and on the battle stage the boss draws back for the blow and a red ring marks the ground under them."), cxP((("Every gate boss fights with a move set: two or three moves it uses in turn every few turns in place of attacking, shown on its card once Known (\"Next: ...\"). Moves marked telegraphed are announced a turn ahead (Charging): soak a blow with Bone Ward, or freeze the boss with Grave Chill to cancel the move. A boss calls at most " + J.s(L_GameGateRules.SUMMON_CAP)) + " helpers a fight. Some bosses also bring a hazard, a rule for the whole room while they stand. Tower wardens bring a signature move of their own beside the gate move they borrow (Abaddon all of them, abyssal wardens two); wardens move a turn sooner from floor 50 and grow wrathful after turn 8: every turn after that they hit 7% harder (12% on floor 100)."))), cxP((("At " + J.s(J.fcall(pct_, [L_GamePhasesTown.PHASE_AT]))) + " HP a boss (from the Sunken Crypt on, and every Tower warden) enters its second phase: its moves come a turn sooner and every move is telegraphed. A gate boss turns its fight with a twist of its own; wardens and secret masters alternate their moves with Sundering Blow. Taunt sends that blow at a vanguard, and a Focus crit breaks any charging move.")))) + "<p class=\"group-h\">Gate bosses</p>") + J.s(cxList(J.mc_map(L_GameData.DUNGEONS, _f26)))) + J.mc_join(J.mc_map(L_GameSiege2.SIEGE_BOSSES, _f27), "")) + J.s(cxRow("The rival", (((((((("Royal Decree, and a second move shaped by the bodies they stole: mostly vanguards bring " + J.s(J.g((L_GameGateRules.BOSS_ABIL.get("rampart") if L_GameGateRules.BOSS_ABIL is Dictionary else J.g(L_GameGateRules.BOSS_ABIL, "rampart")), "name"))) + ", strikers ") + J.s(J.g((L_GameGateRules.BOSS_ABIL.get("called") if L_GameGateRules.BOSS_ABIL is Dictionary else J.g(L_GameGateRules.BOSS_ABIL, "called")), "name"))) + ", menders ") + J.s(J.g((L_GameGateRules.BOSS_ABIL.get("blackmass") if L_GameGateRules.BOSS_ABIL is Dictionary else J.g(L_GameGateRules.BOSS_ABIL, "blackmass")), "name"))) + ", reapers ") + J.s(J.g((L_GameGateRules.BOSS_ABIL.get("harvest") if L_GameGateRules.BOSS_ABIL is Dictionary else J.g(L_GameGateRules.BOSS_ABIL, "harvest")), "name"))) + "."), "Challenges"))) + "<p class=\"group-h\">Moves</p>") + J.s(cxList(J.mc_map(J.call_static("Object", "keys", [L_GameGateRules.BOSS_ABIL]), _f28)))) + "<p class=\"group-h\">Second phases and hazards</p>") + J.s(cxList(J.mc_concat(J.mc_concat(J.mc_map(J.call_static("Object", "keys", [L_GameBossKits.TWISTS]), _f31), J.mc_map(J.call_static("Object", "keys", [L_GameBossKits.HALVES]), _f32)), J.mc_map(J.call_static("Object", "keys", [L_GameBossKits.HAZARDS]), _f33))))) + J.s(J.fcall(_f34, [])))
		pass
	if (k is String and k == "kits"):
		var _f38 = func(K_1 = null):
			var _f39 = func(n_5 = null):
				return (metName(n_5) if J.t(J.eq(J.gi(L_GameKits.KIT_OF, n_5), K_1)) else J.eq(J.gi(L_GameKits.KIT_OF, n_5), K_1))
			return J.mc_filter(J.call_static("Object", "keys", [L_GameKits.KIT_OF]), _f39)
		var who_1 = _f38
		var _f40 = func(K_2 = null):
			var w = J.fcall(who_1, [K_2])
			return cxRow(J.g(J.gi(L_GameKits.KITS, K_2), "name"), (((J.s(J.g(J.gi(L_GameKits.KITS, K_2), "rule")) + " Answer: ") + J.s(J.g(J.gi(L_GameKits.KITS, K_2), "ans"))) + (((" Carried by " + J.mc_join(w, ", ")) + ".") if J.t((float(w.size()) if w is Array else J.length_(w))) else "")))
		var _f41 = func(K_3 = null):
			return cxRow((J.s(J.g(J.gi(L_GameKits.KITS, K_3), "name")) + " echo"), L_GameKits.echoTxt(K_3))
		var _f42 = func(f = null):
			return cxRow(J.gi(J.mc_split(J.gi(L_GameData.FLAGS, f), ":"), 0.0), J.gi(L_GameArmy.MINION_FLAG, f))
		var _f43 = func(r_1 = null):
			return cxRow(J.g(J.gi(L_GameArmy.ACTIVES, r_1), "name"), J.g(J.gi(L_GameArmy.ACTIVES, r_1), "desc"), J.g(J.gi(L_GameData.ROLES, r_1), "label"))
		var _f44 = func(k_7 = null):
			return cxRow(J.g(J.gi(L_GameArmy.SPECS, k_7), "name"), J.g(J.gi(L_GameArmy.SPECS, k_7), "desc"), J.g(J.gi(L_GameData.ROLES, J.g(J.gi(L_GameArmy.SPECS, k_7), "role")), "label"))
		return (((((((((((((((((((((((((J.s(cxP("Every kind of foe has a kit: one rule of its own. Bosses, the rival and secret masters have none. A foe card shows \"Kit ?\" until you have studied its kind; then it names the kit and its rule. Known kinds also show what the kit does this turn, and Ledgered kinds the answer.")) + "<p class=\"group-h\">The sixteen kits</p>") + J.s(cxList(J.mc_map(L_GameKits.KIT_IDS, _f40)))) + "<p class=\"group-h\">The Undone</p>") + J.s(cxP((((("A foe killed by damage of a type it was weak to leaves an Undone body (+" + J.s(J.g((L_GameGateRules.CORPSE_CONDS.get("undone") if L_GameGateRules.CORPSE_CONDS is Dictionary else J.g(L_GameGateRules.CORPSE_CONDS, "undone")), "raise"))) + "% to raise). The minion keeps an echo of its kind's kit at 60% strength; a charm carries it at ") + J.s(J.m_round((J.n(L_GameArmy.CHARM_K) * 100.0)))) + "% of that (see Charms).")))) + J.s(cxList(J.mc_map(J.call_static("Object", "keys", [L_GameKits.ECHO]), _f41)))) + J.s(spiritCxHTML())) + "<p class=\"group-h\">Charms</p>") + J.s(cxP((((((("In town, " + J.s(L_GameArmy.CHARM_TROPHIES)) + " trophies of one kind you know (Known in the bestiary) and ") + J.s(L_GameArmy.CHARM_GOLD)) + " gold a gate tier make a charm: it carries that kind's echo on any minion at ") + J.s(J.m_round((J.n(L_GameArmy.CHARM_K) * 100.0)))) + "% of an Undone body's, one charm each. Charms move freely in town and come back to the pouch when a minion leaves or shatters; fusion keeps the stronger one. A charm of a Ledgered kind is half again as strong.")))) + J.s(consCxHTML())) + J.s(linesCxHTML())) + J.s(gardenCxHTML())) + J.s(apprCxHTML())) + "<p class=\"group-h\">Gear-bearer powers</p>") + J.s(cxP((((("A unique worn by a gear-bearer gives it its own version of the unique's power, at about " + J.s(J.m_round((J.n(L_GameArmy.MF_K) * 100.0)))) + "%. Powers that mean nothing on a minion give +") + J.s(J.m_round((J.n(L_GameArmy.MF_STAT) * 100.0)))) + "% HP and attack instead.")))) + J.s(cxList(J.mc_map(J.call_static("Object", "keys", [L_GameArmy.MINION_FLAG]), _f42)))) + "<p class=\"group-h\">Elder actives</p>") + J.s(cxP("From Elder each minion has an active for its role, used from the battle bar as an order: it costs your action, once a room (twice from Eternal; Ancient makes it half again as strong)."))) + J.s(cxList(J.mc_map(J.call_static("Object", "keys", [L_GameArmy.ACTIVES]), _f43)))) + "<p class=\"group-h\">Specializations</p>") + J.s(cxP("At Elder each minion also picks one of two specializations for its role, for good."))) + J.s(cxList(J.mc_map(J.call_static("Object", "keys", [L_GameArmy.SPECS]), _f44)))) + "<p class=\"group-h\">Kills and names</p>") + J.s(cxP((((((("Every minion counts its kills, and the Memorial keeps the count. At " + J.s(L_GameArmy.NAME_AT)) + " kills its name is written into the Ledger: +") + J.s(J.m_round((J.n(L_GameArmy.NAME_K) * 100.0)))) + "% HP and attack for every minion of its role, for good, even after it falls (") + J.s(L_GameArmy.NAME_MAX)) + " names at most).")))) + "<p class=\"group-h\">Sweep</p>") + J.s(cxP((((((("A gate you have cleared on Normal at least " + J.s(L_GameKits.SWEEP_CLEARS)) + " times can be swept from its card on a Normal, uncursed day once you stand ") + J.s(L_GameKits.SWEEP_LV)) + " levels above its advice. A sweep costs one watch and wins every room at once: kill XP at ") + J.s(J.m_round((J.n(L_GameKits.SWEEP_XP) * 100.0)))) + "%, gold, trophies, gear, bestiary kills and quest progress as usual; nothing is raised, and there are no events, doors or records. A secret master or the rival stops the sweep at the boss room, and you fight it."))))
		pass
	if (k is String and k == "nemeses"):
		var _f45 = func(n_6 = null):
			return cxRow((n_6.get("name") if n_6 is Dictionary else J.g(n_6, "name")), (((((J.s(L_GameNemesis.nemTitle(n_6)) + ". ") + J.s((("On the road at " + J.s(L_GameMap.nodeName(L_GameSpokes.nemNode(n_6)))) if J.t(L_GameSpokes.nemOut(n_6)) else J.g(J.gi(L_GameData.DUNGEONS, (n_6.get("g") if n_6 is Dictionary else J.g(n_6, "g"))), "name")))) + ", Lv +") + J.s(L_GameNemesis.nemUp(n_6))) + "."), ("Arch-nemesis" if J.t((n_6.get("arch") if n_6 is Dictionary else J.g(n_6, "arch"))) else ""))
		return (J.s(J.add(J.add(cxP((((("A foe that downs one of your Greater or older minions and is still standing when the room ends (you fell or fled) may live on as a nemesis: " + J.s(J.m_round((J.n(L_GameNemesis.NEM_CH) * 100.0)))) + "%, and ") + J.s(J.m_round((J.n(L_GameNemesis.NEM_STAGE) * 100.0)))) + "% more for each stage of its victim past Greater. The Ledger gives it a name and the name of its first victim.")), cxList([cxRow("What it carries", (("One level above its room for every minion it has downed and every week it lives. The best trait of its victims (the victim keeps it). A second kit from its gate once it has downed " + J.s(L_GameNemesis.NEM_KIT2)) + ".")), cxRow("Where it waits", (("In its own gate, behind a sigil-marked door that shows up once a run. The door is always read, whatever you know of the gate. At most " + J.s(L_GameNemesis.NEM_MAX)) + " nemeses live at once; a new one pushes out the weakest.")), cxRow("Arch-nemesis", (((("Once it has downed " + J.s(L_GameNemesis.NEM_ARCH)) + " of yours. At half HP it eats the trait it stole and heals ") + J.s(J.m_round((J.n(L_GameNemesis.NEM_ARCH_HEAL) * 100.0)))) + "%, once.")), cxRow("Avenged", (((("Killing it pays " + J.s(L_GameNemesis.NEM_TRO)) + " more trophies and one roll on its gate boss's table. Its body rises Avenged: +") + J.s(L_GameNemesis.NEM_RAISE)) + "% to raise, and it brings the stolen trait home. Its victims' headstones in the Memorial say when, and where."))])), L_UiMap.spkTouches("nemeses"))) + (("<p class=\"group-h\">Alive now</p>" + J.s(cxList(J.mc_map((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")), _f45)))) if J.t(J.length_(((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else []))) else ""))
		pass
	if (k is String and k == "types"):
		var _f46 = func(v_1 = null):
			return (J.s(J.m_round((J.m_abs(v_1) * 100.0))) + "%")
		var pc_ = _f46
		var _f47 = func(res = null, hits = null):
			var _f48 = func(t_7 = null):
				return J.lt(J.gi(res, t_7), 0.0)
			var w_1 = J.mc_filter(L_GameData.DT_IDS, _f48)
			var _f49 = func(t_8 = null):
				return J.gt(J.gi(res, t_8), 0.0)
			var r_2 = J.mc_filter(L_GameData.DT_IDS, _f49)
			var _f50 = func(t_9 = null):
				return (((J.s(J.g(J.gi(L_GameData.DTYPE, t_9), "name")) + " (+") + J.s(J.fcall(pc_, [J.gi(res, t_9)]))) + ")")
			var _f51 = func(t_10 = null):
				return (((J.s(J.g(J.gi(L_GameData.DTYPE, t_10), "name")) + " (-") + J.s(J.fcall(pc_, [J.gi(res, t_10)]))) + ")")
			return ((((((("Weak to " + J.mc_join(J.mc_map(w_1, _f50), ", ")) + ". ") if J.t((float(w_1.size()) if w_1 is Array else J.length_(w_1))) else "") + ((("Resists " + J.mc_join(J.mc_map(r_2, _f51), ", ")) + ". ") if J.t((float(r_2.size()) if r_2 is Array else J.length_(r_2))) else "")) + "Strikers deal ") + J.s(J.g(J.gi(L_GameData.DTYPE, hits), "name"))) + ".")
		var prof = _f47
		var _f52 = func(D__2 = null, i_6 = null):
			return cxRow((D__2.get("name") if D__2 is Dictionary else J.g(D__2, "name")), J.fcall(prof, [J.gi(L_GameData.GATE_RES, i_6), J.gi(L_GameData.GATE_HITS, i_6)]))
		return (((((((((J.s(J.add(cxP("Every hit has one of five damage types: Physical, Shadow, Frost, Fire and Rot. Where foes stand decides what they are weak to and what they resist. A weakness adds to the damage, a resistance takes from it, once, after armor and before any shield. Armor and resistance are separate: piercing beats armor, the right type beats resistance."), cxP("In a fight each hit shows its type: its number takes the type's colour and glyph, a hit on a weakness reads Weak and cracks, a resisted one reads Resisted. On the battle stage frost throws shards, fire embers, rot a mist and shadow ink."))) + "<p class=\"group-h\">Your damage</p>") + J.s(cxList([cxRow(J.g((L_GameData.DTYPE.get("phys") if L_GameData.DTYPE is Dictionary else J.g(L_GameData.DTYPE, "phys")), "name"), "Strike, Echo, Hellfire, Cleave, Bone Spear and its Splinter, Thorns, Barbed Hide, the Spiked and Volley marks, bleeding, and every minion hit without a typed trait."), cxRow(J.g((L_GameData.DTYPE.get("shad") if L_GameData.DTYPE is Dictionary else J.g(L_GameData.DTYPE, "shad")), "name"), "Soul Siphon and Chorus, Reap, Death's Toll, and Bloodfiend minions."), cxRow(J.g((L_GameData.DTYPE.get("frost") if L_GameData.DTYPE is Dictionary else J.g(L_GameData.DTYPE, "frost")), "name"), "Grave Chill, the Deep Winter capstone, and Rimeborn, Glaciermaul and Shatterwrought minions (Shatterwrought alternates frost and fire)."), cxRow(J.g((L_GameData.DTYPE.get("fire") if L_GameData.DTYPE is Dictionary else J.g(L_GameData.DTYPE, "fire")), "name"), "Burns, and Cinderborn and Pyreheart minions."), cxRow(J.g((L_GameData.DTYPE.get("rot") if L_GameData.DTYPE is Dictionary else J.g(L_GameData.DTYPE, "rot")), "name"), "Corpse Explosion, poison and blight, and Venomous, Necrotic, Plaguebearer and Witchrot minions.")]))) + "<p class=\"group-h\">Where foes stand</p>") + J.s(cxList(J.mc_concat(J.mc_map(L_GameData.DUNGEONS, _f52), [cxRow("The Hell Tower", J.fcall(prof, [L_GameData.TOWER_RES, L_GameData.TOWER_HITS])), cxRow("The Rift", (("Each depth has one weakness and one resistance, the same every time, shown before you enter. Strikers deal " + J.s(J.g(J.gi(L_GameData.DTYPE, (L_GameData.GATE_HITS[5] if L_GameData.GATE_HITS is Array and L_GameData.GATE_HITS.size() > 5 else J.gi(L_GameData.GATE_HITS, 5.0))), "name"))) + ".")), cxRow("Sieges", (J.s(J.fcall(prof, [L_GameData.SIEGE_RES, L_GameData.SIEGE_HITS])) + " The living have no resistances.")), cxRow("Trials", "As the gate the Trial is set in.")])))) + "<p class=\"group-h\">Your defenses</p>") + J.s(cxList([cxRow("Resistance lines", (("Armor can roll Fire, Frost, Rot or Shadow resistance as a bonus line. Each takes that much from hits, burns and wounds of its type, up to " + J.s(J.fcall(pc_, [L_GameData.RES_CAP]))) + ". Physical damage has no resistance line: Constitution, armor sets and titles cover it.")), cxRow("Damage lines", "Weapons and relics can roll Fire, Frost, Rot or Shadow damage as a bonus line: that much more damage of the type from you and your army."), cxRow("Typed minions", (("A minion with Rimeborn resists frost, Cinderborn fire, Venomous or Necrotic rot, each by " + J.s(J.fcall(pc_, [J.gi((L_GameData.TRAIT_RES.get("rimeborn") if L_GameData.TRAIT_RES is Dictionary else J.g(L_GameData.TRAIT_RES, "rimeborn")), 1.0)]))) + ".")), cxRow("What hits you", "Vanguards and menders hit physical; strikers hit with their place's type. Frost-touched elites hit frost and chill, Burning elites hit fire and burn. Cinder Wave and Volatile bodies are fire, poison and blight are rot, bleeding is physical.")]))) + "<p class=\"group-h\">Omens</p>") + J.s(cxP((((((((J.s(J.g((L_GameGateRules.OMENS.get("ironrain") if L_GameGateRules.OMENS is Dictionary else J.g(L_GameGateRules.OMENS, "ironrain")), "name")) + ": foes also resist ") + J.s(J.fcall(pc_, [L_GameData.IRON_PHYS]))) + " of physical damage. ") + J.s(J.g((L_GameGateRules.OMENS.get("soulstorm") if L_GameGateRules.OMENS is Dictionary else J.g(L_GameGateRules.OMENS, "soulstorm")), "name"))) + ": your shadow damage is ") + J.s(J.fcall(pc_, [(J.n(L_GameData.STORM_SHAD) - 1.0)]))) + " stronger.")))) + J.s(wxCxHTML()))
		pass
	if (k is String and k == "status"):
		var _f53 = func(d = null):
			return cxRow(J.g(J.gi(L_GameGateRules.DOTS, d), "name"), J.gi(CDX_DOT, d))
		var _f54 = func(a_3 = null, i_7 = null):
			return ((J.s(J.gi(L_GameData.RANKS, i_7)) + " ") + J.s(J.fcall(pct_, [a_3])))
		var _f55 = func(k_8 = null):
			return cxRow(J.g(J.gi(L_GameGateRules.COMBOS, k_8), "name"), J.g(J.gi(L_GameGateRules.COMBOS, k_8), "desc"))
		return (((((J.s(J.add(cxP("Damage over time ticks at the end of each turn, ignores ward and armor, and wears off when you leave the room. A new dose of the same kind refreshes it rather than stacking. A Healing Draught cures you; Dark Mending cures your whole side. Foes with the Warded affix and minions with the Warded trait are immune."), cxList(J.mc_map(J.call_static("Object", "keys", [L_GameGateRules.DOTS]), _f53)))) + "<p class=\"group-h\">Other effects in a fight</p>") + J.s(cxList([cxRow("Frozen", "From Grave Chill (1 turn, 2 at rank 3) and Soul Prison (2 turns, bosses 1). The foe skips its turn; a charging move is lost."), cxRow("Cursed", "From Curse of Frailty and Soul Prison. The foe takes more damage from everything."), cxRow(J.g((L_GameGateRules.CONDS.get("chilled") if L_GameGateRules.CONDS is Dictionary else J.g(L_GameGateRules.CONDS, "chilled")), "name"), (("From Grave Chill at rank 2 and up, even when a boss resists the freeze. " + J.s(J.g((L_GameGateRules.CONDS.get("chilled") if L_GameGateRules.CONDS is Dictionary else J.g(L_GameGateRules.CONDS, "chilled")), "desc"))) + " 2 turns.")), cxRow(J.g((L_GameGateRules.CONDS.get("sundered") if L_GameGateRules.CONDS is Dictionary else J.g(L_GameGateRules.CONDS, "sundered")), "name"), (("From your vanguards (1 hit in 10), Crushing minions, the Bigger Bang upgrade, and on your side from Sundering elites and the Sundering Blow. " + J.s(J.g((L_GameGateRules.CONDS.get("sundered") if L_GameGateRules.CONDS is Dictionary else J.g(L_GameGateRules.CONDS, "sundered")), "desc"))) + " 2 turns.")), cxRow(J.g((L_GameGateRules.CONDS.get("hexed") if L_GameGateRules.CONDS is Dictionary else J.g(L_GameGateRules.CONDS, "hexed")), "name"), (("From Curse of Frailty at rank 3 and Hexing minions, and on your side from Hexing elites and the Whisper Choir. " + J.s(J.g((L_GameGateRules.CONDS.get("hexed") if L_GameGateRules.CONDS is Dictionary else J.g(L_GameGateRules.CONDS, "hexed")), "desc"))) + " 2 turns. Hexed, your skills hit 20% softer too.")), cxRow(J.g((L_GameGateRules.CONDS.get("hasted") if L_GameGateRules.CONDS is Dictionary else J.g(L_GameGateRules.CONDS, "hasted")), "name"), ("From Unholy Frenzy at rank 3 (your army, 2 turns) and Swift minions (the first 2 turns of a fight), and on their side from Swift elites (the first 3 turns). " + J.s(J.g((L_GameGateRules.CONDS.get("hasted") if L_GameGateRules.CONDS is Dictionary else J.g(L_GameGateRules.CONDS, "hasted")), "desc")))), cxRow("Shield", "Soaks damage before HP. Foes get it from Bone Wall and the Shielded affix; your Bone Ward is capped at 60% of your max HP."), cxRow("Silenced", "From the Hymn of Silence. Your skills cannot be used for 2 turns."), cxRow("Armor", (((((("Deeper foes wear armor that blunts every hit you and your army land: " + J.mc_join(J.mc_map((L_GameData.DIFF.get("armor") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "armor")), _f54), ", ")) + ", Tower ") + J.s(J.fcall(pct_, [(L_GameData.TW.get("armor") if L_GameData.TW is Dictionary else J.g(L_GameData.TW, "armor"))]))) + ". Soul Siphon pierces ") + J.s(J.fcall(pct_, [L_GamePhasesTown.SIPHON_PIERCE]))) + ", Bone Spear half (all of it with Impaler); Corpse Explosion, Reap and Death's Toll ignore it."))]))) + "<p class=\"group-h\">Combos</p>") + J.s(cxP("Some effects feed each other. When one fires, the log says so and its name rises from the card."))) + J.s(cxList(J.mc_map(J.call_static("Object", "keys", [L_GameGateRules.COMBOS]), _f55))))
		pass
	if (k is String and k == "skills"):
		var _f56 = func(s_1 = null):
			var M = J.gi(L_GameFaithStory.SKILL_MODS, (s_1.get("id") if s_1 is Dictionary else J.g(s_1, "id")))
			var _f57 = func(r_3 = null):
				return ((((("<b>Rank " + J.s(r_3)) + " (Lv ") + J.s(L_GameSkillsMarket.skReq(s_1, r_3))) + "):</b> ") + J.s(J.mcall(s_1, "desc", [r_3])))
			return cxRow((s_1.get("name") if s_1 is Dictionary else J.g(s_1, "name")), (J.mc_join(J.mc_map([1.0, 2.0, 3.0], _f57), "<br>") + ((((((((("<br><b>Upgrades:</b> " + J.s(J.gi((M.get("a") if M is Dictionary else J.g(M, "a")), 0.0))) + " (") + J.s(J.gi((M.get("a") if M is Dictionary else J.g(M, "a")), 1.0))) + ") or ") + J.s(J.gi((M.get("b") if M is Dictionary else J.g(M, "b")), 0.0))) + " (") + J.s(J.gi((M.get("b") if M is Dictionary else J.g(M, "b")), 1.0))) + ")") if (M is Array or M is Dictionary or (M and M == M)) else "")), (((("Active &middot; " + J.s((s_1.get("cost") if s_1 is Dictionary else J.g(s_1, "cost")))) + " mana &middot; cooldown ") + J.s((s_1.get("cd") if s_1 is Dictionary else J.g(s_1, "cd")))) if J.eq((s_1.get("type") if s_1 is Dictionary else J.g(s_1, "type")), "active") else "Passive"))
		var _f58 = func(p = null):
			return cxRow((((J.s(J.g(J.gi(L_GameBuilds.SGN, p), "name")) + " (") + J.s(J.g(J.gi(L_GameProgression.PATHS, p), "name"))) + ")"), J.mcall(J.gi(L_GameBuilds.SGN, p), "desc", []), ("Yours" if J.eq(L_GameBuilds.sgnPath(), p) else ""))
		var _f59 = func(id_1 = null):
			return cxRow((((J.s(J.g(J.gi(L_GameBuilds.RUNES, id_1), "name")) + " (") + J.s(J.g(J.gi(L_GameSkillsMarket.SKILL, J.g(J.gi(L_GameBuilds.RUNES, id_1), "sk")), "name"))) + ")"), J.g(J.gi(L_GameBuilds.RUNES, id_1), "desc"), ("Found" if J.t(L_GameBuilds.runeOwned(id_1)) else ""))
		var _f60 = func(id_2 = null):
			return cxRow(J.g(J.gi(L_GamePhasesTown.ULTS, id_2), "name"), J.g(J.gi(L_GamePhasesTown.ULTS, id_2), "desc"), ("Chosen" if J.eq(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "ult"), id_2) else ""))
		return (((((((((((J.s(J.add(cxP((((((("One skill point per level. Each skill has " + J.s(L_GameSkillsMarket.SK_MAX)) + " ranks, and each rank needs ") + J.s(L_GameSkillsMarket.SK_STEP)) + " more levels than the last. Active skills cost mana and have cooldowns that reset every room. At rank ") + J.s(L_GameSkillsMarket.SK_MAX)) + " you choose one of two upgrades. Forgetting your skills in town refunds every point.")), cxList(J.mc_map(L_GameSkillsMarket.SKILLS, _f56)))) + "<p class=\"group-h\">Soul Siphon and Souls</p>") + J.s(cxP((((((((((((("Soul Siphon (key 2, " + J.s(L_GameFaithStory.siphonCost())) + " mana) pierces ") + J.s(J.fcall(pct_, [L_GamePhasesTown.SIPHON_PIERCE]))) + " of foe armor, drains twice as hard from a foe below ") + J.s(J.fcall(pct_, [L_GamePhasesTown.SIPHON_LOW]))) + " HP, heals you for ") + J.s(J.fcall(pct_, [L_GamePhasesTown.SIPHON_HEAL]))) + " of what it drains (") + J.s(J.fcall(pct_, [L_GamePhasesTown.SIPHON_HEAL_LD]))) + " with Lifedrain), and harvests a Soul. Every elite or boss that falls also gives a Soul. You hold up to ") + J.s(L_GamePhasesTown.SOUL_MAX)) + ", and they last for the whole run.")))) + "<p class=\"group-h\">Signatures</p>") + J.s(cxP((((((("From level " + J.s(L_GameData.SGN_LV)) + ", the path with the most skill points (at least ") + J.s(L_GameProgression.CAP_MIN)) + "; a tie goes to the path you chose) gives its signature: one more active, ") + J.s(L_GameData.SGN_COST)) + " mana, once a room, and it does not use your turn (key T). Forget your skills and lean another way to change it.")))) + J.s(cxList(J.mc_map(J.call_static("Object", "keys", [L_GameBuilds.SGN]), _f58)))) + "<p class=\"group-h\">Runes</p>") + J.s(cxP((((((("A rune slots into an active skill and changes how it works; each active has two. Tower wardens leave their two runes the first time they fall (" + J.s(L_GameData.RUNE_WARDEN)) + "% after), each secret master one, Rift guardians ") + J.s(L_GameData.RUNE_GUARD)) + "% of the time. A rune you already hold crumbles into ") + J.s(L_GameData.RUNE_DUST)) + " bone dust. Swap them for free in town on the Skills page.")))) + J.s(cxList(J.mc_map(L_GameBuilds.RUNE_IDS, _f59)))) + "<p class=\"group-h\">Ultimates</p>") + J.s(cxP((((("From level " + J.s(L_GamePhasesTown.ULT_LV)) + ", choose one ultimate on the Skills page (switch for free in town). With ") + J.s(L_GamePhasesTown.SOUL_MAX)) + " Souls, unleash it in battle with R; it uses your turn and all your Souls.")))) + J.s(cxList(J.mc_map(J.call_static("Object", "keys", [L_GamePhasesTown.ULTS]), _f60))))
		pass
	if (k is String and k == "orders"):
		var _f61 = func(r_4 = null):
			return cxRow(J.g(J.gi(L_GameFaithStory.CMDS, r_4), "name"), J.g(J.gi(L_GameFaithStory.CMDS, r_4), "desc"), (J.s(J.g(J.gi(L_GameData.ROLES, r_4), "label")) + "s"))
		return J.add(J.add(cxP("Once per room, each kind of minion in your army can be given one order. Orders are free and do not use your turn."), cxP("Every foe card shows what that foe will do on its turn: whom it attacks, whom it mends, or the move a boss is about to use. It does exactly that, unless its target falls first, Taunt pulls it onto a vanguard, or you freeze it, which costs it the action.")), cxList(J.mc_concat(J.mc_map(J.call_static("Object", "keys", [L_GameFaithStory.CMDS]), _f61), [cxRow((L_GameFaithStory.GUARD.get("name") if L_GameFaithStory.GUARD is Dictionary else J.g(L_GameFaithStory.GUARD, "name")), (J.s((L_GameFaithStory.GUARD.get("desc") if L_GameFaithStory.GUARD is Dictionary else J.g(L_GameFaithStory.GUARD, "desc"))) + " Unlike Taunt, it covers boss moves, but only the one blow, and the vanguard must stand in the front row."), "Vanguards")])))
		pass
	if (k is String and k == "gates"):
		var _f62 = func(h_1 = null):
			return (((((((((J.s((h_1.get("name") if h_1 is Dictionary else J.g(h_1, "name"))) + " (foes x") + J.s((h_1.get("foe") if h_1 is Dictionary else J.g(h_1, "foe")))) + "; XP x") + J.s((h_1.get("xp") if h_1 is Dictionary else J.g(h_1, "xp")))) + ", gold x") + J.s(J.g(h_1, "gold"))) + ", gear x") + J.s((h_1.get("drop") if h_1 is Dictionary else J.g(h_1, "drop")))) + ")")
		var _f63 = func(h_2 = null):
			return cxRow((h_2.get("name") if h_2 is Dictionary else J.g(h_2, "name")), (h_2.get("rule") if h_2 is Dictionary else J.g(h_2, "rule")))
		var _f64 = func(D__3 = null, i_8 = null):
			var _f65 = func(h_3 = null):
				return L_GameData.tierRec(i_8, h_3)
			return ((J.s(J.gi(L_GameData.RANKS, i_8)) + " ") + J.mc_join(J.mc_map([1.0, 2.0, 3.0], _f65), "/"))
		var _f66 = func(D__4 = null, i_9 = null):
			var _f67 = func(m = null):
				return (((((J.s((m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0))) + " (") + J.mc_toLowerCase(J.g(J.gi(L_GameData.ROLES, (m[1] if m is Array and m.size() > 1 else J.gi(m, 1.0))), "label"))) + (", gear-bearer" if J.t(L_GameData.isArmed((m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0)))) else "")) + ")") if J.t(metName((m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0)))) else "???")
			var mobs = J.mc_join(J.mc_map((D__4.get("mobs") if D__4 is Dictionary else J.g(D__4, "mobs")), _f67), ", ")
			return cxRow((D__4.get("name") if D__4 is Dictionary else J.g(D__4, "name")), (((((((((((("Opens by either of its keys (the deep route or the secret route)" if J.eq(i_9, L_GameData.ABBEY) else ("Opens at level " + J.s(J.g(J.gi(L_GameData.RK, i_9), "unlock")))) + ", recommended from level ") + J.s(L_GameData.gateRec(i_9))) + ". Armor ") + J.s(J.fcall(pct_, [J.gi((L_GameData.DIFF.get("armor") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "armor")), i_9)]))) + ". Clear bonus ") + J.s(J.g(J.gi(L_GameData.RK, i_9), "clear"))) + " XP.<br><b>Foes:</b> ") + J.s(mobs)) + "<br><b>Boss:</b> ") + (((J.s(J.gi((D__4.get("boss") if D__4 is Dictionary else J.g(D__4, "boss")), 0.0)) + ", ") + J.s(("three pages of moves" if J.eq(i_9, L_GameData.ABBEY) else J.g(J.gi(L_GameGateRules.BOSS_ABIL, J.gi(L_GameGateRules.GATE_ABIL, i_9)), "name")))) if J.t(metName(J.gi((D__4.get("boss") if D__4 is Dictionary else J.g(D__4, "boss")), 0.0))) else "???")) + ((("<br><i class=\"dim\">" + J.s(J.g(J.gi(L_GameData.SECRET, i_9), "hint"))) + "</i>") if J.t(L_GameData.secretHinted(i_9)) else "")), ("Rank " + J.s(J.gi(L_GameData.RANKS, i_9))))
		return J.add(J.add(J.add(J.add(J.add(J.add(J.add(cxP("Six gates of four rooms each, the last holding the boss. Clearing a gate pays bonus XP and, the first time, a page of the story."), cxP((((((("A cleared gate can be entered on a harder difficulty, picked on its card: " + J.mc_join(J.mc_map(J.mc_slice(L_GameGateRules.HEAT, 1.0), _f62), ", ")) + ". Each opens after clearing the one below. On a cursed day the curse feeds on it: a further x") + J.s(L_GameGateRules.DAMNED_FOE)) + " to foes, x") + J.s(L_GameGateRules.DAMNED)) + " to rewards. A Nightmare clear marks the gate's card and earns that gate's Nightmare title."))), cxP("Each harder difficulty also adds a rule and keeps the rules below it. Elites the rules add drop as elites, but carry the gate's unique only at an ordinary foe's odds.")), cxList(J.mc_map(J.mc_slice(L_GameGateRules.HEAT, 1.0), _f63))), cxP("Each gate card shows a star for every difficulty you have cleared it on and your fastest clear. Details opens its boss, how many of its foes you have studied, its gear tiers and its clear bonus.")), cxP((("Each difficulty chip shows the hero level from which most necromancers clear the gate on it (Hard/Brutal/Nightmare: " + J.mc_join(J.mc_map(L_GameData.DUNGEONS, _f64), ", ")) + ")."))), cxP((((((("On Normal, a gate far below you pays less: kill XP, gold and the clear bonus stay full until you stand about " + J.s((L_GameData.DIFF.get("farmFrom") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "farmFrom")))) + " levels past its recommended level, then fall to ") + J.s(J.fcall(pct_, [(L_GameData.DIFF.get("farmMin") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "farmMin"))]))) + " at about ") + J.s((L_GameData.DIFF.get("farmTo") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "farmTo")))) + " levels past; the gate card says when it applies. A first clear, a cursed gate and every harder difficulty pay in full, and gear drops never shrink."))), cxList(J.mc_map(L_GameData.DUNGEONS, _f66)))
		pass
	if (k is String and k == "tower"):
		var _f68 = func(n_7 = null, i_10 = null):
			var f_1 = (J.n(J.add(i_10, 1.0)) * 10.0)
			var seen = J.ge(J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best"), (J.n(f_1) - 10.0))
			var _f69 = func(m_1 = null):
				return J.g(J.gi(L_GameGateRules.BOSS_ABIL, m_1), "name")
			return cxRow((n_7 if (seen is Array or seen is Dictionary or (seen and seen == seen)) else "???"), (((("Floor " + J.s(f_1)) + " &middot; recommended level ") + J.s(L_GameData.recLv(f_1))) + ((" &middot; " + J.mc_join(J.mc_map(L_GameBossKits.wardenKit(f_1), _f69), ", ")) if (seen is Array or seen is Dictionary or (seen and seen == seen)) else "")), ("Defeated" if J.ge(J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best"), f_1) else ""))
		return J.add(cxP((((((((((((("Opens once " + J.s((L_GamePhasesTown.OPEN_AT.get("tower") if L_GamePhasesTown.OPEN_AT is Dictionary else J.g(L_GamePhasesTown.OPEN_AT, "tower")))) + " gates are cleared, from level ") + J.s((L_GameData.TW.get("unlock") if L_GameData.TW is Dictionary else J.g(L_GameData.TW, "unlock")))) + ". One fight per floor and a warden every tenth floor, each carrying a unique: guaranteed the first time, ") + J.s(J.fcall(pct_, [(L_GameData.TW.get("repeat") if L_GameData.TW is Dictionary else J.g(L_GameData.TW, "repeat"))]))) + " after (as gold while you carry one). Floors you clear become checkpoints every ten floors. Past floor 100 the Abyss never ends, and each tenth floor pays gold and a legendary. Tower foes wear ") + J.s(J.fcall(pct_, [(L_GameData.TW.get("armor") if L_GameData.TW is Dictionary else J.g(L_GameData.TW, "armor"))]))) + " armor. A minion raised in the Tower stands like a ") + J.s(J.g((L_GameData.DUNGEONS[5] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 5 else J.gi(L_GameData.DUNGEONS, 5.0)), "name"))) + " minion of its level, ") + J.s(J.m_round((J.n(L_GameData.TW_MINION) * 100.0)))) + "% stronger for each floor it fell on.")), cxList(J.mc_map(L_GameData.TW_BOSS, _f68)))
		pass
	if (k is String and k == "gear"):
		var _f70 = func(t_11 = null, i_11 = null):
			return cxRow(t_11, ("One per gate boss and Tower warden. Fixed stats and a unique power. A unique you already carry never drops again: you get ordinary gear (or gold, from a warden) instead. Cannot be sold, salvaged or enchanted, and ignores the bag limit. Gold, bone dust and its boss's hearts awaken it instead." if (i_11 is float and i_11 == 5.0) else (((((((((("Up to " + J.s(J.gi(J.gi(L_GameData.ROLL_LINES, i_11), 0.0))) + " bonus line") + ("s" if J.gt(J.gi(J.gi(L_GameData.ROLL_LINES, i_11), 0.0), 1.0) else "")) + ", each rolled at ") + J.s(J.fcall(pct_, [J.gi(J.gi(L_GameData.ROLL_LINES, i_11), 1.0)]))) + ".") if J.t(J.gi(L_GameData.ROLL_LINES, i_11)) else "") + " Salvages for ") + J.s((J.gi(L_GamePhasesTown.DUST_TIER, i_11) if J.t(J.gi(L_GamePhasesTown.DUST_TIER, i_11)) else 0.0))) + " bone dust, plus 1 per two bonus lines.")), ("" if (i_11 is float and i_11 == 5.0) else ("Tier " + J.s(J.add(i_11, 1.0)))))
		return ((J.s(J.add(cxP("You wear a weapon, armor and a relic. Gear-bearer minions can wear them too. On a minion, attack, strength, crit, Siphon and intelligence add to its attack; HP, constitution, ward, mana and will add to its HP; minion power works as usual."), cxList(J.mc_map(L_GameData.TIERS, _f70)))) + "<p class=\"group-h\">Working on gear</p>") + J.s(cxList([cxRow("Reforge", (("Re-rolls every bonus line for " + J.s(J.fcall(pct_, [L_GameData.REFORGE_COST]))) + " of the merchant price in gold. Always leaves at least one line.")), cxRow("Enchant", "Spends bone dust to add one bonus line to a piece with room for it, or to re-roll one line you choose."), cxRow("Temper", (((("Gold moves one bonus line " + J.s(J.fcall(pct_, [L_GamePhasesTown.TEMPER_STEP]))) + " of the way to its best roll (at least 1 more). Each temper on the same piece costs ") + J.s(J.fcall(pct_, [(J.n(L_GamePhasesTown.TEMPER_GROW) - 1.0)]))) + " more than the last; re-rolling a line does not reset it. Not for uniques.")), cxRow("Awaken", (((((J.s(L_GamePhasesTown.AWAKEN_TXT) + " Five ranks of a Rat Warren unique cost about ") + J.s(J.m_round(J.div(J.n(L_GamePhasesTown.awakenTotal(0.0)), 1000.0)))) + "k gold, of a Throne of Ash unique about ") + J.s(J.m_round(J.div(J.n(L_GamePhasesTown.awakenTotal(5.0)), 1000.0)))) + "k. \"Sell all\" keeps the hearts your uniques still need.")), cxRow("Salvage", "Breaks a piece into bone dust."), cxRow("Lock", "A locked piece cannot be sold, salvaged or discarded until you unlock it."), cxRow("Sell", "Gear sells for a quarter of the merchant price, plus a quarter more per bonus line."), cxRow("Trophy forge", (((J.s(L_GameSkillsMarket.FORGE_N) + " trophies from one gate (a boss heart counts as 5) and some gold forge that gate's gear in the slot you choose. ") + J.s(J.fcall(pct_, [L_GameSkillsMarket.MASTERWORK]))) + " come out a masterwork from the next gate."))])))
		pass
	if (k is String and k == "uniques"):
		var _f71 = func(D__5 = null, i_12 = null):
			return cxRow((D__5.get("name") if D__5 is Dictionary else J.g(D__5, "name")), (((((("Boss " + J.s(J.n(J.mc_toFixed(J.gi(L_GameData.UQ, i_12), 4.0)))) + "% per drop &middot; elite ") + J.s(J.n(J.mc_toFixed(((J.n(J.gi(L_GameData.UQ, i_12)) * J.n(L_GameData.UQ_MOB)) * 2.0), 4.0)))) + "% &middot; foe ") + J.s(J.n(J.mc_toFixed((J.n(J.gi(L_GameData.UQ, i_12)) * J.n(L_GameData.UQ_MOB)), 4.0)))) + "%"), (J.gi((D__5.get("boss") if D__5 is Dictionary else J.g(D__5, "boss")), 0.0) if J.t(metName(J.gi((D__5.get("boss") if D__5 is Dictionary else J.g(D__5, "boss")), 0.0))) else ""))
		var _f72 = func(f_2 = null):
			var i_13 = J.mc_indexOf(J.gi(L_GameData.FLAGS, f_2), ":")
			var d_1 = J.mc_trim(J.mc_slice(J.gi(L_GameData.FLAGS, f_2), J.add(i_13, 1.0)))
			return cxRow(J.mc_slice(J.gi(L_GameData.FLAGS, f_2), 0.0, i_13), (J.mc_toUpperCase(J.mc_charAt(d_1, 0.0)) + J.s(J.mc_slice(d_1, 1.0))))
		return (((J.s(J.add(cxP((((((("Each gate boss and Tower warden has its unique. A gate boss leaves one drop for sure and a second " + J.s(J.fcall(pct_, [J.gi(L_GameData.dropChances(true, false), 1.0)]))) + " of the time, and each drop has the chance below to be its unique. Ordinary foes of the gate carry it at ") + J.s((J.n(L_GameData.UQ_MOB) * 100.0))) + "% of the boss's odds, elites at twice that. A Tower warden gives its unique the first time and ") + J.s(J.fcall(pct_, [(L_GameData.TW.get("repeat") if L_GameData.TW is Dictionary else J.g(L_GameData.TW, "repeat"))]))) + " of the time after. A unique you already carry never drops again: you get ordinary gear instead.")), cxList(J.mc_map(L_GameData.DUNGEONS, _f71)))) + "<p class=\"group-h\">Powers</p>") + J.s(cxP("Uniques carry one of these powers. Only worn gear counts."))) + J.s(cxList(J.mc_map(J.call_static("Object", "keys", [L_GameData.FLAGS]), _f72))))
		pass
	if (k is String and k == "sets"):
		var _f73 = func(n_8 = null, i_14 = null):
			return cxRow(n_8, ((("<b>2 pieces:</b> " + J.s(L_GamePlayer.buffTxt(J.gi(J.gi(L_GameGateRules.SET_BONUS, i_14), 2.0)))) + "<br><b>3 pieces:</b> ") + J.s(L_GamePlayer.buffTxt(J.gi(J.gi(L_GameGateRules.SET_BONUS, i_14), 3.0)))), J.g(J.gi(L_GameData.DUNGEONS, i_14), "name"))
		var _f74 = func(U = null, i_15 = null):
			var _f75 = func(id_3 = null):
				return J.g(J.gi(L_GameData.ITEM, id_3), "name")
			return cxRow((U.get("name") if U is Dictionary else J.g(U, "name")), ((((((("<b>Pieces:</b> " + J.mc_join(J.mc_map((U.get("ids") if U is Dictionary else J.g(U, "ids")), _f75), ", ")) + "<br><b>From:</b> ") + J.s((U.get("from") if U is Dictionary else J.g(U, "from")))) + "<br><b>2 pieces:</b> ") + J.s(L_GamePlayer.buffTxt(J.gi((U.get("b") if U is Dictionary else J.g(U, "b")), 2.0)))) + "<br><b>3 pieces:</b> ") + J.s(L_GamePlayer.buffTxt(J.gi((U.get("b") if U is Dictionary else J.g(U, "b")), 3.0)))), (("Worn " + J.s(L_GameGateRules.usetCount(i_15))) + "/3"))
		return (((J.s(J.add(cxP("Each gate's gear is a set, and its unique counts toward it. Ordinary Tower gear belongs to no set."), cxList(J.mc_map(L_GameGateRules.SET_NAMES, _f73)))) + "<p class=\"group-h\">Unique sets</p>") + J.s(cxP("The uniques form six sets of three: a weapon, an armor and a relic. Their bonuses are bigger than a gate set's, and a gate unique counts toward both its gate set and its unique set."))) + J.s(cxList(J.mc_map(L_GameGateRules.USET, _f74))))
		pass
	if (k is String and k == "supplies"):
		var _f76 = func(p_1 = null):
			return cxRow(J.g(L_GameBrew.drinkDef(p_1), "name"), ((((J.s(J.g(L_GameBrew.drinkDef(p_1), "desc")) + " Key ") + J.s(J.g(L_GameBrew.drinkDef(p_1), "key"))) + ".") + ("" if J.t(J.gi(L_GameSkillsMarket.POTIONS, p_1)) else " Brewed only.")))
		var _f77 = func(id_4 = null):
			return cxRow(J.g(J.gi(L_GameBrew.BREWS, id_4), "name"), (((J.s(J.g(J.gi(L_GameBrew.BREWS, id_4), "desc")) + " Needs ") + J.s(L_UiPanels.partsTxt(J.gi(L_GameBrew.BREWS, id_4)))) + "."))
		return ((((J.s(cxList(J.mc_concat(J.mc_map(L_GameBrew.DRINK_IDS, _f76), [cxRow("Belt", (((("Carry up to " + J.s(L_GameSkillsMarket.BELT_MAX)) + " of each drinkable, one more at Forge level 2 and at level 3 (at most ") + J.s(L_GameBrew.BELT_CAP)) + ")."))]))) + "<p class=\"group-h\">Brewing</p>") + J.s(cxP((("Recipes at the market take trophy parts of a role (striker, reaper, mender, vanguard: the part word in a trophy's name) from a gate of a given rank or deeper, and a little gold; bone charms take spare boss hearts instead (never those a unique you hold still needs). Tower trophies count as the deepest gate. Up to " + J.s(L_GameBrew.BREW_STASH)) + " of each brew wait in your stash. On the Gates page you arm one oil, one incense and one charm; each gate run takes one of each from the stash. A banner armed goes with each raid you order that day.")))) + J.s(cxList(J.mc_map(L_GameBrew.BREW_IDS, _f77)))) + J.s(cxList([cxRow("Grave Salts", (((("+" + J.s(L_GameRuns.SALT_BONUS)) + "% chance on one raise. Carry up to ") + J.s(L_GameRuns.SALT_MAX)) + ".")), cxRow("Brewing", (("Any " + J.s(L_GameSkillsMarket.BREW_N)) + " trophies brew a potion at the market.")), cxRow("Bone Altar", "Pour gold on it to raise a minion one level, never past your level + 2."), cxRow("Larger bag", (((((("+" + J.s(L_GameData.BAG_STEP)) + " slots per upgrade, ") + J.s((float(L_GameData.BAG_COST.size()) if L_GameData.BAG_COST is Array else J.length_(L_GameData.BAG_COST)))) + " upgrades. The bag starts at ") + J.s(L_GameData.BAG_MAX)) + "."))])))
		pass
	if (k is String and k == "trade"):
		var _f78 = func(k_9 = null):
			return cxRow(J.g(J.gi(L_GameBrew.BM_TRADES, k_9), "name"), (("For " + J.s(J.g(J.gi(L_GameBrew.BM_TRADES, k_9), "take"))) + "."))
		return (((("<p class=\"group-h\">Commissions</p>" + J.s(cxP((((("Once the town opens, the bounty board also carries " + J.s(L_GameBrew.COMM_N)) + " commissions each week: trophy parts from a gate, a heartforged piece, or a grown minion of a role. Filling one pays gold and bone dust; trophy orders pay ") + J.s(L_GameBrew.COMM_TRO_K)) + " times the trophies' price and more. They lapse when the week ends, filled or not.")))) + "<p class=\"group-h\">Black market</p>") + J.s(cxP((("A stall in the market that opens every seventh day from day " + J.s(L_GameBrew.BM_DAY)) + ". It trades without gold, but for one trade, and each trade once a week.")))) + J.s(cxList(J.mc_map(J.call_static("Object", "keys", [L_GameBrew.BM_TRADES]), _f78))))
		pass
	if (k is String and k == "rooms"):
		var _f79 = func(d_2 = null):
			return cxRow(J.g(J.gi(L_GameGateRules.DOORS, d_2), "name"), J.g(J.gi(L_GameGateRules.DOORS, d_2), "desc"))
		var _f80 = func(e = null):
			return ((not J.t(J.g(J.gi(L_GameGateRules.EVENTS, e), "rift"))) if J.t((not J.t(J.g(J.gi(L_GameGateRules.EVENTS, e), "chain")))) else (not J.t(J.g(J.gi(L_GameGateRules.EVENTS, e), "chain"))))
		var _f81 = func(e_1 = null):
			var _f82 = func(o_2 = null):
				return (("<span class=\"cx-opt\">" + J.s((o_2[1] if o_2 is Array and o_2.size() > 1 else J.gi(o_2, 1.0)))) + "</span>")
			return cxRow(J.g(J.gi(L_GameGateRules.EVENTS, e_1), "name"), ((((J.s(J.g(J.gi(L_GameGateRules.EVENTS, e_1), "text")) + " Choices: ") + J.mc_join(J.mc_map(J.g(J.gi(L_GameGateRules.EVENTS, e_1), "opts"), _f82), " / ")) + ".") + (((" Only for a sworn necromancer, in about " + J.s(J.fcall(pct_, [(J.n(L_GameGateRules.FAITH_EVENT) * J.n(L_GameGateRules.SHRINE_OTHER))]))) + " of events.") if J.eq(J.g(J.gi(L_GameGateRules.EVENTS, e_1), "faith"), "*") else (((((" Only for those sworn to " + J.s(J.g(J.gi(L_GamePantheon.FAITH, J.g(J.gi(L_GameGateRules.EVENTS, e_1), "faith")), "name"))) + ", in about ") + J.s(J.fcall(pct_, [(J.n(L_GameGateRules.FAITH_EVENT) * (1.0 - J.n(L_GameGateRules.SHRINE_OTHER)))]))) + " of events.") if J.t(J.g(J.gi(L_GameGateRules.EVENTS, e_1), "faith")) else ""))))
		return ((((("<p class=\"group-h\">Doors</p>" + J.s(cxP("After each gate room you choose the next from two or three doors. The first is always an ordinary fight; the room before the boss leads only to the boss."))) + J.s(cxList(J.mc_map(J.call_static("Object", "keys", [L_GameGateRules.DOORS]), _f79)))) + "<p class=\"group-h\">Between rooms</p>") + J.s(cxP((("After " + J.s(J.fcall(pct_, [L_GameGateRules.EVENT_CHANCE]))) + " of gate and Rift rooms (never the last, never in the Tower, a siege or a Trial) you find something. Walking past is always safe.")))) + J.s(cxList(J.mc_map(J.mc_filter(J.call_static("Object", "keys", [L_GameGateRules.EVENTS]), _f80), _f81))))
		pass
	if (k is String and k == "raids"):
		return J.add(J.add(cxP((((((("A raised elite can rise as a Commander (" + J.s(J.fcall(pct_, [L_GameSkillsMarket.CMD_ELITE]))) + "; a boss ") + J.s(J.fcall(pct_, [L_GameSkillsMarket.CMD_BOSS]))) + "), and may become one when it evolves. Only elites and bosses can hold it, even through fusion. From the War table on the Gates page, a Commander leads one to ") + J.s(L_GameSkillsMarket.RAID_SQUAD)) + " followers (+1 per evolution, +1 for a boss) against a gate you have cleared. A raid is an order for tonight: the squad fights the rest of the day's runs with you and marches when the day ends, with whoever is still standing (no Commander, no raid). You can cancel the order any time before nightfall. Away overnight they keep their places in the army or the Reserve, so a siege raise cannot fill them, and at dawn they step back in. Only if those places are gone (a burned Crypt) do they wait at the gate.")), cxList([cxRow("Odds", (((("Taken when the squad marches: its total attack and HP against the gate's foes, raised 10% per Commander evolution and 15% for a boss. Between " + J.s(J.fcall(pct_, [L_GameSkillsMarket.RAID_MIN]))) + " and ") + J.s(J.fcall(pct_, [L_GameSkillsMarket.RAID_MAX]))) + ".")), cxRow("A night won at a gate", (((J.s(L_GameSkillsMarket.RAID_GOLD) + "x a gate's gold, two or three pieces of gear from its table (never a unique) and ") + J.s(("three quarters" if (L_GameSkillsMarket.RAID_XP is float and L_GameSkillsMarket.RAID_XP == 0.75) else ("half" if (L_GameSkillsMarket.RAID_XP is float and L_GameSkillsMarket.RAID_XP == 0.5) else J.fcall(pct_, [L_GameSkillsMarket.RAID_XP]))))) + " of a level of XP for each member.")), cxRow("Loss", (("Each follower falls " + J.s(J.fcall(pct_, [L_GameSkillsMarket.RAID_LOSS]))) + " of the time (Grave-bound never do); its gear returns to your bag. The Commander always comes home.")), cxRow("Steps", (((((((((((((((("Each night has three steps, each at the cube root of the odds: the Approach (" + J.s(J.fcall(pct_, [L_GameExp.EXP_NO_VAN]))) + " less with no vanguard), the Fight (") + J.s(J.fcall(pct_, [L_GameExp.EXP_NO_FIGHT]))) + " less with no striker or reaper; ") + J.s(J.fcall(pct_, [L_GameExp.EXP_FIGHTER]))) + " more per striker or reaper, at most ") + J.s(J.fcall(pct_, [L_GameExp.EXP_FIGHT_MAX]))) + "; ") + J.s(J.fcall(pct_, [L_GameExp.EXP_TYPE]))) + " more or less per minion whose type the gate is weak to or resists; ") + J.s(J.fcall(pct_, [L_GameExp.EXP_BOND]))) + " more for a bonded pair) and the Haul. A failed Approach loses the night and nothing else. A failed Fight ends the night: each follower may fall, but the Commander shields the first, once an expedition. A failed Haul halves what the squad carries; with no mender, each night's take is halved. A step stays between ") + J.s(J.fcall(pct_, [L_GameExp.EXP_STEP_MIN]))) + " and ") + J.s(J.fcall(pct_, [L_GameExp.EXP_STEP_MAX]))) + ".")), cxRow("Targets", (((((((((((((("A cleared gate (one or two nights). Today's cursed gate (one or two nights): steps " + J.s(J.fcall(pct_, [L_GameExp.EXP_CURSE]))) + " harder, gold x") + J.s(L_GameExp.EXP_CURSE_PAY)) + ", two pieces of gear at most. Ten floors of the Hell Tower once your best is floor ") + J.s(L_GameExp.EXP_BAND_AT)) + " (two nights): Tower trophies, half the gold, a warden's heart ") + J.s(J.fcall(pct_, [L_GameExp.EXP_WARDEN]))) + " of nights. A hunt for a kind you have mastered (one night): the Fight ") + J.s(J.fcall(pct_, [L_GameExp.EXP_HUNT_KIT]))) + " harder, ") + J.s(L_GameExp.EXP_HUNT_TRO)) + " of its trophies, or a boss's heart ") + J.s(J.fcall(pct_, [L_GameExp.EXP_HEART]))) + " of nights. A scavenge near your deepest gate (one night): no Fight, bone dust and trophies, half the XP.")), cxRow("Dawn", (((("With nights left, the squad waits at dawn for your word: press on (spoils " + J.s(J.fcall(pct_, [L_GameExp.EXP_PRESS_PAY]))) + " more for each night pressed, steps ") + J.s(J.fcall(pct_, [L_GameExp.EXP_PRESS]))) + " harder), the risky path (no Approach and spoils doubled, but a lost Fight costs the weakest follower outright) or come home now. Spoils come home with the squad.")), cxRow("On the road", "One night in ten that holds brings something on the road: a lost patrol of the living (the Embalmery keeps one, or the town calms), an old camp (bone dust) or another keeper's squad (win: spoils +50% that night; lose: a follower may fall)."), cxRow("Rally", (((((("In battle, a Commander in your army gives one free order a room: Strike harder (your minions deal " + J.s(J.fcall(pct_, [L_GameExp.RALLY_DMG]))) + " more damage this turn, ") + J.s(J.fcall(pct_, [J.add(L_GameExp.RALLY_DMG, L_GameExp.RALLY_TWO)]))) + " with two Commanders) or Steady (every minion sheds one condition). An Elder Commander (evolved twice) also makes Taunt last a turn longer and Bone Shield ") + J.s(J.fcall(pct_, [(J.n(L_GameExp.ELDER_SHIELD) - 1.0)]))) + " stronger."))])), L_GameCuts.cutCxHTML())
		pass
	if (k is String and k == "rift"):
		var _f83 = func(k_10 = null):
			return cxRow(J.g(J.gi(L_GameRift.SIGILS, k_10), "name"), (((J.s(J.g(J.gi(L_GameRift.SIGILS, k_10), "desc")) + " Rewards +") + J.s(J.m_round((J.n(J.g(J.gi(L_GameRift.SIGILS, k_10), "rew")) * 100.0)))) + "%."), (("Picked" if J.mc_includes(L_GameRift.sigPicked(), k_10) else "Open") if J.t(L_GameRift.sigOpen(k_10)) else ""))
		var _f84 = func(G_ = null, i_16 = null):
			var _f85 = func(m_2 = null):
				return ((("<b>" + J.s(J.g(J.gi(L_GameGateRules.BOSS_ABIL, m_2), "name"))) + ":</b> ") + J.s(J.g(J.gi(L_GameGateRules.BOSS_ABIL, m_2), "desc")))
			return cxRow((G_.get("name") if G_ is Dictionary else J.g(G_, "name")), (((((J.mc_join(J.mc_map((G_.get("moves") if G_ is Dictionary else J.g(G_, "moves")), _f85), "<br>") + "<br><b>") + J.s(J.g(J.gi(L_GameBossKits.TWISTS, (G_.get("twist") if G_ is Dictionary else J.g(G_, "twist"))), "name"))) + ":</b> ") + J.s(J.g(J.gi(L_GameBossKits.TWISTS, (G_.get("twist") if G_ is Dictionary else J.g(G_, "twist"))), "desc"))) + (((("<br><b>" + J.s(J.g(J.gi(L_GameBossKits.HAZARDS, (G_.get("hazard") if G_ is Dictionary else J.g(G_, "hazard"))), "name"))) + ":</b> ") + J.s(J.g(J.gi(L_GameBossKits.HAZARDS, (G_.get("hazard") if G_ is Dictionary else J.g(G_, "hazard"))), "desc"))) if J.t((G_.get("hazard") if G_ is Dictionary else J.g(G_, "hazard"))) else "")), (((("Depth " + J.s((J.n(L_GameRift.GUARD_EVERY) * J.n(J.add(i_16, 1.0))))) + ", ") + J.s((J.n(L_GameRift.GUARD_EVERY) * J.n(J.add(J.add(i_16, 1.0), (float(L_GameRift.GUARDIANS.size()) if L_GameRift.GUARDIANS is Array else J.length_(L_GameRift.GUARDIANS))))))) + ", ..."))
		var _f86 = func(p_2 = null):
			return cxRow(J.g(J.gi(L_GameRift.RB_POW, p_2), "name"), J.mcall(J.gi(L_GameRift.RB_POW, p_2), "desc", [50.0]), "At depth 50")
		var _f87 = func(e_2 = null):
			var _f88 = func(o_3 = null):
				return (("<span class=\"cx-opt\">" + J.s((o_3[1] if o_3 is Array and o_3.size() > 1 else J.gi(o_3, 1.0)))) + "</span>")
			return cxRow(J.g(J.gi(L_GameGateRules.EVENTS, e_2), "name"), (((J.s(J.g(J.gi(L_GameGateRules.EVENTS, e_2), "text")) + " Choices: ") + J.mc_join(J.mc_map(J.g(J.gi(L_GameGateRules.EVENTS, e_2), "opts"), _f88), " / ")) + "."))
		var _f89 = func(F_1 = null, i_17 = null):
			return (cxRow((F_1.get("t") if F_1 is Dictionary else J.g(F_1, "t")), (F_1.get("m") if F_1 is Dictionary else J.g(F_1, "m"))) if J.lt(i_17, L_GameRift.fragN()) else cxRow("???", "Not yet found."))
		return ((((((((((((((((((J.s(cxP((((((((((("Opens at level " + J.s(L_GameSkillsMarket.RIFT_LV)) + " once the Throne of Ash has fallen. Each depth is a ") + J.s(L_GameSkillsMarket.RIFT_ROOMS)) + "-room run through a random gate's dead, at your level plus one per three depths, as strong as the deepest gate and ") + J.s(J.fcall(pct_, [L_GameSkillsMarket.RIFT_STEP]))) + " harder per depth. Gear drops rise ") + J.s(J.fcall(pct_, [L_GameSkillsMarket.RIFT_DROP]))) + " per depth (at most x") + J.s(L_GameSkillsMarket.RIFT_DROP_MAX)) + "). Clearing your deepest depth opens the next and leaves an extra legendary. No curses, no difficulty levels."))) + "<p class=\"group-h\">Sigils</p>") + J.s(cxP((((((((("Before a dive, pick up to " + J.s(L_GameRift.SIGIL_MAX)) + " sigils. Each makes the dive harder in one way and adds to its reward multiplier, for gold, XP and gear drops. The first three open at depth ") + J.s(L_GameRift.SIGIL_AT)) + ", one more every ") + J.s(L_GameRift.SIGIL_STEP)) + " depths of your deepest dive, or sooner for Rift Shards. A cleared dive pays ") + J.s(L_GameRift.SHARD_SIGIL)) + " shard per sigil.")))) + J.s(cxList(J.mc_map(L_GameRift.SIGIL_IDS, _f83)))) + "<p class=\"group-h\">Guardians</p>") + J.s(cxP((("Every " + J.s(L_GameRift.GUARD_EVERY)) + "th depth ends in a guardian instead of a gate master: six in turn, each with a move set, a second phase and some with a hazard. A guardian leaves no body, but pays 1 Rift Shard and one more per 10 depths.")))) + J.s(cxList(J.mc_map(L_GameRift.GUARDIANS, _f84)))) + "<p class=\"group-h\">Riftborn gear</p>") + J.s(cxP((((((((((((((((("From depth " + J.s(L_GameRift.RB_AT)) + ", each room of a dive leaves a Riftborn piece ") + J.s(J.fcall(pct_, [L_GameRift.RB_DROP]))) + " of the time (times the dive's reward multiplier), and every guardian leaves one. It is a legendary piece of the Throne's set with every bonus line at its best roll and one rift power, which grows with the depth it was found at. In the Rift a power works in full; elsewhere at ") + J.s(J.fcall(pct_, [L_GameRift.RB_OUT]))) + ". Only what you wear counts, and two pieces of one power do not add up: the deeper one counts. Attuning a piece raises its depth by ") + J.s(L_GameRift.RB_ATT_STEP)) + " for Rift Shards: ") + J.s(L_GameRift.RB_ATT_COST)) + ", then ") + J.s((2.0 * J.n(L_GameRift.RB_ATT_COST)))) + ", ") + J.s((3.0 * J.n(L_GameRift.RB_ATT_COST)))) + " and so on, up to depth ") + J.s(L_GameRift.RB_DMAX)) + ".")))) + J.s(cxList(J.mc_map(L_GameRift.RB_IDS, _f86)))) + "<p class=\"group-h\">The weekly dive</p>") + J.s(cxP((((((("Beside the Trial, once a day: the same rooms all week, with three sigils fixed by the week. Every room is one depth, from depth 1 down, with a guardian on every " + J.s(L_GameRift.GUARD_EVERY)) + "th; the dive ends when you fall or leave, and there is no Retry. Nothing shatters in it. It costs no watch and pays no XP, gold, trophies or gear. A new best for the week pays a shard for every ") + J.s(L_GameRift.WEEK_SHARD)) + " depths it adds and, from depth ") + J.s(L_GameRift.RB_AT)) + ", leaves a Riftborn piece of that depth.")))) + "<p class=\"group-h\">Rift events</p>") + J.s(cxP("Half the events between a dive's rooms come from the Rift itself (never in the weekly dive)."))) + J.s(cxList(J.mc_map(L_GameRift.RIFT_EV_IDS, _f87)))) + "<p class=\"group-h\">The other half</p>") + J.s(cxList(J.mc_map(L_GameRift.RIFT_FRAGS, _f89)))) + J.s(cxP((("Spend " + J.s(L_GameRift.RB_HEART)) + " Rift Shards for the heart of a secret master, for the Heartforge.")))) + J.s(L_GameDeep.dpCxHTML()))
		pass
	if (k is String and k == "curses"):
		var _f90 = func(m_3 = null):
			return cxRow(J.g(J.gi(L_GameGateRules.MODS, m_3), "name"), J.g(J.gi(L_GameGateRules.MODS, m_3), "desc"))
		return J.add(cxP((((("Each day one gate you have cleared is cursed. " + J.s(L_GameGateRules.MOD_REWARD)) + " Once the Throne of Ash has fallen, a cursed gate's foes rise to ") + J.s(L_GameGateRules.CURSE_GAP)) + " levels below yours, so cursed days stay a real fight.")), cxList(J.mc_map(J.call_static("Object", "keys", [L_GameGateRules.MODS]), _f90)))
		pass
	if (k is String and k == "town"):
		var _f91 = func(c = null, i_18 = null):
			return cxRow(("Level " + J.s(J.add(i_18, 1.0))), ((J.s((c[0] if c is Array and c.size() > 0 else J.gi(c, 0.0))) + " gold") + (((" + " + J.s((c[1] if c is Array and c.size() > 1 else J.gi(c, 1.0)))) + " bone dust") if J.t((c[1] if c is Array and c.size() > 1 else J.gi(c, 1.0))) else "")))
		var _f92 = func(k_11 = null):
			return J.g(J.gi(L_GamePhasesTown.BUILD, k_11), "step")
		var _f93 = func(k_12 = null):
			return J.g(J.gi(L_GamePhasesTown.BUILD, k_12), "name")
		var _f94 = func(b_1 = null):
			return cxRow(J.g(J.gi(L_GamePhasesTown.BUILD, b_1), "name"), J.g(J.gi(L_GamePhasesTown.BUILD, b_1), "desc"), ((("Level " + J.s(L_GamePhasesTown.bl(b_1))) + "/") + J.s(L_GamePhasesTown.BUILD_MAX)))
		var _f95 = func(b_2 = null):
			var _f96 = func(lv_1 = null):
				var _f97 = func(x_3 = null):
					return (((J.s((x_3[0] if x_3 is Array and x_3.size() > 0 else J.gi(x_3, 0.0))) + " (") + J.mc_replace((x_3[1] if x_3 is Array and x_3.size() > 1 else J.gi(x_3, 1.0)), _RE0, "")) + ")")
				return ((("Level " + J.s(lv_1)) + ": ") + J.mc_join(J.mc_map(J.gi(J.gi(L_GameTown2.SPEC, b_2), lv_1), _f97), " or "))
			return cxRow(J.g(J.gi(L_GamePhasesTown.BUILD, b_2), "name"), J.mc_join(J.mc_map([3.0, 5.0], _f96), "<br>"))
		var _f98 = func(b_3 = null):
			return cxRow((b_3.get("name") if b_3 is Dictionary else J.g(b_3, "name")), (b_3.get("fx") if b_3 is Dictionary else J.g(b_3, "fx")), (J.s((b_3.get("min") if b_3 is Dictionary else J.g(b_3, "min"))) + "+"))
		var _f99 = func(k_13 = null):
			return cxRow(J.g(J.gi(L_GameDread.ORDERS, k_13), "name"), J.mcall(J.gi(L_GameDread.ORDERS, k_13), "pay", []))
		var _f100 = func(x_4 = null, i_19 = null):
			return cxRow((x_4[0] if x_4 is Array and x_4.size() > 0 else J.gi(x_4, 0.0)), (x_4[1] if x_4 is Array and x_4.size() > 1 else J.gi(x_4, 1.0)), ("Level " + J.s(J.add(i_19, 1.0))))
		return ((((((((((((((((((((((((J.s(cxP((("The Necropolis, the bounty board and the Reserve open once " + J.s((L_GamePhasesTown.OPEN_AT.get("town") if L_GamePhasesTown.OPEN_AT is Dictionary else J.g(L_GamePhasesTown.OPEN_AT, "town")))) + " gates are cleared."))) + "<p class=\"group-h\">Buildings</p>") + J.s(cxP((("Each has " + J.s(L_GamePhasesTown.BUILD_MAX)) + " levels. What each level costs:")))) + J.s(cxList(J.mc_map(L_GamePhasesTown.BUILD_COST, _f91)))) + J.s(cxP((("The " + J.mc_join(J.mc_map(J.mc_filter(J.call_static("Object", "keys", [L_GamePhasesTown.BUILD]), _f92), _f93), " and the ")) + " cost one step less: level 2 at the level-1 price, level 3 at the level-2 price. They last until New Game+.")))) + J.s(cxList(J.mc_map(J.call_static("Object", "keys", [L_GamePhasesTown.BUILD]), _f94)))) + J.s(cxP((("Levels 4 and 5 wait until the Throne of Ash has fallen. The newer buildings open as the town grows: the Charnel Yard with the town, the Library after " + J.s(3.0)) + " gate clears, the Embalmery after 4, the Bell Tower once a siege has been warned, the Apothecary at Forge level 2, the War table after your first raid, the Temple once you swear an oath.")))) + "<p class=\"group-h\">Specializations</p>") + J.s(cxP("At levels 3 and 5 a building offers two specializations. You pick one, and it is final for this cycle."))) + J.s(cxList(J.mc_map(J.call_static("Object", "keys", [L_GameTown2.SPEC]), _f95)))) + "<p class=\"group-h\">Library and Embalmery</p>") + J.s(cxP((((((("From Library level 2 you can take back every stat point you spent and spend them again: free the first time, then " + J.s(L_GameTown2.RESPEC_GOLD)) + " gold per level and ") + J.s(L_GameTown2.RESPEC_DUST)) + " bone dust, once every ") + J.s(L_GameTown2.RESPEC_DAYS)) + " days. The Embalmery keeps untried bodies from your gate runs (Keep for the Embalmery on the raise screen) and holds two plus its level; raise them in town with its bonus before they spoil.")))) + "<p class=\"group-h\">The town's dread</p>") + J.s(cxP((((((((((((((((((("Once sieges begin, the town keeps a dread meter from 0 to 100, starting at " + J.s(L_GameDread.DREAD_START)) + ". Every 20 raises in the gates add 2, a raid won on the two nearest gates adds ") + J.s(L_GameDread.DREAD_RAID)) + ", a new building level ") + J.s(L_GameDread.DREAD_BUILD)) + " and a siege lost ") + J.s(L_GameDread.DREAD_SIEGE_LOST)) + ". A siege won takes off ") + J.s(L_GameDread.DREAD_SIEGE_WON)) + ", a commission ") + J.s(L_GameDread.DREAD_COMM)) + " and a tithe at the Old Shrine (") + J.s(L_GamePhasesTown.b100(L_GameDread.TITHE_K))) + "% of your gold, once a day) ") + J.s(L_GameDread.DREAD_TITHE)) + ". Each dawn it drifts a point toward ") + J.s(L_GameDread.DREAD_REST)) + ".")))) + J.s(cxList(J.mc_map(L_GameDread.DREAD_BANDS, _f98)))) + "<p class=\"group-h\">Daily orders</p>") + J.s(cxP((("Once a building stands, the daily quest gives way to orders: three are posted at dawn, you take one, and it pays once when done, always with " + J.s(L_GamePhasesTown.b100(L_GameData.QUEST_XP))) + "% of a level. Only a Hunt pays a stat point.")))) + J.s(cxList(J.mc_map(J.call_static("Object", "keys", [L_GameDread.ORDERS]), _f99)))) + "<p class=\"group-h\">Upkeep</p>") + J.s(cxP((((("Every building level past 2 costs " + J.s(L_GameDread.UPKEEP)) + " gold a day per level past 2 per gate step of your deepest gate, paid at dawn. A building that cannot be paid loses its top level until a dawn pays it, and the town's dread rises by ") + J.s(L_GameDread.DREAD_UNPAID)) + ".")))) + "<p class=\"group-h\">Bell Tower defenses</p>") + J.s(cxList(J.mc_map(L_GameDread.BELL_DEF, _f100)))) + "<p class=\"group-h\">The Flesh Pit</p>") + J.s(cxP((((((((("Fuse two minions of the same role. The stronger survives with " + J.s(L_GamePhasesTown.FUSE_LV)) + " more level (never past your level + 2), the higher evolution, and both sets of traits up to ") + J.s(L_GamePhasesTown.FUSE_TRAITS)) + ". A minion can take part in at most ") + J.s(L_GamePhasesTown.FUSE_MAX)) + " fusions. It costs ") + J.s(L_GamePhasesTown.FUSE_GOLD)) + " gold per level of the two minions together.")))) + "<div class=\"btns\"><button class=\"btn small\" data-a=\"cx\" data-k=\"fusion\">Fusion</button></div>")
		pass
	if (k is String and k == "sieges"):
		var _f101 = func(b_4 = null):
			return J.gi(L_GamePhasesTown.SIEGE_PERK, b_4)
		var _f102 = func(b_5 = null):
			return cxRow(J.g(J.gi(L_GamePhasesTown.BUILD, b_5), "name"), J.g(J.gi(L_GamePhasesTown.SIEGE_PERK, b_5), "d"), ((("Level " + J.s(L_GamePhasesTown.bl(b_5))) + "/") + J.s(L_GamePhasesTown.BUILD_MAX)))
		return (((((J.s(J.add(cxP((((((("Once the Necropolis is open and your buildings have " + J.s(L_GamePhasesTown.SIEGE_BUILT)) + " levels between them, the living march on the necropolis every ") + J.s((L_GamePhasesTown.SIEGE_GAP[0] if L_GamePhasesTown.SIEGE_GAP is Array and L_GamePhasesTown.SIEGE_GAP.size() > 0 else J.gi(L_GamePhasesTown.SIEGE_GAP, 0.0)))) + " to ") + J.s((L_GamePhasesTown.SIEGE_GAP[1] if L_GamePhasesTown.SIEGE_GAP is Array and L_GamePhasesTown.SIEGE_GAP.size() > 1 else J.gi(L_GamePhasesTown.SIEGE_GAP, 1.0)))) + " days. The dawn before, a notice and a banner on the Necropolis warn you. The siege comes when that day ends (your last watch, or Rest until dawn), after tonight's raids have marched, so a Commander sent raiding is not on the walls. It costs no watch and cannot be skipped. Closing the game does not stop it: it starts again from the first wave.")), cxList([cxRow("The fight", (((((((J.s(L_GamePhasesTown.SIEGE_WAVES) + " waves on the normal battle screen, with every skill, order, potion and ultimate. Between waves you heal as between rooms (") + J.s(J.fcall(pct_, [(L_GameData.DIFF.get("heal") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "heal"))]))) + " HP, ") + J.s(J.fcall(pct_, [(L_GameData.DIFF.get("mana") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "mana"))]))) + " mana, your army ") + J.s(J.fcall(pct_, [(L_GameData.DIFF.get("mheal") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "mheal"))]))) + "); no doors, no events, no raising until the last wave falls. Downed minions never shatter. Curses, omens and difficulty do not apply.")), cxRow("The living", (((((((((("Militia spearmen (vanguard), crossbowmen (striker), chaplains (mender) and a witch-hunter (an elite reaper). The last wave is led by the " + J.s(L_GamePhasesTown.SIEGE_BOSS)) + ", who speaks a telegraphed ") + J.s(J.g(J.gi(L_GameGateRules.BOSS_ABIL, L_GamePhasesTown.SIEGE_MOVE), "name"))) + ". They stand at your level -") + J.s(L_GamePhasesTown.SIEGE_LV)) + " (the captain +") + J.s(L_GamePhasesTown.SIEGE_BOSS_LV)) + "), as hard as the deepest gate open to you. They drop that gate's gear at ") + J.s(J.fcall(pct_, [L_GamePhasesTown.SIEGE_DROP]))) + " of the usual odds.")), cxRow("Victory", (("Gold worth about " + J.s(L_GamePhasesTown.SIEGE_GOLD)) + " clears of the deepest open gate, bone dust, one piece of that gate's gear with a bonus line, and the raise screen for the last wave's bodies.")), cxRow("Guard and wall", (("On the night, before the first wave, choose one building to guard: a defeat cannot burn it (another burns instead, or you pay the fine if none is left). You can also send up to " + J.s(L_GamePhasesTown.SIEGE_WALL)) + " Reserve minions to the wall: they fight this siege in your front row without taking army places, and go back to the Reserve when it ends. Raiders and minions waiting at the gate cannot go.")), cxRow("Defeat", (((((("Fleeing counts as one. No XP is lost and nothing is deleted. One built building is damaged: its effects, siege perk included, are lost until you repair it on the Necropolis for " + J.s(J.fcall(pct_, [L_GamePhasesTown.SIEGE_REPAIR]))) + " of its current level's gold. Only one can be damaged at a time; a defeat while one is costs ") + J.s(J.fcall(pct_, [L_GamePhasesTown.SIEGE_FINE]))) + " of the gold you carry instead (at most about ") + J.s(L_GamePhasesTown.SIEGE_FINE_MAX)) + " clear's worth)."))]))) + "<p class=\"group-h\">Buildings on the walls</p>") + J.s(cxList(J.mc_map(J.mc_filter(J.call_static("Object", "keys", [L_GamePhasesTown.BUILD]), _f101), _f102)))) + J.s(siegeTiersCx())) + J.s(L_GameFights.fgCxHTML())) + J.s((cxP((((("Sieges fought: " + J.s(L_GamePlayer.T_("sieges"))) + ", held: ") + J.s(L_GamePlayer.T_("siegeWins"))) + ".")) if J.t(L_GamePlayer.T_("sieges")) else "")))
		pass
	if (k is String and k == "army"):
		var _f103 = func(n_9 = null, i_20 = null):
			return cxRow(J.mc_trim(n_9), (J.s(L_GameSkillsMarket.fxText(J.gi(L_GameSkillsMarket.STAGE_FX, J.add(i_20, 1.0)))) + " and one more trait."), (("+" + J.s(J.gi(L_GameSkillsMarket.EVOLVE_AT, J.add(i_20, 1.0)))) + " levels"))
		var _f104 = func(k_14 = null):
			return cxRow(J.g(J.gi(L_GameSkillsMarket.MARK, k_14), "name"), (((J.s(J.mcall(J.gi(L_GameSkillsMarket.MARK, k_14), "desc", [J.g(J.gi(L_GameSkillsMarket.MARK, k_14), "v")])) + ". Empowered: ") + J.s(J.mcall(J.gi(L_GameSkillsMarket.MARK, k_14), "desc", [(2.0 * J.n(J.g(J.gi(L_GameSkillsMarket.MARK, k_14), "v")))]))) + "."), J.g(J.gi(L_GameData.ROLES, J.g(J.gi(L_GameSkillsMarket.MARK, k_14), "role")), "label"))
		return ((((((J.s(J.add(J.add(cxP("The Army page is the command view over your army and the Reserve. Only its buttons change anything; filters and sorting change only what it shows."), cxList([cxRow("Command", "Power (attack x2 plus a quarter of health, added up over the army), damage per turn (the attack of every minion that strikes; menders heal instead), health, and the Reserve's power. Below them, one bar per role shows its share of the army; press one to show only that role."), cxRow("Slots", (("1, plus one per 2.5 Will, one per 4 levels, gear and the Crypt. At most " + J.s(L_GamePlayer.ARMY_CAP)) + ", plus the Crypt's levels. A raider away overnight keeps its place.")), cxRow("Filters and order", "Filter by role or show gear-bearers only, and sort the view by power, level, rank or stage. The view moves no one; the Order links re-order the army itself, and Cards or Compact sets how much each minion shows."), cxRow("Gear-bearers", "Armed foes (marked Armed) can wear a weapon, armor and relic from your bag once raised. On a minion, attack, strength, crit, Siphon and intelligence add to its attack; HP, constitution, ward, mana and will add to its HP."), cxRow("Quick equip", (("In town: the best " + J.s(L_UiScreens.QG_N)) + " pieces in your bag for you, or for any gear-bearer in the army or the Reserve, with what each would change. Give puts it on at once, and what it replaces goes back to your bag.")), cxRow("Raid squads", "Tonight's raid orders and their odds as they stand. The War table sets them.")])), L_GameStory.stCodexHTML())) + "<p class=\"group-h\">Evolution</p>") + J.s(cxP("A minion evolves at set levels above the level it was raised at. Each stage adds its own buff and one more trait, and an elite or boss may become a Commander. The Evolution list shows who is closest to the next stage."))) + J.s(cxList(J.mc_map(J.mc_slice(L_GameSkillsMarket.STAGES, 1.0), _f103)))) + "<p class=\"group-h\">Marks</p>") + J.s(cxP("At Elder a minion chooses one of two marks for its role. At Eternal it either empowers that mark, doubling its numbers, or takes the other at base strength. A choice never interrupts a fight: it waits for you out of battle, in the Marks section of the Army page. Fusion keeps the survivor's marks; the other's are lost."))) + J.s(cxList(J.mc_map(L_GameSkillsMarket.MARK_IDS, _f104))))
		pass
	if (k is String and k == "pit"):
		return J.add(pitCxHTML(), L_UiMap.spkTouches("pit"))
		pass
	if (k is String and k == "scars"):
		return J.add(scarsCxHTML(), L_GameDead.dmCxHTML())
		pass
	if (k is String and k == "crypt"):
		return J.add(cryptCxHTML(), L_UiMap.spkTouches("crypt"))
		pass
	if (k is String and k == "board"):
		return L_UiPanels.boardCxHTML()
		pass
	if (k is String and k == "dawn"):
		return L_UiPanels.dawnCxHTML()
		pass
	if (k is String and k == "purse"):
		return L_UiPanels.purseCxHTML()
		pass
	if (k is String and k == "valleypeople"):
		return L_UiMap.spkCxHTML()
		pass
	if (k is String and k == "research"):
		return researchCxHTML()
		pass
	if (k is String and k == "reserve"):
		return J.add(cxP((((((("Places beside the army. It opens with the Necropolis and holds " + J.s(L_GamePlayer.RESERVE_BASE)) + " minions, +") + J.s(L_GamePlayer.RESERVE_CRYPT)) + " per Crypt level (now ") + J.s(L_GamePhasesTown.reserveMax())) + ").")), cxList([cxRow("In the Reserve", "Minions in the Reserve do not fight, take damage, heal or earn XP. They keep their gear, traits, level and name, keep up with your Will and gear, and leave the Reserve at full HP with every wound gone."), cxRow("Moving", "Free and instant, in town only: To army, To reserve, or Swap, which trades an army minion and one in the Reserve in one press. The Reserve has its own Order links."), cxRow("Raising into it", "When your army is full, the raise screen can raise straight into the Reserve while it has room."), cxRow("Raids", "A Commander may take Reserve minions on a raid. Away overnight, each keeps its place in the army or the Reserve, so a siege raise cannot fill it, and steps back in at dawn. If both are full when they come home (a burned Crypt, say), they wait at the gate until you make room or release one. No one is lost."), cxRow("Fusion and gear", "The Flesh Pit fuses minions in the Reserve too, and Quick equip can arm a gear-bearer in the Reserve."), cxRow("Over the limit", "A Reserve holding more than its places keeps everyone; it only takes no one new."), cxRow("Loadouts", (("In town, the Gear page keeps " + J.s(L_GamePhasesTown.LOADOUT_N)) + " named loadouts: your worn gear, who stands in the army and who sits in the Reserve, and your ultimate. Use puts it all back as far as it can and names what it could not."))]))
		pass
	if (k is String and k == "fusion"):
		var _f105 = func(_p0 = null):
			var c_1 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			return (cxRow(J.g(J.gi(L_GameSkillsMarket.TRAITS, c_1), "name"), ((J.s(J.g(J.gi(L_GameSkillsMarket.TRAITS, c_1), "desc")) + " ") + J.s(J.g(J.gi(L_GameSkillsMarket.TRAITS, c_1), "story"))), "Found") if J.t(L_GamePhasesTown.compoundFound(c_1)) else cxRow("???", "Two traits that have not yet met in the pit."))
		return ((J.s(J.add(cxP("The Flesh Pit on the Necropolis fuses two minions of the same role into one, in town. Minions in the Reserve can be fused too."), cxList([cxRow("Who survives", (("The higher level (on a tie, the higher evolution). It ends " + J.s(L_GamePhasesTown.FUSE_LV)) + " level above the higher of the two, never past your level + 2, keeps the higher evolution stage of the two, starts its next level afresh and rises at full HP. The new level may make it evolve on the spot.")), cxRow("Traits", (("The survivor keeps its own traits, then takes the other's that it lacks until it carries " + J.s(L_GamePhasesTown.FUSE_TRAITS)) + ". Commander passes only to an elite or a boss.")), cxRow("Limit", (("A minion can take part in at most " + J.s(L_GamePhasesTown.FUSE_MAX)) + " fusions, counting those its partner already took.")), cxRow("Cost", (J.s(L_GamePhasesTown.FUSE_GOLD) + " gold per level of the two minions together.")), cxRow("Gear", "The consumed minion's gear returns to your bag."), cxRow("Compounds", "When a fusion brings together two traits that belong together, they fuse into one compound trait: one slot that counts as both, with something more besides. It happens before the trait limit, and only in the pit. Each trait joins at most one compound, and compounds never fuse further. The pit shows when something new will form.")]))) + "<p class=\"group-h\">Compounds</p>") + J.s(cxList(J.mc_map(L_GameSkillsMarket.COMPOUNDS, _f105))))
		pass
	if (k is String and k == "forge"):
		var _f106 = func(b_6 = null):
			var _t107 = metName(b_6)
			return (_t107 if (_t107 is Array or _t107 is Dictionary or (_t107 and _t107 == _t107)) else (J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), b_6) if J.t((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills"))) else (L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills"))))
		var _f108 = func(b_7 = null):
			var I = L_GameForge.hfInfo(b_7)
			var c_2 = L_GameForge.hfCost(b_7)
			var _f109 = func(k_15 = null):
				return (("<span>" + J.s(L_UiPanels.statTxt(k_15, L_GameForge.hfLineVal(I, k_15)))) + "</span>")
			return cxRow(b_7, ((((((((((J.mc_join(J.mc_map(J.gi(L_GameForge.HF_LINES, b_7), _f109), " &middot; ") + "<br>") + J.s((J.n((I.get("n") if I is Dictionary else J.g(I, "n"))) - (1.0 if J.t((I.get("pw") if I is Dictionary else J.g(I, "pw"))) else 0.0)))) + " lines") + (" and a minor power" if J.t((I.get("pw") if I is Dictionary else J.g(I, "pw"))) else "")) + ". Costs ") + J.s((c_2.get("g") if c_2 is Dictionary else J.g(c_2, "g")))) + " gold and ") + J.s((c_2.get("d") if c_2 is Dictionary else J.g(c_2, "d")))) + " dust.") + (((("<br><b>" + J.s(J.g(J.gi(L_GameForge.HF_POW, (I.get("pw") if I is Dictionary else J.g(I, "pw"))), "name"))) + "</b>: ") + J.s(J.g(J.gi(L_GameForge.HF_POW, (I.get("pw") if I is Dictionary else J.g(I, "pw"))), "desc"))) if J.t((I.get("pw") if I is Dictionary else J.g(I, "pw"))) else "")))
		return ((((J.s(J.add(cxP("At the Forge (the Market) a boss, Tower warden, secret master or Hunger heart, gold and bone dust forge a heartforged piece: an item of that boss's set in the slot you pick, whose bonus lines you choose from the boss's six instead of rolling them, at the top of their range. Secret masters and the Hunger give three: two lines and a minor power. Reforging a heartforged piece re-rolls its values, never its lines; a second heart of the same boss swaps one line. The forge warns before it spends a heart a unique you hold still needs to awaken."), cxList(J.mc_map(J.mc_filter(J.call_static("Object", "keys", [L_GameForge.HF_LINES]), _f106), _f108)))) + "<p class=\"group-h\">Hell Tower forge</p>") + J.s(cxP((((((J.s(L_GameForge.TW_FORGE_N) + " Tower trophies and ") + J.mc_toLocaleString(L_GameForge.TW_FORGE_GOLD)) + " gold forge a Throne of Ash piece in the slot you pick, ") + J.s(J.m_round((J.n(L_GameForge.TW_EXTRA) * 100.0)))) + "% of the time with an extra line.")))) + "<p class=\"group-h\">Late gold</p>") + J.s(cxP((("Past level " + J.s(L_GameForge.GOLD_SOFT_LV)) + " the level part of kill and vault gold grows at a third of its rate: later gold comes from difficulty, curses, pacts and what you sell."))))
		pass
	if (k is String and k == "endings"):
		if (not J.t((L_GameData.S.get("lastPage") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lastPage"))) and not J.t(J.length_(((L_GameData.S.get("endHist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "endHist")) if J.t((L_GameData.S.get("endHist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "endHist"))) else [])))):
			return cxP("The Ledger keeps its last page shut until what waits under Vane Abbey has fallen. Open the drowned door with either of its keys, cross the Scriptorium and end the Hunger, and the book will ask you how it ends.")
			pass
		var _f110 = func(E_ = null):
			return cxRow((E_.get("name") if E_ is Dictionary else J.g(E_, "name")), ((((((("&ldquo;" + J.s((E_.get("line") if E_ is Dictionary else J.g(E_, "line")))) + "&rdquo; Title: ") + J.s((E_.get("title") if E_ is Dictionary else J.g(E_, "title")))) + ". New Game+ becomes ") + J.s((E_.get("cycle") if E_ is Dictionary else J.g(E_, "cycle")))) + ": ") + J.s((E_.get("ngp") if E_ is Dictionary else J.g(E_, "ngp")))))
		var _f111 = func(id_5 = null):
			var I_1 = J.gi(L_GameAbbey.INSCRIPTIONS, id_5)
			return cxRow((I_1.get("name") if I_1 is Dictionary else J.g(I_1, "name")), (((("Earned by " + J.s((I_1.get("need") if I_1 is Dictionary else J.g(I_1, "need")))) + ". ") + J.s((I_1.get("desc") if I_1 is Dictionary else J.g(I_1, "desc")))) + (" Written." if J.t(L_GameAbbey.hasInsc(id_5)) else "")))
		return (((J.s(J.add(cxP("When the Hunger falls the Ledger opens at its last page and asks once each cycle. The page waits on the Gates page: you can answer later, and the gates stay open. Either answer lets you keep playing the cycle; it decides what New Game+ becomes."), cxList(J.mc_map(J.call_static("Object", "values", [L_GameAbbey.ENDINGS]), _f110)))) + "<p class=\"group-h\">Ledger inscriptions</p>") + J.s(cxP((("Each ending lets you write one inscription you earned in that cycle. Inscriptions are permanent and stay through every New Game+, at most " + J.s(L_GameAbbey.INSC_MAX)) + ".")))) + J.s(cxList(J.mc_map(L_GameAbbey.INSC_IDS, _f111))))
		pass
	if (k is String and k == "modes"):
		var _f112 = func(m_4 = null):
			return cxRow(J.g(J.gi(L_GameModes.NG_MODES, m_4), "name"), J.g(J.gi(L_GameModes.NG_MODES, m_4), "desc"))
		var _f113 = func(c_3 = null):
			return cxRow(J.gi(J.gi(L_GameModes.CUSTOM_KEYS, c_3), 3.0), (((((J.s((50.0 if (c_3 is String and c_3 == "siege") else J.gi(J.gi(L_GameModes.CUSTOM_KEYS, c_3), 0.0))) + "% to ") + J.s(J.gi(J.gi(L_GameModes.CUSTOM_KEYS, c_3), 1.0))) + "%") + (", or off" if (c_3 is String and c_3 == "siege") else "")) + ((". This game: " + ("off" if ((c_3 is String and c_3 == "siege") and not J.t(J.gi(L_GameModes.custOf(), c_3))) else (J.s(J.gi(L_GameModes.custOf(), c_3)) + "%"))) if J.t(L_GameModes.custOf()) else "")))
		var _f114 = func(id_6 = null):
			return cxRow(J.g(J.gi(L_GamePlayer.TITLE, id_6), "name"), J.g(J.gi(L_GamePlayer.TITLE, id_6), "req"))
		return ((((((J.s(J.add(cxP("A mode is chosen at New game (Settings) and kept for the whole game, New Game+ too."), cxList(J.mc_map(J.call_static("Object", "keys", [L_GameModes.NG_MODES]), _f112)))) + "<p class=\"group-h\">Custom difficulty</p>") + J.s(cxP("Each setting moves in steps of 10%. A game that eases any of them (foes or sieges below 100%, raise or gold above) is Custom and earns no titles; making it only harder keeps them."))) + J.s(cxList(J.mc_map(L_GameModes.CUSTOM_IDS, _f113)))) + "<p class=\"group-h\">Ironman titles</p>") + J.s(cxList(J.mc_map(L_GameModes.IRON_TITLES, _f114)))) + J.s((cxP((("This is an Ironman game: " + J.s(J.bor((L_GameData.S.get("ironDeaths") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ironDeaths")), 0.0))) + " falls so far.")) if J.t(L_GameModes.ironOn()) else "")))
		pass
	if (k is String and k == "codes"):
		var _f115 = func(t_12 = null, i_21 = null):
			return cxRow(J.s(J.add(i_21, 1.0)), t_12)
		return (((J.s(J.add(J.add(cxP("A challenge code starts a new game (Settings, New game, Challenge code) in a valley everyone with the same code shares. Codes stay on your device: copy one to a friend and compare how far you got."), cxP("A code is two parts in base 36: the seed, then the rules with a check letter at the end, so a mistyped code is refused. The rules are Ironman and the five custom settings.")), (cxP((("This game is the challenge " + J.s(J.g((L_GameData.S.get("code") if L_GameData.S is Dictionary else J.g(L_GameData.S, "code")), "c"))) + ".")) if J.t(L_GamePlaylog.chOn()) else ""))) + "<p class=\"group-h\">What a code fixes</p>") + J.s(cxP("Each of these draws from its own stream, keyed by the day (and the gate, room and door), so what you do elsewhere never shifts it. The fights themselves are not fixed: your choices change them."))) + J.s(cxList(J.mc_map(L_GamePlaylog.CH_SEEDED, _f115))))
		pass
	if (k is String and k == "playlog"):
		return J.add(J.add(cxP("The play log is off until you turn it on (Records or How I play, on the Ledger). It is kept in this browser only, apart from your save, and never sent anywhere. When it grows past about 2 MB the oldest runs are dropped."), cxList([cxRow("Runs", "The gate, difficulty, rooms, the outcome, minutes of play (idle time left out) and actions."), cxRow("Deaths", "The room, the blow and its move, whether its foe showed an intent, your HP before it, and the answers you had left."), cxRow("Choices", "Doors, events, orders and skills cast, room by room."), cxRow("Town", "What you bought, built and crafted, and the time on each tab, day by day."), cxRow("Never opened", "Tabs, Codex pages and buildings you have not used.")])), cxP("Export play log (Records) saves it as a JSON file. Only you choose to share it. The game's balance bot can replay it against its own play at the same gates and levels."))
		pass
	if (k is String and k == "records"):
		var _f116 = func(r_5 = null):
			return cxRow((J.mc_toUpperCase(J.mc_charAt(J.gi(L_GameGateRules.REC_NAME, r_5), 0.0)) + J.s(J.mc_slice(J.gi(L_GameGateRules.REC_NAME, r_5), 1.0))), (J.gi(CDX_REC, r_5) if J.t(J.gi(CDX_REC, r_5)) else ""))
		return ((J.s(J.add(cxP("The Records page on the Ledger keeps your personal bests through every New Game+. A new best flashes a banner, once per run and kind, but never for a first record."), cxList(J.mc_concat(J.mc_map(L_GameGateRules.REC_NUM, _f116), [cxRow("Fastest clears", "The fewest turns from the first room to the fallen boss, for each gate, on any difficulty."), cxRow("Fastest Rift dives", (("The fewest turns to clear a dive, for each band of " + J.s(L_GameGateRules.RIFT_BAND)) + " depths. A dive at depth 12 counts for 10 and deeper.")), cxRow("Secret masters", "The day you first slew each one.")])))) + "<p class=\"group-h\">History</p>") + J.s(cxP((("The History page counts every run: runs, clears, falls, flights, rooms, kills, XP, gold, gear and the dead raised. Its lifetime analytics add your win rate, average turns per clear, favorite gate, bosses slain, Souls harvested and win streak. Each of the last " + J.s(L_GameGateRules.HIST_N)) + " runs opens Details: the boss, your best minion, your level, damage dealt and taken, the biggest hit, the omen, the curse and the difficulty."))))
		pass
	if (k is String and k == "valley"):
		return L_UiMap.cxValleyHTML()
		pass
	if (k is String and k == "phyl"):
		return J.add(L_UiPanels.cxPhylHTML(), L_GameMarks.mkCxHTML())
		pass
	if (k is String and k == "villages"):
		return J.add(L_UiMap.cxVillagesHTML(), L_UiMap.spkTouches("villages"))
		pass
	if (k is String and k == "rival"):
		return L_UiRivalTrials.cxRivalHTML()
		pass
	if (k is String and k == "trials"):
		return L_UiRivalTrials.cxTrialsHTML()
		pass
	if (k is String and k == "bonds"):
		return cxBondsHTML()
		pass
	if (k is String and k == "chains"):
		return cxChainsHTML()
		pass
	if (k is String and k == "bounties"):
		var _f117 = func(b_8 = null):
			return cxRow(J.mcall(J.gi(L_GamePhasesTown.BOUNTIES, b_8), "t", [J.g(J.gi(L_GamePhasesTown.BOUNTIES, b_8), "n")]), ("Only offered once it makes sense for you." if J.t(J.g(J.gi(L_GamePhasesTown.BOUNTIES, b_8), "ok")) else "Can be offered any day."))
		return J.add(cxP((("The board holds up to " + J.s(L_GamePhasesTown.BOUNTY_N)) + " contracts. It starts full, and each dawn one new contract goes up while there is room; progress counts from then. Contracts never expire and leaving one costs nothing. Claim finished ones in town. Rewards are gold, Grave Salts, bone dust, or a piece of gear from your deepest open gate with bonus lines. Gold and bone dust grow with your level and your deepest open gate.")), cxList(J.mc_map(J.call_static("Object", "keys", [L_GamePhasesTown.BOUNTIES]), _f117)))
		pass
	if (k is String and k == "collection"):
		var _f118 = func(f_3 = null):
			var _f119 = func(t_13 = null):
				return J.eq(L_GameCollection.famOf(t_13), f_3)
			return cxRow(J.g(J.gi(L_GameCollection.FAMS, f_3), "name"), (((J.s(J.length_(J.mc_filter(L_GamePlayer.TITLES, _f119))) + " titles. Inscribed: ") + J.s(J.g(J.gi(L_GameCollection.FAMS, f_3), "perk"))) + "."))
		var _f120 = func(m_5 = null):
			var M_1 = J.gi(L_GameCollection.MILESTONES, m_5)
			var st_1 = L_GameCollection.msSteps(m_5)
			var _f121 = func(n_10 = null, i_22 = null):
				return (((("<span>" + J.s(n_10)) + "</span>: <span>") + J.s(J.gi((M_1.get("rew") if M_1 is Dictionary else J.g(M_1, "rew")), i_22))) + "</span>")
			return cxRow((M_1.get("name") if M_1 is Dictionary else J.g(M_1, "name")), ((("<span>" + J.s((M_1.get("unit") if M_1 is Dictionary else J.g(M_1, "unit")))) + "</span><br>") + J.mc_join(J.mc_map(st_1, _f121), "<br>")))
		var _f122 = func(k_16 = null):
			var _f123 = func(id_7 = null):
				return cxRow(J.g(J.gi(J.gi(L_GameCollection.COS, k_16), id_7), "name"), L_GameCollection.cosSrc(k_16, id_7))
			return ((("<p class=\"group-h\">" + J.s(J.gi(L_GameCollection.COS_KINDS, k_16))) + "</p>") + J.s(cxList(J.mc_map(J.call_static("Object", "keys", [J.gi(L_GameCollection.COS, k_16)]), _f123))))
		return ((((((((((((J.s(cxP("The Collection page holds your titles, by family, and the milestones of what you have gathered. All of it stays through New Game+.")) + "<p class=\"group-h\">Inscriptions</p>") + J.s(cxP((("Up to three earned titles can be inscribed beside the one you wear: a slot opens at each of " + J.mc_join(L_GameCollection.INSC_AT, ", ")) + " titles. An inscribed title gives its family's perk, not its own bonus, and only one title of each family can be inscribed, so perks never stack. Inscribe and erase in town, as often as you like.")))) + "<p class=\"group-h\">Families</p>") + J.s(cxList(J.mc_map(L_GameCollection.FAM_IDS, _f118)))) + "<p class=\"group-h\">Milestones</p>") + J.s(cxP("Six collections pay at three steps each, once and for good. The middle step eases a rule a little; the first and last give a cosmetic."))) + J.s(cxList(J.mc_map(L_GameCollection.MS_IDS, _f120)))) + "<p class=\"group-h\">Cosmetics</p>") + J.s(cxP("Twenty-seven looks, worn from the Cosmetics page of the Collection page in town: robes and staff heads for the hero, a banner behind your army in a fight, a night backdrop for one gate's battles and a cover for the Ledger's pages. They change nothing but how things look. Each is yours once its family, milestone step or title is, and a finished family also puts its seal on the hero card."))) + J.mc_join(J.mc_map(L_GameCollection.COS_KIND_IDS, _f122), "")) + "<p class=\"group-h\">Hidden titles</p>") + J.s(cxP((((("Epic and rarer titles stay hidden until earned. Once you hold " + J.s(L_GameCollection.HINT_AT)) + " titles (") + J.s(L_GameCollection.HINT_AT_PAGES)) + " with the Pages milestone), each hidden title shows a hint: its requirement with most words cut to their first letter."))))
		pass
	if (k is String and k == "titles"):
		var _f124 = func(g = null):
			var _f125 = func(t_14 = null):
				return J.eq((t_14.get("grp") if t_14 is Dictionary else J.g(t_14, "grp")), g)
			return J.length_(J.mc_filter(L_GamePlayer.TITLES, _f125))
		var by = _f124
		var _f126 = func(n_11 = null, i_23 = null):
			var _f127 = func(t_15 = null):
				return J.eq((t_15.get("r") if t_15 is Dictionary else J.g(t_15, "r")), i_23)
			return ((J.s(J.length_(J.mc_filter(L_GamePlayer.TITLES, _f127))) + " ") + J.mc_toLowerCase(n_11))
		var rc = J.mc_join(J.mc_map(L_GameData.TIERS, _f126), ", ")
		var _f128 = func(g_1 = null):
			return ((J.s(J.fcall(by, [g_1])) + " for ") + J.s((g_1 if (g_1 is String and g_1 == "Hell Tower") else J.mc_toLowerCase(g_1))))
		var _f129 = func(n_12 = null, i_24 = null):
			return (((J.s(n_12) + " x") + J.s(J.gi(L_GamePlayer.RARITY_MUL, i_24))) if J.gt(J.gi(L_GamePlayer.RARITY_MUL, i_24), 1.0) else "")
		var _f130 = func():
			var n_13 = {}
			var _f131 = func(t_16 = null):
				var _f132 = func(k_17 = null):
					J.si(n_13, k_17, J.add((J.gi(n_13, k_17) if J.t(J.gi(n_13, k_17)) else 0.0), 1.0))
				return J.mc_forEach(J.call_static("Object", "keys", [((t_16.get("b") if t_16 is Dictionary else J.g(t_16, "b")) if J.t((t_16.get("b") if t_16 is Dictionary else J.g(t_16, "b"))) else {})]), _f132)
			J.mc_forEach(L_GamePlayer.TITLES, _f131)
			var _f133 = func(a_4 = null, b_9 = null):
				return (J.n(J.gi(n_13, b_9)) - J.n(J.gi(n_13, a_4)))
			var _f134 = func(k_18 = null):
				var L_ = (J.gi(L_GamePlayer.TBUFF_L, k_18) if J.t(J.gi(L_GamePlayer.TBUFF_L, k_18)) else J.gi(L_GameData.STATL, k_18))
				var pc__1 = (not not J.t(J.gi(L_GamePlayer.TBUFF_L, k_18)))
				var _f135 = func(x_5 = null):
					return J.eq((x_5[0] if x_5 is Array and x_5.size() > 0 else J.gi(x_5, 0.0)), (L_[0] if L_ is Array and L_.size() > 0 else J.gi(L_, 0.0)))
				var twin = (J.mc_some(J.call_static("Object", "values", [L_GamePlayer.TBUFF_L]), _f135) if J.t((not (pc__1 is Array or pc__1 is Dictionary or (pc__1 and pc__1 == pc__1)))) else (not (pc__1 is Array or pc__1 is Dictionary or (pc__1 and pc__1 == pc__1))))
				var _f136 = func(x_6 = null):
					return J.eq((x_6[0] if x_6 is Array and x_6.size() > 0 else J.gi(x_6, 0.0)), (L_[0] if L_ is Array and L_.size() > 0 else J.gi(L_, 0.0)))
				return cxRow((J.s((L_[0] if L_ is Array and L_.size() > 0 else J.gi(L_, 0.0))) + (" (percent)" if ((pc__1 is Array or pc__1 is Dictionary or (pc__1 and pc__1 == pc__1)) and J.mc_some(J.call_static("Object", "values", [L_GameData.STATL]), _f136)) else (" (flat)" if (twin is Array or twin is Dictionary or (twin and twin == twin)) else ""))), ((("Lowers " if J.lt((L_[2] if L_ is Array and L_.size() > 2 else J.gi(L_, 2.0)), 0.0) else "Raises ") + "it by a percent of the total.") if (pc__1 is Array or pc__1 is Dictionary or (pc__1 and pc__1 == pc__1)) else ("Added like the same stat on gear" + (" (in percentage points)." if J.t((L_[1] if L_ is Array and L_.size() > 1 else J.gi(L_, 1.0))) else "."))), ((J.s(J.gi(n_13, k_18)) + " title") + ("s" if J.gt(J.gi(n_13, k_18), 1.0) else "")))
			return J.mc_map(J.mc_sort(J.call_static("Object", "keys", [n_13]), _f133), _f134)
		return ((((((((((J.s(cxP((((("Titles are earned once and kept forever, even through New Game+. Each gives a small bonus, but only the one you wear counts. There are " + J.s((float(L_GamePlayer.TITLES.size()) if L_GamePlayer.TITLES is Array else J.length_(L_GamePlayer.TITLES)))) + ": ") + J.mc_join(J.mc_map(["Gates", "Hell Tower", "Curses and events", "Deeds"], _f128), ", ")) + "."))) + "<p class=\"group-h\">Rarity</p>") + J.s(cxP((((((("Titles come in the same rarities as gear: " + J.s(rc)) + ". A rarer title gives a bigger bonus (") + J.mc_join(J.mc_filter(J.mc_map(L_GameData.TIERS, _f129), J.builtin("Boolean")), ", ")) + "). ") + J.mc_replace(J.mc_join(J.mc_slice(L_GameData.TIERS, L_GamePlayer.HIDDEN_FROM), ", "), _RE1, " and $1")) + " titles stay hidden as \"???\" until you earn them.")))) + "<p class=\"group-h\">Collection</p>") + J.s(cxP((((("Every " + J.s(L_GamePlayer.TCOL_STEP)) + " titles you have earned add 1% gold from kills, up to +") + J.s(L_GamePlayer.TCOL_MAX)) + "%, whatever you wear. It is not combat power, and it stays through New Game+.")))) + J.s(cxP((J.s(L_GamePlayer.titleColTxt(L_GamePlayer.titlesGot())) + ".")))) + J.s(cxP("The Collection page filters by earned, locked, close to earning and rarity, and titles that count something show how far along you are."))) + J.s(cxP("Many titles count lifetime deeds that survive New Game+: gate clears and fast clears, Tower floors and climbs, Rift dives, fusions and minion levels, runs under each omen, bestiary mastery, the uniques and gold you hold, and the titles you have earned."))) + "<p class=\"group-h\">Kinds of title bonus</p>") + J.s(cxList(J.fcall(_f130, [])))) + "<div class=\"btns\"><button class=\"btn small\" data-a=\"tab\" data-k=\"titles\">Open the Collection page</button></div>")
		pass
	return ""

static func cxLow(s = null):
	return (J.mc_toLocaleLowerCase(s, "tr") if J.eq((L_Scenes.VIEW.get("lang") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "lang")), "tr") else J.mc_toLowerCase(s))

static func cxQuery():
	var q = cxLow(J.mc_trim(J.s(((L_UiIcons.ui.get("cxq") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "cxq")) if J.t((L_UiIcons.ui.get("cxq") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "cxq"))) else ""))))
	return (q if ((float(q.size()) if q is Array else J.length_(q)) >= 2.0) else "")

static func cxPlain(x = null):
	var _f1 = func(t = null):
		var _f2 = func(e = null):
			return (J.gi(CX_ENT, e) if J.t(J.gi(CX_ENT, e)) else " ")
		t = J.mc_replace(t, J.re("&[a-z#0-9]+;", "gi"), _f2)
		return (L_UiView.trText(t) if (J.eq((L_Scenes.VIEW.get("lang") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "lang")), "tr") and J.mc_test(_RE3, t)) else t)
	return cxLow(J.mc_join(J.mc_map(J.mc_split(x, _RE2), _f1), " "))

static func cxSearchHTML():
	var q = cxQuery()
	var n = 0.0
	var h = ""
	for _it1 in J.iter(CODEX):
		var k = (_it1[0] if _it1 is Array and _it1.size() > 0 else J.gi(_it1, 0.0))
		var name = (_it1[1] if _it1 is Array and _it1.size() > 1 else J.gi(_it1, 1.0))
		if (k is String and k == "ask"):
			continue
			pass
		var html = codexSection(k)
		if not (html is Array or html is Dictionary or (html and html == html)):
			continue
			pass
		var _t2 = J.mc_match(html, J.re("<div class=\"tt-row cx-row\">[\\s\\S]*?<\\/div><\\/div><\\/div>|<p class=\"help-p\">[\\s\\S]*?<\\/p>", "g"))
		var _f3 = func(b = null):
			return J.mc_includes(cxPlain(b), q)
		var bits = J.mc_filter((_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else []), _f3)
		if not J.t((float(bits.size()) if bits is Array else J.length_(bits))):
			continue
			pass
		n = J.add(n, (float(bits.size()) if bits is Array else J.length_(bits)))
		var _f4 = func(b_1 = null):
			return (b_1 if J.mc_startsWith(b_1, "<p") else (("<div class=\"items\">" + J.s(b_1)) + "</div>"))
		h = (J.s(h) + ((((("<p class=\"group-h\">" + J.s(name)) + " <button class=\"linkbtn\" data-a=\"cx\" data-k=\"") + J.s(k)) + "\">open page</button></p>") + J.mc_join(J.mc_map(bits, _f4), "")))
		pass
	return (((("<p class=\"q-note\">" + ((((((J.s(n) + " match") + ("es" if J.gt(n, 1.0) else "")) + " for \"") + J.mc_replace(q, J.re("[&<>]", "g"), "")) + "\". <button class=\"linkbtn\" data-a=\"cxclear\">Clear</button>") if (n is Array or n is Dictionary or (n and n == n)) else (("Nothing in the Codex mentions \"" + J.mc_replace(q, J.re("[&<>]", "g"), "")) + "\". <button class=\"linkbtn\" data-a=\"cxclear\">Clear</button>"))) + "</p><div class=\"cx-hits\">") + J.s(h)) + "</div>")

static var _cx_key := ""
static var _cx_now = null

static func cxHash(k = null):
	return L_Native.cxHash(k)

static func cxHash__js(k = null):
	var s = J.mc_replace(codexSection(k), J.re("\\d+", "g"), "")
	var h = 5381.0
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, (float(s.size()) if s is Array else J.length_(s)))):
			break
		h = J.bxor((J.n(h) * 33.0), J.mc_charCodeAt(s, i))
		pass
	return J.mc_toString(J.ushr(h, 0.0), 36.0)

static func cxFresh(open = null):
	if not J.t((CXS.get("v") if CXS is Dictionary else J.g(CXS, "v"))):
		var _xs1 = J.exc_save()
		var _t2 = J.call_static("localStorage", "getItem", [CX_SEEN_KEY])
		if CXS is Dictionary: CXS["v"] = J.call_static("JSON", "parse", [(_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else "null")])
		else: J.sk(CXS, "v", J.call_static("JSON", "parse", [(_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else "null")]))
		pass
		if J.exc != null:
			var e = J.exc_take()
			pass
		J.exc_restore(_xs1)
		if (not J.t((CXS.get("v") if CXS is Dictionary else J.g(CXS, "v"))) or (not J.eq(J.typeof_((CXS.get("v") if CXS is Dictionary else J.g(CXS, "v"))), "object"))):
			if CXS is Dictionary: CXS["v"] = null
			else: J.sk(CXS, "v", null)
			pass
		pass
	var now = {}
	# R77: every section's hash only when the game or the language changed since the last look
	var ck := str(J.s(L_GamePlayer.TAB.get("last")).hash()) + "|" + J.s(J.g(L_Scenes.VIEW, "lang"))
	if ck == _cx_key and _cx_now is Dictionary:
		now = _cx_now.duplicate()
	else:
		for _it3 in J.iter(CODEX):
			var k = (_it3[0] if _it3 is Array and _it3.size() > 0 else J.gi(_it3, 0.0))
			J.si(now, k, cxHash(k))
			pass
		_cx_key = ck
		_cx_now = now.duplicate()
	var first = (not J.t((CXS.get("v") if CXS is Dictionary else J.g(CXS, "v"))))
	if (first is Array or first is Dictionary or (first and first == first)):
		if CXS is Dictionary: CXS["v"] = J.call_static("Object", "assign", [{}, now])
		else: J.sk(CXS, "v", J.call_static("Object", "assign", [{}, now]))
		pass
	var _f4 = func(c = null):
		return (c[0] if c is Array and c.size() > 0 else J.gi(c, 0.0))
	var _f5 = func(k_1 = null):
		return ((not J.eq(J.gi((CXS.get("v") if CXS is Dictionary else J.g(CXS, "v")), k_1), J.gi(now, k_1))) if J.t((not J.eq(k_1, open))) else (not J.eq(k_1, open)))
	var fresh = J.mc_filter(J.mc_map(CODEX, _f4), _f5)
	if ((first is Array or first is Dictionary or (first and first == first)) or (not J.eq(J.gi((CXS.get("v") if CXS is Dictionary else J.g(CXS, "v")), open), J.gi(now, open)))):
		J.si((CXS.get("v") if CXS is Dictionary else J.g(CXS, "v")), open, J.gi(now, open))
		var _xs6 = J.exc_save()
		J.call_static("localStorage", "setItem", [CX_SEEN_KEY, J.call_static("JSON", "stringify", [(CXS.get("v") if CXS is Dictionary else J.g(CXS, "v"))])])
		pass
		if J.exc != null:
			var e_1 = J.exc_take()
			pass
		J.exc_restore(_xs6)
		pass
	return fresh

static func cxMark(root = null):
	var _t1 = (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)
	var q = (cxQuery() if J.t((J.eq((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "codex") if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else (J.eq((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "codex") if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1))
	var _t2 = ((root.get("querySelector") if root is Dictionary else J.g(root, "querySelector")) if J.t((root if (q is Array or q is Dictionary or (q and q == q)) else q)) else (root if (q is Array or q is Dictionary or (q and q == q)) else q))
	var box = (J.mcall(root, "querySelector", [".cx-hits"]) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	if (not (box is Array or box is Dictionary or (box and box == box)) or (not J.eq(J.typeof_(J.g(J.builtin("document"), "createTreeWalker")), "function"))):
		return null
		pass
	var w = J.call_static("document", "createTreeWalker", [box, 4.0])
	var list = []
	var n = null
	while true:
		var _t4 = J.mcall(w, "nextNode", [])
		n = _t4
		if not ((_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4))):
			break
		if J.mc_includes(cxLow((n.get("nodeValue") if n is Dictionary else J.g(n, "nodeValue"))), q):
			J.mc_push(list, n)
			pass
		pass
	for t in J.iter(list):
		var v = (t.get("nodeValue") if t is Dictionary else J.g(t, "nodeValue"))
		var low = cxLow(v)
		var f = J.call_static("document", "createDocumentFragment", [])
		var i = 0.0
		var j = null
		if (not J.eq((float(low.size()) if low is Array else J.length_(low)), (float(v.size()) if v is Array else J.length_(v)))):
			continue
			pass
		while true:
			var _t6 = J.mc_indexOf(low, q, i)
			j = _t6
			if not ((_t6 >= 0.0)):
				break
			if J.gt(j, i):
				J.mcall(f, "appendChild", [J.call_static("document", "createTextNode", [J.mc_slice(v, i, j)])])
				pass
			var m = J.call_static("document", "createElement", ["mark"])
			if m is Dictionary: m["className"] = "cx-hit"
			else: J.sk(m, "className", "cx-hit")
			if m is Dictionary: m["textContent"] = J.mc_slice(v, j, J.add(j, (float(q.size()) if q is Array else J.length_(q))))
			else: J.sk(m, "textContent", J.mc_slice(v, j, J.add(j, (float(q.size()) if q is Array else J.length_(q)))))
			J.mcall(f, "appendChild", [m])
			i = J.add(j, (float(q.size()) if q is Array else J.length_(q)))
			pass
		if J.lt(i, (float(v.size()) if v is Array else J.length_(v))):
			J.mcall(f, "appendChild", [J.call_static("document", "createTextNode", [J.mc_slice(v, i)])])
			pass
		J.mcall((t.get("parentNode") if t is Dictionary else J.g(t, "parentNode")), "replaceChild", [f, t])
		pass

static func hCx(id = null):
	return (("town" if J.t(L_GameDread.ordersOn()) else "basics") if (id is String and id == "h-quest") else J.gi(H_CX, id))

static func cxHeads(html = null):
	if (((not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or J.eq((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "codex")) or (not J.eq(J.typeof_(html), "string"))):
		return html
		pass
	var _f1 = func(all = null, open = null, id = null, inner = null, close = null):
		var k = hCx(id)
		var _f2 = func(c = null):
			return J.eq((c[0] if c is Array and c.size() > 0 else J.gi(c, 0.0)), k)
		if (not (k is Array or k is Dictionary or (k and k == k)) or not J.mc_some(CODEX, _f2)):
			return all
			pass
		var q = (("<button class=\"cx-ln\" data-a=\"cxgo\" data-k=\"" + J.s(k)) + "\" title=\"Read about this in the Codex\" aria-label=\"Read about this in the Codex\">?</button>")
		var i = J.mc_search(inner, _RE4)
		return J.add(J.add(open, (J.add(inner, q) if J.lt(i, 0.0) else J.add(J.add(J.mc_slice(inner, 0.0, i), q), J.mc_slice(inner, i)))), close)
	return J.mc_replace(html, J.re("(<h2 class=\"win-h\" id=\"(h-[a-z]+)\">)([\\s\\S]*?)(<\\/h2>)", "g"), _f1)

static func codexHTML():
	var _f1 = func(c = null):
		return J.eq((c[0] if c is Array and c.size() > 0 else J.gi(c, 0.0)), (L_UiIcons.ui.get("cx") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "cx")))
	var k = ((L_UiIcons.ui.get("cx") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "cx")) if J.mc_some(CODEX, _f1) else "ask")
	var _f2 = func(c_1 = null):
		return J.eq((c_1[0] if c_1 is Array and c_1.size() > 0 else J.gi(c_1, 0.0)), k)
	var name = J.gi(J.mc_find(CODEX, _f2), 1.0)
	var _f3 = func(c_2 = null):
		return J.gi({"&": "&amp;", "\"": "&quot;", "<": "&lt;", ">": "&gt;"}, c_2)
	var _f4 = func(fresh = null):
		var _f5 = func(c_3 = null):
			return ((((((((("<button class=\"btn small" + (" primary" if J.eq((c_3[0] if c_3 is Array and c_3.size() > 0 else J.gi(c_3, 0.0)), k) else "")) + "\" role=\"tab\" data-a=\"cx\" data-k=\"") + J.s((c_3[0] if c_3 is Array and c_3.size() > 0 else J.gi(c_3, 0.0)))) + "\" aria-selected=\"") + J.s(J.eq((c_3[0] if c_3 is Array and c_3.size() > 0 else J.gi(c_3, 0.0)), k))) + "\">") + J.s((c_3[1] if c_3 is Array and c_3.size() > 1 else J.gi(c_3, 1.0)))) + ("<span class=\"cx-new\" title=\"Changed since you last read it\">new</span>" if J.mc_includes(fresh, (c_3[0] if c_3 is Array and c_3.size() > 0 else J.gi(c_3, 0.0))) else "")) + "</button>")
		return (("<div class=\"chips cx-nav\" role=\"tablist\">" + J.mc_join(J.mc_map(CODEX, _f5), "")) + "</div>")
	return ((((((("<section class=\"win\" aria-labelledby=\"h-cx\"><h2 class=\"win-h\" id=\"h-cx\">Codex &middot; " + J.s(name)) + "</h2>") + "<input id=\"cxq\" class=\"cx-q\" type=\"search\" data-a=\"cxq\" placeholder=\"Search every page (poison, armor, Lifedrain...)\" aria-label=\"Search the Codex\" value=\"") + J.mc_replace(J.s(((L_UiIcons.ui.get("cxq") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "cxq")) if J.t((L_UiIcons.ui.get("cxq") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "cxq"))) else "")), J.re("[&\"<>]", "g"), _f3)) + "\">") + J.s((cxSearchHTML() if J.t(cxQuery()) else (((((J.s(cxAskHTML()) + "<p class=\"group-h\">Every page</p>") if (k is String and k == "ask") else "") + J.s(J.fcall(_f4, [cxFresh(k)]))) + J.s(cxPathStrip(k))) + J.s(("" if (k is String and k == "ask") else codexSection(k))))))) + "</section>")

static func cxBondsHTML():
	var P_ = L_GameFaithStory.bondPairs()
	var _f1 = func(_p0 = null):
		var a = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		var b = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		return cxRow(((J.s(L_GamePhasesTown.cleanText((a.get("nick") if a is Dictionary else J.g(a, "nick")))) + " &amp; ") + J.s(L_GamePhasesTown.cleanText((b.get("nick") if b is Dictionary else J.g(b, "nick"))))), "Bonded")
	return ((J.s(J.add(J.add(cxP((("Two minions that are both standing in your army at the end of " + J.s(L_GameFaithStory.BOND_ROOMS)) + " won rooms become Bonded. Each minion has at most one partner. Rooms only count while both fight in the army: the Reserve, the gate and a raid pause the count, and a new partner starts from nothing.")), cxP((("A bonded minion hits " + J.s(L_UiArmy.bondPct(L_GameFaithStory.BOND_ATK))) + " harder for as long as the bond holds. Releasing either one, or fusing one into another minion, breaks the bond."))), cxP((((("When one partner is lost for good, the other takes it hard. If it was in your army in that same fight, it is Vengeful: " + J.s(L_UiArmy.bondPct(L_GameFaithStory.BOND_VENGE))) + " more attack until dawn. If it was anywhere else (in the Reserve, waiting, or the loss came on a raid), it is Grieving: ") + J.s(L_UiArmy.bondPct(L_GameFaithStory.BOND_GRIEF))) + " less attack for a day. Either way it is free to bond again. The Memorial remembers who the fallen was bonded to.")))) + "<p class=\"group-h\">Your bonds</p>") + J.s((cxList(J.mc_map(P_, _f1)) if J.t((float(P_.size()) if P_ is Array else J.length_(P_))) else cxP("None yet."))))

static func cxChainsHTML():
	var _f1 = func(id = null):
		var c = L_GameFaithStory.chainSt(id)
		return ("Not begun" if not (c is Array or c is Dictionary or (c and c == c)) else ("Ended" if J.eq((c.get("s") if c is Dictionary else J.g(c, "s")), "end") else "Waiting"))
	var st = _f1
	var _f2 = func(id_1 = null):
		return cxRow(J.g(J.gi(L_GameGateRules.EVENTS, id_1), "name"), J.g(J.gi(L_GameGateRules.EVENTS, id_1), "text"), J.fcall(st, [id_1]))
	return J.add(J.add(cxP((("Some meetings between rooms are remembered. What you choose is written in the Ledger, and " + J.s(L_GameFaithStory.CHAIN_DAYS)) + " or more days later the chain comes back to you in a gate event, once, and ends there. Walking past a first meeting starts nothing; it may come again. A later meeting you walk past waits for another day.")), cxP("What comes back depends on what you chose. The Ledger does not say more.")), cxList(J.mc_map(L_GameFaithStory.CHAIN_IDS, _f2)))

static func gardenCxHTML():
	return (((("<p class=\"group-h\">The grave garden</p>" + J.s(cxP((((((((("The Embalmery keeps a garden of 2 plots at level 1 and one more each level. Plant a kept body and raise it later in town: 1-2 days as it was (+" + J.s((L_GameGarden.GARDEN_CH[0] if L_GameGarden.GARDEN_CH is Array and L_GameGarden.GARDEN_CH.size() > 0 else J.gi(L_GameGarden.GARDEN_CH, 0.0)))) + "% to raise), 3-4 days a level a day past the second (+") + J.s((L_GameGarden.GARDEN_CH[1] if L_GameGarden.GARDEN_CH is Array and L_GameGarden.GARDEN_CH.size() > 1 else J.gi(L_GameGarden.GARDEN_CH, 1.0)))) + "%), 5-7 days a stage higher and two levels (+") + J.s((L_GameGarden.GARDEN_CH[2] if L_GameGarden.GARDEN_CH is Array and L_GameGarden.GARDEN_CH.size() > 2 else J.gi(L_GameGarden.GARDEN_CH, 2.0)))) + "%), from day ") + J.s(L_GameGarden.GARDEN_ROT)) + " over-ripe: it rises Rotten, unless Vesh's Ice House keeps it.")))) + J.s(cxList([cxRow("Bone Meal", "A level more.", (J.s(L_GameGarden.GARDEN_MEAL) + " dust")), cxRow("Grave Salt", (("It rots a day later, up to " + J.s(L_GameGarden.GARDEN_SALT_MAX)) + " days."), "a salt"), cxRow("Blood Soil", "It rises Warded.", (J.s(L_GameGarden.GARDEN_BLOOD) + " mender trophies")), cxRow("Moonlit Water", "A stage more.", "a Pale Tide")]))) + "<p class=\"group-h\">Grafting</p>") + J.s(cxP((((("A planted body can be grafted once with " + J.s(L_GameGarden.GRAFT_TRO)) + " trophies of another kind that has a kit: it rises with that kit as an echo at ") + J.s(J.m_round((J.n(L_GameGarden.GRAFT_K) * 100.0)))) + "% strength."))))

static func wxCxHTML():
	var _f1 = func(s = null):
		return cxRow((s.get("name") if s is Dictionary else J.g(s, "name")), (s.get("d") if s is Dictionary else J.g(s, "d")))
	var _f2 = func(k = null):
		var _f3 = func(s_1 = null):
			return J.gi(J.gi(L_GameWx.WX_TABLE, (s_1.get("id") if s_1 is Dictionary else J.g(s_1, "id"))), k)
		var _f4 = func(s_2 = null):
			return (s_2.get("name") if s_2 is Dictionary else J.g(s_2, "name"))
		return cxRow(J.g(J.gi(L_GameWx.WEATHER, k), "name"), J.g(J.gi(L_GameWx.WEATHER, k), "d"), J.mc_join(J.mc_map(J.mc_filter(L_GameWx.SEASONS, _f3), _f4), ", "))
	var _f5 = func(s_3 = null):
		return cxRow(J.g(J.gi(L_GameWx.FESTS, (s_3.get("id") if s_3 is Dictionary else J.g(s_3, "id"))), "name"), J.g(J.gi(L_GameWx.FESTS, (s_3.get("id") if s_3 is Dictionary else J.g(s_3, "id"))), "d"), (s_3.get("name") if s_3 is Dictionary else J.g(s_3, "name")))
	var _f6 = func(k_1 = null):
		var _f7 = func(i = null):
			return J.g(J.gi(L_GameData.DUNGEONS, i), "name")
		return cxRow(J.g(J.gi(L_GameWx.WX_VARS, k_1), "pre"), (("Resists " + J.mc_toLowerCase(J.g(J.gi(L_GameData.DTYPE, J.g(J.gi(L_GameWx.WX_VARS, k_1), "res")), "name"))) + "."), J.mc_join(J.mc_map(J.g(J.gi(L_GameWx.WX_VARS, k_1), "gates"), _f7), ", "))
	return (((((((((((((("<p class=\"group-h\">Seasons</p>" + J.s(cxP(((((("The year has four seasons of " + J.s(L_GameWx.SEASON_LEN)) + " days, starting again after day ") + J.s(L_GameWx.YEAR_LEN)) + ". Today: ") + J.s(L_GameWx.wxLine()))))) + J.s(cxList(J.mc_map(L_GameWx.SEASONS, _f1)))) + "<p class=\"group-h\">Weather</p>") + J.s(cxP("Every day has weather from its season. It shows beside the day count; the Bell Tower or a god shows tomorrow's too. A storm never strikes the killing blow."))) + J.s(cxList(J.mc_map(J.call_static("Object", "keys", [L_GameWx.WEATHER]), _f2)))) + "<p class=\"group-h\">Festivals</p>") + J.s(cxP((("The living keep a festival on day " + J.s(L_GameWx.FEST_DAY)) + " of every season.")))) + J.s(cxList(J.mc_map(L_GameWx.SEASONS, _f5)))) + J.s(L_GameWx.wxSysCxHTML())) + "<p class=\"group-h\">Seasonal foes</p>") + J.s(cxP((("In their season one foe in five in some gates comes as a variant that resists one more type by " + J.s(J.m_round((J.n(L_GameWx.WX_VAR_RES) * 100.0)))) + "%. In the Harvest one gate room in eight may hold a Scarecrow-thing: an elite, tougher, weak to fire.")))) + J.s(cxList(J.mc_map(J.call_static("Object", "keys", [L_GameWx.WX_VARS]), _f6)))) + "<p class=\"group-h\">The gods' seasons</p>") + J.s(cxP((((((("Each god likes a season: deeds count " + J.s(J.m_round(((J.n(L_GameWx.WX_GOD) - 1.0) * 100.0)))) + "% more in it (Ulm's Harvest +") + J.s(J.m_round(((J.n(L_GameWx.WX_ULM) - 1.0) * 100.0)))) + "%). Morrow: the Thaw. The Choir: the High Sun. Ulm: the Harvest. Vesh: the Long Dark. At rank ") + J.s(L_GameWx.WX_CALL_RANK)) + " Vesh can call snow and Morrow clear skies for tomorrow, once a week. Snow freezes the Oil cauldron."))))

static func apprCxHTML():
	var _f1 = func(g = null):
		return (J.s(g) + " gold")
	var _f2 = func(k = null):
		return cxRow(J.g(J.gi(L_GameAppr.APPR_TEMPS, k), "name"), ((J.s(J.g(J.gi(L_GameAppr.APPR_TEMPS, k), "good")) + " ") + J.s(J.g(J.gi(L_GameAppr.APPR_TEMPS, k), "bad"))))
	var _f3 = func(p = null):
		return cxRow(J.g(J.gi(L_GameAppr.APPR_PATH, p), "name"), J.g(J.gi(L_GameAppr.APPR_PATH, p), "d"))
	var _f4 = func(k_1 = null):
		return cxRow((J.s(J.g(J.gi(L_GameAppr.APPR_TEMPS, k_1), "name")) + " heir"), (J.s(J.g(J.gi(L_GameAppr.APPR_HEIR, k_1), "d")) + "."))
	return ((((((((((("<p class=\"group-h\">Apprentices</p>" + J.s(cxP((("The Library takes an apprentice at level 2, a second at level 4 and a third at level 5 once the abbey has fallen (" + J.mc_join(J.mc_map(L_GameAppr.APPR_COST, _f1), ", ")) + "). A new face comes each week. Each has a temperament, a level (they learn from their tasks, up to two levels under you) and loyalty: it rises with success, gifts and the minions you give them, and falls with losses and refusals. At 0 they leave and take their dead with them.")))) + J.s(cxList(J.mc_map(L_GameAppr.APPR_TEMP_IDS, _f2)))) + "<p class=\"group-h\">Tasks</p>") + J.s(cxP("Each dawn every apprentice does the task you set, until you change it. Fights use their dead and themselves against the target, like a raid; a lost fight may cost them minions."))) + J.s(cxList([cxRow("Farm a gate", "Half a raid night's gold, trophies, and sometimes a body: they raise it into their army, or keep it for your Embalmery.", (("a cleared gate " + J.s(L_GameAppr.APPR_GAP)) + "+ levels under you")), cxRow("Study", "Three kills' worth of study on a kind, more from level 10.", "the Library"), cxRow("Tend the garden", "Every planted body grows a day faster.", "the grave garden"), cxRow("Hold the walls", "On a siege night they try to hold the first wave for you.", "sieges"), cxRow("Climb the Tower", (("Gold and Tower trophies " + J.s(L_GameAppr.APPR_CLIMB)) + " floors under your best."), ("floor " + J.s(J.add(L_GameAppr.APPR_CLIMB, 10.0))))]))) + "<p class=\"group-h\">Ordination and the Devoted</p>") + J.s(cxP((((((((((((("At level " + J.s(L_GameAppr.APPR_ORD_LV)) + " and loyalty ") + J.s(L_GameAppr.APPR_ORD_LOY)) + " an apprentice can be ordained on a path for ") + J.s(L_GameAppr.APPR_ORD_G)) + " gold: their tasks pay ") + J.s(J.m_round(((J.n(L_GameAppr.APPR_ORD_PAY) - 1.0) * 100.0)))) + "% more and they take the path's passive at half strength. At loyalty ") + J.s(L_GameAppr.APPR_DEV_AT)) + " they become Devoted, while loyalty stays ") + J.s(L_GameAppr.APPR_DEV_KEEP)) + " or more: once a siege they take the blow that would fell you, and you stand at half your HP.")))) + J.s(cxList(J.mc_map(J.call_static("Object", "keys", [L_GameAppr.APPR_PATH]), _f3)))) + "<p class=\"group-h\">Betrayal and succession</p>") + J.s(cxP((((("An Ambitious apprentice whose loyalty falls under " + J.s(L_GameAppr.APPR_DEFECT_LOY)) + " may go over to the rival while the rival's war runs. They wait in the first room of their gate with two of their dead. After Keep writing, New Game+ can pass the Ledger to an ordained apprentice: the new cycle's hero takes their temperament as a perk and three of their dead as a Reserve, and the old keeper stays on as the Mentor (+") + J.s(L_GameAppr.APPR_MENTOR_XP)) + "% XP).")))) + J.s(cxList(J.mc_map(L_GameAppr.APPR_TEMP_IDS, _f4))))

static func linesCxHTML():
	var _f1 = func(k = null):
		return J.gt(L_GameLines.lineN(k), 0.0)
	var _f2 = func(a = null, b = null):
		return (J.n(L_GameLines.lineN(b)) - J.n(L_GameLines.lineN(a)))
	var own = J.mc_sort(J.mc_filter(J.call_static("Object", "keys", [((L_GameData.S.get("lines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lines")) if J.t((L_GameData.S.get("lines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lines"))) else {})]), _f1), _f2)
	var _f3 = func(n = null):
		return (((J.s(n) + ": +") + J.s(J.m_round((J.n(J.gi(L_GameLines.LINE_K, n)) * 100.0)))) + "%")
	var _f4 = func(k_1 = null):
		var _f5 = func(x = null):
			return ((J.s((x.get("n") if x is Dictionary else J.g(x, "n"))) + (((" (" + J.s(J.g(J.gi(L_GameSkillsMarket.TRAITS, (x.get("t") if x is Dictionary else J.g(x, "t"))), "name"))) + ")") if (J.t((x.get("t") if x is Dictionary else J.g(x, "t"))) and J.t(J.gi(L_GameSkillsMarket.TRAITS, (x.get("t") if x is Dictionary else J.g(x, "t"))))) else "")) + (", retired" if J.t((x.get("dbl") if x is Dictionary else J.g(x, "dbl"))) else ""))
		return cxRow(k_1, J.mc_join(J.mc_map(L_GameLines.lineOf(k_1), _f5), ", "), ((J.s(L_GameLines.lineN(k_1)) + "/") + J.s(L_GameLines.LINE_CAP)))
	return (((("<p class=\"group-h\">Bloodlines</p>" + J.s(cxP((((((((((((("An Elder or older minion that falls adds an ancestor to its kind's line (at most " + J.s(L_GameLines.LINE_CAP)) + "). A minion of that kind raised later inherits from the line as it stands: ") + J.mc_join(J.mc_map([1.0, 2.0, 3.0, 5.0, 8.0], _f3), ", ")) + " to every stat; from 2 ancestors a ") + J.s(J.m_round((J.n((L_GameLines.LINE_TR[2] if L_GameLines.LINE_TR is Array and L_GameLines.LINE_TR.size() > 2 else J.gi(L_GameLines.LINE_TR, 2.0))) * 100.0)))) + "% chance (") + J.s(J.m_round((J.n((L_GameLines.LINE_TR[3] if L_GameLines.LINE_TR is Array and L_GameLines.LINE_TR.size() > 3 else J.gi(L_GameLines.LINE_TR, 3.0))) * 100.0)))) + "% from 3, sure from 5) to rise with an ancestor's trait instead of a random one; from ") + J.s(L_GameLines.LINE_LV_AT)) + " a level higher; at ") + J.s(L_GameLines.LINE_MARK_AT)) + " its Elder mark comes from an ancestor without a choice.")))) + "<p class=\"group-h\">Retirement</p>") + J.s(cxP("At the Charnel Yard an Elder or older minion can be retired: it leaves for good, goes to the Memorial with a headstone at no cost, and counts twice in its line."))) + J.s((cxList(J.mc_map(own, _f4)) if J.t((float(own.size()) if own is Array else J.length_(own))) else "")))

static func consCxHTML():
	var _f1 = func(k = null):
		return cxRow(J.gi(L_GameWorkshop.CONS_SLOT_NAME, k), L_GameWorkshop.evoRule(k), J.mc_trim(J.gi(L_GameSkillsMarket.STAGES, J.gi(L_GameWorkshop.CONS_EVO, k))))
	return (((((("<p class=\"group-h\">Constructs</p>" + J.s(cxP((((((((((((((("The Bone Workshop (Crypt level 2) sews a construct from four slots. The frame gives its role and HP, and its gate sets the tier. The arms give its attack (a striker's arms strike with its gate's damage). The head gives its kind's kit as a full echo and a trait for its role: a vanguard's Stalwart, a striker's Vicious, a mender's Warded, a reaper's Wrathful, a hexer's Hexing. The core is a spare boss heart (+" + J.s(L_GamePhasesTown.b100(L_GameWorkshop.CONS_HEART))) + "% HP and attack, +") + J.s(L_GamePhasesTown.b100(L_GameWorkshop.CONS_HEART_SB))) + "% from a secret master), a Soul core (") + J.s(L_GameWorkshop.CONS_SOUL_DUST)) + " bone dust: a Soul once a room when it kills) or a Rift core (") + J.s(L_GameWorkshop.CONS_SHARD)) + " shards: +") + J.s(L_GamePhasesTown.b100(L_GameWorkshop.CONS_SHARD_K))) + "% attack, +") + J.s(L_GamePhasesTown.b100(L_GameWorkshop.CONS_SHARD_RIFT))) + "% in the Rift). Parts below the frame's gate cost ") + J.s(L_GamePhasesTown.b100(L_GameWorkshop.CONS_LOW))) + "% a step.")))) + J.s((cxP((("The Workshop also opens once your crypt has held " + J.s(L_GameData.PACE_WS_HELD)) + " raids, and your first construct's parts take half the trophies.")) if (L_GameData.PACE_ON is Array or L_GameData.PACE_ON is Dictionary or (L_GameData.PACE_ON and L_GameData.PACE_ON == L_GameData.PACE_ON)) else ""))) + J.s(cxP((((((((((((("Parts are sewn from " + J.s(L_GameWorkshop.CONS_TROPHIES)) + " trophies of one kind, or cut from a body kept in the Embalmery. Building costs ") + J.s(L_GameWorkshop.CONS_GOLD)) + " gold and ") + J.s(L_GameWorkshop.CONS_DUST)) + " bone dust a tier, and a watch. A construct levels and evolves like any minion but can never be fused. It never shatters: it breaks, and after a day the Workshop repairs it for ") + J.s(L_GameWorkshop.CONS_REPAIR_G)) + " gold and ") + J.s(L_GameWorkshop.CONS_REPAIR_D)) + " dust a tier. A part can be replaced in town for ") + J.s(L_GameWorkshop.CONS_REPLACE)) + " gold a tier; the old part is lost.")))) + J.s(cxP("Each stage of evolution opens a fifth slot, filled in town like a replaced part:"))) + J.s(cxList(J.mc_map(L_GameWorkshop.CONS_EVO_IDS, _f1)))) + J.s((cxP((((("You keep " + J.s(L_GameWorkshop.consN())) + " of ") + J.s(L_GameWorkshop.consCap())) + " constructs.")) if J.t(L_GameWorkshop.consOpen()) else "")))

static func siegeTiersCx():
	var _f1 = func(p = null, i = null):
		return ((("tier " + J.s(J.add(i, 1.0))) + " x") + J.s(p))
	var _f2 = func(t = null, i_1 = null):
		return cxRow((t.get("name") if t is Dictionary else J.g(t, "name")), (t.get("rule") if t is Dictionary else J.g(t, "rule")), ("Tier " + J.s(J.add(i_1, 1.0))))
	var _f3 = func(k = null):
		return cxRow(J.g(J.gi(L_GameSiege2.ROADS, k), "name"), J.g(J.gi(L_GameSiege2.ROADS, k), "desc"))
	var _f4 = func(k_1 = null):
		var F = J.gi(L_GameSiege2.SIEGE2_FOES, k_1)
		var kt = J.gi(L_GameKits.KIT_OF, (F[0] if F is Array and F.size() > 0 else J.gi(F, 0.0)))
		var _f5 = func(W = null):
			var _f6 = func(w = null):
				var _f7 = func(x = null):
					return J.eq(J.mc_replace(x, "*", ""), k_1)
				return J.mc_some(w, _f7)
			return (J.mc_some(W, _f6) if (W is Array or W is Dictionary or (W and W == W)) else W)
		return cxRow((F[0] if F is Array and F.size() > 0 else J.gi(F, 0.0)), (J.s(J.g(J.gi(L_GameData.ROLES, (F[1] if F is Array and F.size() > 1 else J.gi(F, 1.0))), "label")) + ((((". " + J.s(J.g(J.gi(L_GameKits.KITS, kt), "name"))) + ": ") + J.s(J.g(J.gi(L_GameKits.KITS, kt), "rule"))) if (kt is Array or kt is Dictionary or (kt and kt == kt)) else "")), ("Tier " + J.s((J.mc_findIndex(L_GameSiege2.STIER_WAVES, _f5) + 1.0))))
	var _f8 = func(k_2 = null):
		return cxRow((J.s(J.g(J.gi(L_GameSiege2.WORKS, k_2), "name")) + (" (built)" if J.t(L_GameSiege2.worksOwn(k_2)) else "")), J.g(J.gi(L_GameSiege2.WORKS, k_2), "desc"), ((J.s(J.g(J.gi(L_GameSiege2.WORKS, k_2), "g")) + " gold") + (((", " + J.s(J.g(J.gi(L_GameSiege2.WORKS, k_2), "d"))) + " dust") if J.t(J.g(J.gi(L_GameSiege2.WORKS, k_2), "d")) else "")))
	var _f9 = func(a = null):
		return (J.bor(J.g(L_GamePhasesTown.sg(), "arc"), 0.0) >= (J.n((a.get("t") if a is Dictionary else J.g(a, "t"))) - 1.0))
	var _f10 = func(a_1 = null):
		return cxRow((a_1.get("name") if a_1 is Dictionary else J.g(a_1, "name")), (a_1.get("m") if a_1 is Dictionary else J.g(a_1, "m")), ("Tier " + J.s((a_1.get("t") if a_1 is Dictionary else J.g(a_1, "t")))))
	return ((((((((((((((("<p class=\"group-h\">Siege tiers</p>" + J.s(cxP((((("Sieges climb through " + J.s(L_GameSiege2.STIER_MAX)) + " tiers. Two sieges held in a row raise the tier by one; a lost siege lowers it by one. The town's dread moves the tier a siege is fought at: Calm one lower, Terror one higher. Each tier pays more: ") + J.mc_join(J.mc_map(L_GameSiege2.STIER_PAY, _f1), ", ")) + ".")))) + J.s(cxList(J.mc_map(L_GameSiege2.STIERS, _f2)))) + "<p class=\"group-h\">Walls</p>") + J.s(cxP("On the night of a siege, before the first wave, choose the wall you hold. The Graveyard is the usual fight."))) + J.s(cxList(J.mc_map(L_GameSiege2.ROAD_IDS, _f3)))) + "<p class=\"group-h\">The living by tier</p>") + J.s(cxList(J.mc_map(J.call_static("Object", "keys", [L_GameSiege2.SIEGE2_FOES]), _f4)))) + "<p class=\"group-h\">Siege works</p>") + J.s(cxP("Built once on the Necropolis with gold and bone dust; each serves every siege after."))) + J.s(cxList(J.mc_map(L_GameSiege2.WORK_IDS, _f8)))) + "<p class=\"group-h\">The Inquisition</p>") + J.s(cxP((((((((((("Reaching tier " + J.s(L_GameSiege2.STIER_MAX)) + " makes the next siege the Purge: the Grand Inquisitor, five waves, every wall at once, whatever the dread. Break it and the Inquisition sues for peace: no siege for ") + J.s(L_GameSiege2.PEACE_DAYS)) + " days, the town falls Calm, and the Grand Inquisitor's heart goes to the Forge; the sieges restart at tier ") + J.s(L_GameSiege2.PURGE_RESET)) + ". Lose it and the tier falls to ") + J.s(L_GameSiege2.PURGE_RESET)) + "; the Purge comes again at tier ") + J.s(L_GameSiege2.STIER_MAX)) + ".")))) + J.s(cxList(J.mc_map(J.mc_filter(L_GameSiege2.SIEGE_ARC, _f9), _f10)))) + J.s((cxP((("Purges broken: " + J.s(J.g(J.g(L_GamePhasesTown.sg(), "purge"), "won"))) + ".")) if J.t(J.g(L_GamePhasesTown.sg(), "purge")) else ""))) + J.s((cxP(((("Your sieges stand at tier " + J.s(L_GameSiege2.stierRaw())) + (((" (tier " + J.s(L_GameSiege2.siegeTier())) + " with the town's dread)") if (not J.eq(L_GameSiege2.siegeTier(), L_GameSiege2.stierRaw())) else "")) + ".")) if ((L_GameSiege2.STIERS_ON is Array or L_GameSiege2.STIERS_ON is Dictionary or (L_GameSiege2.STIERS_ON and L_GameSiege2.STIERS_ON == L_GameSiege2.STIERS_ON)) and J.t(L_GamePlayer.T_("sieges"))) else "")))

static func spiritCxHTML():
	if not (L_GameSpirit.SPIRIT_ON is Array or L_GameSpirit.SPIRIT_ON is Dictionary or (L_GameSpirit.SPIRIT_ON and L_GameSpirit.SPIRIT_ON == L_GameSpirit.SPIRIT_ON)):
		return ""
		pass
	var _f1 = func(K = null):
		var _f2 = func(sl = null):
			var P_ = J.gi(J.gi(L_GameSpirit.SOCK, K), J.gi(L_GameSpirit.SO_SL, sl))
			return ((J.s(J.gi(L_GameData.SLOTS, sl)) + ": ") + J.s(("none" if not (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)) else ((J.s(J.gi(J.gi(L_GameData.STATL, (P_.get("st") if P_ is Dictionary else J.g(P_, "st"))), 0.0)) + " line") if J.t((P_.get("st") if P_ is Dictionary else J.g(P_, "st"))) else J.mcall(P_, "d", [(P_.get("v") if P_ is Dictionary else J.g(P_, "v"))])))))
		return cxRow(J.g(J.gi(L_GameKits.KITS, K), "name"), J.mc_join(J.mc_map(L_GameData.GEAR_SLOTS, _f2), " · "))
	var _f3 = func(sl_1 = null):
		var P__1 = J.gi(L_GameSpirit.SOCK_BOSS, J.gi(L_GameSpirit.SO_SL, sl_1))
		return ((J.s(J.gi(L_GameData.SLOTS, sl_1)) + ": ") + J.s(((J.s(J.gi(J.gi(L_GameData.STATL, (P__1.get("st") if P__1 is Dictionary else J.g(P__1, "st"))), 0.0)) + " line") if J.t((P__1.get("st") if P__1 is Dictionary else J.g(P__1, "st"))) else J.mcall(P__1, "d", [(P__1.get("v") if P__1 is Dictionary else J.g(P__1, "v"))]))))
	var _f4 = func(K_1 = null):
		return cxRow(J.g(J.gi(L_GameKits.KITS, K_1), "name"), J.g(J.gi(L_GameSpirit.SPELL, K_1), "d"))
	return ((((((((((("<p class=\"group-h\">Spirits</p>" + J.s(cxP((((((((((("A body that fails its raise leaves a spirit of its kind " + J.s(J.m_round((J.n(L_GameSpirit.SPIRIT_CH) * 100.0)))) + "% of the time, ") + J.s(J.m_round((J.n(L_GameSpirit.SPIRIT_CH_ELITE) * 100.0)))) + "% for an elite and always for a boss (kinds with a kit, and bosses). They ride in the Spirit Lantern (") + J.s(L_GameSpirit.LANTERN)) + " places, ") + J.s(J.add(L_GameSpirit.LANTERN, L_GameSpirit.LANTERN_ALT))) + " with the Altar at level ") + J.s(L_GameSpirit.LANTERN_ALT_LV)) + ") and bank in the Spirit Ledger (Bone Market, Spirit Ledger) when you come home. A run that falls loses its lantern, unless you follow Vesh.")))) + "<p class=\"group-h\">Soulbinding</p>") + J.s(cxP("At the Altar a spirit binds into a weapon, armor or relic as its soul socket, one each; rebinding destroys the old spirit. Strength: 60% from gate E up to full from gate S, times the kind's mastery (Known x1.1, Mastered x1.25, Ledgered x1.5), times its empowering. A boss's spirit binds its echo."))) + J.s(cxList(J.mc_concat(J.mc_map(L_GameKits.KIT_IDS, _f1), [cxRow("A boss", J.mc_join(J.mc_map(L_GameData.GEAR_SLOTS, _f3), " · "))])))) + "<p class=\"group-h\">Spirit spells</p>") + J.s(cxP((("In town up to " + J.s(L_GameSpirit.SPELL_MAX)) + " spirits from the Ledger can be slotted as spells. In battle one spell a room is cast for free (no mana, no turn) and the spirit is spent.")))) + J.s(cxList(J.mc_concat(J.mc_map(L_GameKits.KIT_IDS, _f4), [cxRow("A boss", J.g((L_GameSpirit.SPELL.get("B") if L_GameSpirit.SPELL is Dictionary else J.g(L_GameSpirit.SPELL, "B")), "d"))])))) + "<p class=\"group-h\">Wisps</p>") + J.s(cxP((((((("A spirit and " + J.s(L_GameSpirit.WISP_ESS)) + " Soul Essence free it as a wisp: a lasting buff by its kit, ") + J.s(L_GameSpirit.WISP_MAX)) + " wisps in all. Attacking kits give +1% minion power each; guarding kits (shield-bearer, bulwark, thorned, purifier, hexer) 1% less damage taken; the mana thief +1% max mana; the gravecaller +1% raise chance. A Ledgered boss's spirit can be called back from the bestiary for ") + J.s(L_GameSpirit.BOSS_CALL)) + " essence.")))) + "<p class=\"group-h\">Soul Essence</p>") + J.s(cxP((((("Souls left unspent when a run ends (not one that falls) bank toward Soul Essence: three Souls make one, and the Choir counts each Soul twice. Essence empowers a socket: " + J.s(L_GameSpirit.SO_EMP_MAX)) + " steps of +") + J.s(J.m_round((J.n(L_GameSpirit.SO_EMP) * 100.0)))) + "%, costing 3, 5, 7, 9 and 11."))))

static func pitCxHTML():
	var _f1 = func(k = null):
		return cxRow(J.g(J.gi(L_GamePit.PIT_TAC, k), "name"), J.g(J.gi(L_GamePit.PIT_TAC, k), "d"))
	var _f2 = func(k_1 = null):
		return cxRow(J.gi(L_GamePit.PIT_TR, k_1), J.gi({"stalwart": "20% less damage taken", "venom": "10% more damage", "thick": "25% more HP", "berserk": "25% more damage below half HP", "mending": "heals itself 5% a turn"}, k_1))
	var _f3 = func(R = null, r = null):
		var _f4 = func(c = null):
			return (c[0] if c is Array and c.size() > 0 else J.gi(c, 0.0))
		return cxRow(R, (((((J.mc_join(J.mc_map(J.mc_slice(L_GamePit.PIT_CHAMPS, (J.n(r) * 6.0), ((J.n(r) * 6.0) + 6.0)), _f4), ", ") + ". A win pays ") + J.s(J.gi(L_GamePit.PIT_GOLD, r))) + " gold and more, and ") + J.s(J.gi(L_GamePit.PIT_TOK, r))) + " tokens."))
	return (((((((((((((((J.s(cxP((("The Bone Pit opens with the Charnel Yard at level " + J.s(L_GamePit.PIT_YARD)) + " or your first win over the rival, on the Army page. Once a day, without a watch, your dead fight the next of thirty champions: 1v1 at first, up to 3v3. Your fighters come from the army or the Reserve at their real stats; the hero gives one order before the bout and does not fight. The bout plays out on its own. Nothing shatters in the Pit."))) + "<p class=\"group-h\">Orders</p>") + J.s(cxList(J.mc_map(J.call_static("Object", "keys", [L_GamePit.PIT_TAC]), _f1)))) + "<p class=\"group-h\">The bout</p>") + J.s(cxP((("Vanguards draw blows; strikers and reapers go for the weakest (strikers crit one time in four for 80% more, reapers deal double below 30% HP); menders heal the most hurt; hexers hit for 60% and weaken their target by 20% for two turns. After " + J.s(L_GamePit.PIT_TURNS)) + " turns the champion keeps the pit.")))) + J.s(cxList(J.mc_map(J.call_static("Object", "keys", [L_GamePit.PIT_TR]), _f2)))) + "<p class=\"group-h\">The ladder</p>") + J.s(cxList(J.mc_map(L_GamePit.PIT_RANKS, _f3)))) + "<p class=\"group-h\">Betting</p>") + J.s(cxP((((((("Before your bout, or on the day's exhibition between two champions, you can bet up to " + J.s(J.m_round((J.n(L_GamePit.PIT_BET_CAP) * 100.0)))) + "% of your gold. The odds are honest (the same bout fought ") + J.s(L_GamePit.PIT_ODDS_N)) + " other ways) and the house keeps ") + J.s(J.m_round((J.n(L_GamePit.PIT_HOUSE) * 100.0)))) + "%.")))) + "<p class=\"group-h\">Rematches</p>") + J.s(cxP("Every seventh day the champion you beat last calls you back. Win and they pay again; lose, decline or let the week pass and you drop a step."))) + "<p class=\"group-h\">Tournament</p>") + J.s(cxP((((((("On day " + J.s(L_GamePit.PIT_TOUR_DAY)) + " of every 25, once you stand on the ladder's fourth step or higher, an eight-team bracket: you and seven champions near your step, one 3v3 round a day for three days. The winner takes ") + J.s(L_GamePit.PIT_TOUR_TOK)) + " tokens and gold. Beating the Bone King gives the Crown of the Pit: your fighters are ") + J.s(J.m_round((J.n(L_GamePit.PIT_CROWN) * 100.0)))) + "% stronger here.")))) + "<p class=\"group-h\">Rewards</p>") + J.s(cxP((((((((("Every fighter gains Pit XP: " + J.s(J.m_round((J.n(L_GamePit.PIT_XP_WIN) * 100.0)))) + "% of a level for a win, ") + J.s(J.m_round((J.n(L_GamePit.PIT_XP_LOSS) * 100.0)))) + "% for a loss (a Reserve minion never past your army's highest level). Tokens buy a trait reroll (") + J.s(L_GamePit.PIT_REROLL)) + ") or the body of a champion you have beaten (") + J.s(L_GamePit.PIT_BODY)) + "), which joins you as an elite at the champion's level."))))

static func scarsCxHTML():
	var _f1 = func(k = null):
		return cxRow(J.g(J.gi(L_GameScars.SCARS, k), "name"), (((((("From " + J.s(J.g(J.gi(L_GameScars.SCARS, k), "from"))) + ". Bane: ") + J.s(L_GameScars.scarLine({"k": k}, "bane"))) + ". Boon: ") + J.s(L_GameScars.scarLine({"k": k}, "boon"))) + "."))
	return ((((((J.s(cxP((((("When you fall, the killing blow may leave a scar (" + J.s(J.m_round((J.n(L_GameScars.SCAR_CH) * 100.0)))) + "%; always the first time a boss of that kind kills you). A scar is named after what caused it and has a bane and a boon, both shown on your Status card. You carry at most ") + J.s(L_GameScars.SCAR_MAX)) + ": a sixth waits until you replace one or let it fade. The same scar never opens twice."))) + "<p class=\"group-h\">The scars</p>") + J.s(cxList(J.mc_map(L_GameScars.SCAR_IDS, _f1)))) + "<p class=\"group-h\">Deepening and rituals</p>") + J.s(cxP((((((((("The Temple heals a scar for " + J.s(L_GameScars.SCAR_HEAL_G)) + " gold per level (Morrow at rank 3 heals anywhere in town, for half). From ") + J.s(L_GameScars.SCAR_M_DEEP)) + " deaths the Apothecary deepens a scar with ") + J.s(L_GameScars.SCAR_TRO)) + " trophies from its source: bane and boon both +50% (free for the Choir). From ") + J.s(L_GameScars.SCAR_M_RIT)) + " deaths a deepened boss scar can be ritualized with that boss's heart: the bane is gone and the boon stays, a Mark of Survival. The Bone Colossus turns armor banes into boons.")))) + "<p class=\"group-h\">The death ledger</p>") + J.s(cxP((((((("The Records page keeps every fall: the day, the place, the killer, the blow and the scar it left (the last " + J.s(L_GameScars.DEATH_N)) + "; older ones are counted). At ") + J.s(L_GameScars.SCAR_M_NAME)) + " deaths, Death Knows Your Name: +") + J.s(L_GameScars.SCAR_NAME_HP)) + "% max HP for good."))))

static func cryptCxHTML():
	var _f1 = func(k = null):
		return cxRow(J.g(J.gi(L_GameCrypt.CR_ROOM, k), "name"), J.g(J.gi(L_GameCrypt.CR_ROOM, k), "d"))
	var _f2 = func(k_1 = null):
		return cxRow(J.g(J.gi(L_GameCrypt.CR_TRAP, k_1), "name"), ((((J.s(J.g(J.gi(L_GameCrypt.CR_TRAP, k_1), "g")) + " gold") + (((" and " + J.s(J.g(J.gi(L_GameCrypt.CR_TRAP, k_1), "d"))) + " dust") if J.t(J.g(J.gi(L_GameCrypt.CR_TRAP, k_1), "d")) else "")) + ". ") + J.s(J.g(J.gi(L_GameCrypt.CR_TRAP, k_1), "desc"))))
	return (((((((((J.s(cxP((((((((("The Crypt building's deeper levels open at Crypt level 1 on the Army page: a chain of rooms you dig (the second costs " + J.s(L_GameCrypt.CR_ROOM_G)) + " gold, each next one ") + J.s(L_GameCrypt.CR_ROOM_G)) + " more), up to three plus the Crypt's level (eight at level 5). The last room is always the treasure room. Each room takes up to ") + J.s(L_GameCrypt.CR_POST)) + " minions from the Reserve and ") + J.s(L_GameCrypt.CR_TRAPS)) + " traps."))) + "<p class=\"group-h\">Rooms</p>") + J.s(cxList(J.mc_map(J.call_static("Object", "keys", [L_GameCrypt.CR_ROOM]), _f1)))) + "<p class=\"group-h\">Traps</p>") + J.s(cxList(J.mc_map(J.call_static("Object", "keys", [L_GameCrypt.CR_TRAP]), _f2)))) + "<p class=\"group-h\">Intruders</p>") + J.s(cxP((((("Every " + J.s((L_GameCrypt.CR_GAP[0] if L_GameCrypt.CR_GAP is Array and L_GameCrypt.CR_GAP.size() > 0 else J.gi(L_GameCrypt.CR_GAP, 0.0)))) + " to ") + J.s((L_GameCrypt.CR_GAP[1] if L_GameCrypt.CR_GAP is Array and L_GameCrypt.CR_GAP.size() > 1 else J.gi(L_GameCrypt.CR_GAP, 1.0)))) + " days (every 4 to 6 when the town is Afraid or in Terror) a band comes at night for the treasure room, never on a siege night. They fight room by room; their wounds carry on. A lockbreaker disarms the first trap of each room.")))) + J.s(cxList([cxRow(J.g((L_GameCrypt.CR_BAND.get("robbers") if L_GameCrypt.CR_BAND is Dictionary else J.g(L_GameCrypt.CR_BAND, "robbers")), "name"), "From the first room: thieves and a digger."), cxRow(J.g((L_GameCrypt.CR_BAND.get("hunters") if L_GameCrypt.CR_BAND is Dictionary else J.g(L_GameCrypt.CR_BAND, "hunters")), "name"), "From three rooms: a scholar, sellswords and a lockbreaker."), cxRow(J.g((L_GameCrypt.CR_BAND.get("templars") if L_GameCrypt.CR_BAND is Dictionary else J.g(L_GameCrypt.CR_BAND, "templars")), "name"), "From siege tier 2: templars, a crusader and an exorcist who silences the spirit shrine."), cxRow(J.g((L_GameCrypt.CR_BAND.get("thieves") if L_GameCrypt.CR_BAND is Dictionary else J.g(L_GameCrypt.CR_BAND, "thieves")), "name"), "From the rival's second chapter: they steal a body from the Reserve, not gold."), cxRow(J.g((L_GameCrypt.CR_BAND.get("delvers") if L_GameCrypt.CR_BAND is Dictionary else J.g(L_GameCrypt.CR_BAND, "delvers")), "name"), (("When you hold " + J.s(L_GameCrypt.CR_DELVER_G)) + " gold or more (never in Terror): a named party of four. Their seals sell well and brew as parts, and they carry fine gear."))]))) + "<p class=\"group-h\">Outcomes</p>") + J.s(cxP((("Repelled: the gold they carried (more for a bigger share), their trophies, a piece of gear, and one body may rise in your Reserve (" + J.s(J.m_round((J.n(L_GameCrypt.CR_RISE) * 100.0)))) + "%). Robbed: the treasure room's share of your gold (half to all of it) and a trap broken. Posted minions learn from every raid and never shatter; one that falls is out for a day. Stand watch (a watch, on the night they come) and you fight in the treasure room yourself."))))

static func researchCxHTML():
	var _f1 = func(br = null):
		var _f2 = func(id = null):
			return J.eq(J.g(J.gi(L_GameResearch.RS_NODE, id), "br"), br)
		var _f3 = func(id_1 = null):
			return cxRow(J.g(J.gi(L_GameResearch.RS_NODE, id_1), "name"), (((((((((("Tier " + J.s(J.g(J.gi(L_GameResearch.RS_NODE, id_1), "t"))) + ", ") + J.s(J.g(J.gi(L_GameResearch.RS_NODE, id_1), "rp"))) + " points. ") + J.s(J.g(J.gi(L_GameResearch.RS_NODE, id_1), "d"))) + " Ties ") + J.s(J.gi(J.g(J.gi(L_GameResearch.RS_NODE, id_1), "ties"), 0.0))) + " and ") + J.s(J.gi(J.g(J.gi(L_GameResearch.RS_NODE, id_1), "ties"), 1.0))) + "."))
		return ((("<p class=\"group-h\">" + J.s(J.g(J.gi(L_GameResearch.RS_BR, br), "name"))) + "</p>") + J.s(cxList(J.mc_map(J.mc_filter(L_GameResearch.RS_IDS, _f2), _f3))))
	return (J.s(cxP((((((((((((((("Research points: a watch of study at the Library (" + J.s((L_GameResearch.RS_SRC.get("study") if L_GameResearch.RS_SRC is Dictionary else J.g(L_GameResearch.RS_SRC, "study")))) + ", +1 per Library level past ") + J.s(L_GameResearch.RS_LIB_LV)) + "), a bestiary page reaching Ledgered (") + J.s((L_GameResearch.RS_SRC.get("ledger") if L_GameResearch.RS_SRC is Dictionary else J.g(L_GameResearch.RS_SRC, "ledger")))) + "), a torn page found (") + J.s((L_GameResearch.RS_SRC.get("page") if L_GameResearch.RS_SRC is Dictionary else J.g(L_GameResearch.RS_SRC, "page")))) + "), an apprentice's study task (") + J.s((L_GameResearch.RS_SRC.get("appr") if L_GameResearch.RS_SRC is Dictionary else J.g(L_GameResearch.RS_SRC, "appr")))) + "), a boss kind's second phase seen for the first time (") + J.s((L_GameResearch.RS_SRC.get("phase") if L_GameResearch.RS_SRC is Dictionary else J.g(L_GameResearch.RS_SRC, "phase")))) + "), a secret master slain (") + J.s((L_GameResearch.RS_SRC.get("secret") if L_GameResearch.RS_SRC is Dictionary else J.g(L_GameResearch.RS_SRC, "secret")))) + "). Four branches of seven nodes; a node needs two nodes of the tier below in its branch, and each branch ends in a capstone. Research stays through New Game+. The page is on the Skills page."))) + J.mc_join(J.mc_map(J.call_static("Object", "keys", [L_GameResearch.RS_BR]), _f1), ""))

static var _RE0 = J.re("\\.$", "")
static var _RE1 = J.re(", ([^,]*)$", "")
static var _RE2 = J.re("<[^>]+>", "")
static var _RE3 = J.re("[A-Za-z]", "")
static var _RE4 = J.re("<span class=\"fold-sum\"|<button class=\"fold\"", "")

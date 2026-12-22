# Translated from src/game-player.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GamePlayer
extends RefCounted

static var CON_HP = null
static var STR_CRIT = null
static var STR_CRIT_CAP = null
static var STR_PEN = null
static var STR_PEN_CAP = null
static var STR_MINION = null
static var CON_DR = null
static var CON_DR_CAP = null
static var CON_HEAL = null
static var CON_HEAL_CAP = null
static var INT_SKILL = null
static var INT_MINION = null
static var DR_CAP = null
static var CON_MINION = null
static var CMD_STR = null
static var CMD_INT = null
static var CMD_CON = null
static var CMD_TOP = null
static var ARMY_CAP = null
static var RESERVE_BASE = null
static var RESERVE_CRYPT = null
static var MOMENTS = null
static var OPEN_HELP = null
static var TAB = null
static var SAVE_WARN = null
static var BAK_N = null
static var SLOTS_N = null
static var CODE_TAG = null
static var GATE_TITLES = null
static var TW_TITLES = null
static var TITLES = null
static var TITLE_BUFF = null
static var TBUFF_L = null
static var TCOL_STEP = null
static var TCOL_MAX = null
static var TITLE_RARITY = null
static var RARITY_MUL = null
static var HIDDEN_FROM = null
static var TITLE = null
static var save = L_GamePlayer.save__f

static func _top():
	CON_HP = 5.0
	STR_CRIT = 0.5
	STR_CRIT_CAP = 15.0
	STR_PEN = 2.0
	STR_PEN_CAP = 25.0
	STR_MINION = 1.3
	CON_DR = 0.25
	CON_DR_CAP = 8.0
	CON_HEAL = 1.5
	CON_HEAL_CAP = 20.0
	INT_SKILL = 2.0
	INT_MINION = 1.2
	DR_CAP = 75.0
	CON_MINION = 1.0
	CMD_STR = 1.5
	CMD_INT = 0.5
	CMD_CON = 0.04
	CMD_TOP = 3.0
	ARMY_CAP = 10.0
	RESERVE_BASE = 6.0
	RESERVE_CRYPT = 2.0
	MOMENTS = []
	OPEN_HELP = {"on": false}
	TAB = {"blocked": false, "last": null, "out": null, "bakDay": null, "size": 0.0, "full": false}
	SAVE_WARN = 4000000.0
	BAK_N = 3.0
	SLOTS_N = 3.0
	CODE_TAG = "LOTD1:"
	GATE_TITLES = ["Ratcatcher", "Tidekeeper", "Ashwalker", "Choirbreaker", "Orchard Reaper", "Heir of the Ash Throne"]
	TW_TITLES = ["Houndbreaker", "Ember-Quencher", "Heretic Unburnt", "Swarmbane", "Silencer of Hymns", "The Unchained", "Axe-Unbowed", "Archdevil-Slayer", "Halo-Breaker", "King of Hell"]
	TITLES = []
	var _f1 = func(D_ = null, i = null):
		var _f2 = func():
			return (not not J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), i)))
		return J.mc_push(TITLES, {"id": ("g" + J.s(i)), "grp": "Gates", "name": J.gi(GATE_TITLES, i), "req": (((("Clear the " + J.s((D_.get("name") if D_ is Dictionary else J.g(D_, "name")))) + " (") + J.s(J.gi(L_GameData.RANKS, i))) + "-rank gate)."), "ok": _f2})
	J.mc_forEach(J.mc_slice(L_GameData.DUNGEONS, 0.0, L_GameData.GATE_N), _f1)
	var _f3 = func(n = null, i_1 = null):
		var f = (J.n(J.add(i_1, 1.0)) * 10.0)
		var _f4 = func():
			return J.ge(J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best"), f)
		J.mc_push(TITLES, {"id": ("t" + J.s(f)), "grp": "Hell Tower", "name": n, "req": (((("Defeat " + J.s(J.gi(L_GameData.TW_BOSS, i_1))) + " on floor ") + J.s(f)) + "."), "ok": _f4})
	J.mc_forEach(TW_TITLES, _f3)
	var _f5 = func():
		return J.ge(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "raised"), 1.0)
	var _f6 = func():
		return J.ge(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "raised"), 50.0)
	var _f7 = func():
		return J.ge(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "raised"), 200.0)
	var _f8 = func():
		return (J.ge(L_GameSkillsMarket.armyUsed(), slots()) if J.t((J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) > 0.0)) else (J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) > 0.0))
	var _f9 = func():
		return J.ge(totalKills(), 100.0)
	var _f10 = func():
		return J.ge(totalKills(), 1000.0)
	var _f11 = func():
		return J.ge(totalKills(), 5000.0)
	var _f12 = func():
		return J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 10.0)
	var _f13 = func():
		return J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 25.0)
	var _f14 = func():
		return J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 50.0)
	var _f15 = func():
		return J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "hasUq")
	var _f16 = func():
		var _f17 = func(_u = null, i_2 = null):
			return J.gi(J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "got"), ("w" + J.s(J.add(i_2, 1.0))))
		return J.mc_every(L_GameData.TW_UNIQ, _f17)
	var _f18 = func():
		var _f19 = func(k = null):
			return J.ge(J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), k), L_GameData.KNOW_AT)
		return J.mc_some(J.call_static("Object", "keys", [(L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills"))]), _f19)
	var _f20 = func():
		var _f21 = func(n_1 = null):
			return (not J.mc_includes(L_GameData.TW_BOSS, n_1))
		var _f22 = func(n_2 = null):
			return J.ge((J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), n_2) if J.t(J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), n_2)) else 0.0), L_GameData.KNOW_AT)
		return J.mc_every(J.mc_filter(allNames(), _f21), _f22)
	var _f23 = func():
		return J.ge(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "deaths"), 1.0)
	var _f24 = func():
		return J.ge(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "deaths"), 10.0)
	var _f25 = func():
		return J.ge(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "claims"), 7.0)
	var _f26 = func():
		return J.ge(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "armed"), 1.0)
	var _f27 = func():
		return J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "fullGear")
	var _f28 = func():
		return J.ge(J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best"), 1.0)
	var _f29 = func():
		return J.ge(J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best"), 50.0)
	var _f30 = func():
		return J.ge(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "cancels"), 1.0)
	var _f31 = func():
		return J.ge(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "cancels"), 10.0)
	var _f32 = func():
		return J.ge(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "master"), 1.0)
	var _f33 = func():
		return J.ge(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "soldTro"), 500.0)
	var _f34 = func():
		return J.ge(J.g(L_GameData.S, "gold"), 5000.0)
	var _f35 = func():
		return J.ge(((L_GameData.S.get("bagLv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bagLv")) if J.t((L_GameData.S.get("bagLv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bagLv"))) else 0.0), (float(L_GameData.BAG_COST.size()) if L_GameData.BAG_COST is Array else J.length_(L_GameData.BAG_COST)))
	var _f36 = func():
		return J.ge(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "emp"), 25.0)
	var _f37 = func():
		return J.ge(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "evolved"), 1.0)
	var _f38 = func():
		return J.ge(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "elder"), 1.0)
	var _f39 = func():
		return J.ge(J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best"), 110.0)
	var _f40 = func():
		return J.ge(J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best"), 150.0)
	var _f41 = func():
		return J.ge(((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")) if J.t((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))) else 0.0), 1.0)
	var _f42 = func():
		return J.ge(((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")) if J.t((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))) else 0.0), 3.0)
	var _f43 = func(a = null):
		return J.mc_push(TITLES, {"id": (a[0] if a is Array and a.size() > 0 else J.gi(a, 0.0)), "grp": "Deeds", "name": (a[1] if a is Array and a.size() > 1 else J.gi(a, 1.0)), "req": (a[2] if a is Array and a.size() > 2 else J.gi(a, 2.0)), "ok": (a[3] if a is Array and a.size() > 3 else J.gi(a, 3.0))})
	J.mc_forEach([["d_raise1", "First Whisper", "Raise your first minion.", _f5], ["d_raise50", "Gravecaller", "Raise 50 minions.", _f6], ["d_raise200", "Voice of the Legion", "Raise 200 minions.", _f7], ["d_army", "Warlord of the Dead", "Fill every slot in your army.", _f8], ["d_kill100", "Reaper's Apprentice", "Defeat 100 enemies.", _f9], ["d_kill1000", "Harvester", "Defeat 1,000 enemies.", _f10], ["d_kill5000", "Plague of Graves", "Defeat 5,000 enemies.", _f11], ["d_lv10", "Initiate of the Ledger", "Reach level 10.", _f12], ["d_lv25", "Gravewalker Adept", "Reach level 25.", _f13], ["d_lv50", "Lord of Graves", "Reach level 50.", _f14], ["d_uq", "Touched by Legend", "Hold a unique item.", _f15], ["d_tuq", "Relic-Lord of Hell", "Claim all 12 Hell Tower uniques.", _f16], ["d_study", "Student of the Dead", "Study an enemy (25 kills) and learn its drops.", _f18], ["d_all", "Keeper of the Ledger", "Study every enemy in the gates and the Tower (the wardens excepted).", _f20], ["d_death", "Rises Again", "Be dragged out of a dungeon after falling.", _f23], ["d_death10", "Stubborn Corpse", "Fall 10 times.", _f24], ["d_quest7", "Dutiful Scribe", "Claim the daily quest reward 7 times.", _f25], ["d_armed1", "Quartermaster", "Raise a gear-bearing enemy.", _f26], ["d_armed3", "Arms Master", "Fully equip a gear-bearer with weapon, armor and relic.", _f27], ["d_tower1", "Tower-Touched", "Enter the Hell Tower and clear a floor.", _f28], ["d_tower50", "Halfway Damned", "Reach floor 50 of the Hell Tower.", _f29], ["d_cancel", "Frost-Tongue", "Cancel a boss's telegraphed move by freezing it.", _f30], ["d_cancel10", "Breaker of Oaths", "Cancel 10 boss moves.", _f31], ["d_master", "Masterwright", "Forge a masterwork at the trophy forge.", _f32], ["d_trophy500", "Bone Merchant", "Sell 500 trophies.", _f33], ["d_gold", "Hoarder of Graves", "Hold 5,000 gold at once.", _f34], ["d_bag", "Bottomless Satchel", "Upgrade your bag to its largest size.", _f35], ["d_altar", "Altar-Blessed", "Empower minions at the Bone Altar 25 times.", _f36], ["d_evolve", "Shaper of Flesh", "Evolve a minion.", _f37], ["d_elder", "Keeper of Elders", "Evolve a minion into its Elder form.", _f38], ["d_tower110", "Beyond the Throne", "Reach floor 110 of the Hell Tower.", _f39], ["d_tower150", "Abyss-Walker", "Reach floor 150 of the Hell Tower.", _f40], ["d_ngp", "Twice-Risen", "Begin a New Game+.", _f41], ["d_ngp3", "The Undying Ledger", "Begin New Game+ 3.", _f42]], _f43)
	var _f44 = func():
		return J.ge(T_("clrN0"), 10.0)
	var _f45 = func():
		return J.ge(T_("clrN1"), 10.0)
	var _f46 = func():
		return J.ge(T_("clrN2"), 12.0)
	var _f47 = func():
		return J.ge(T_("clrN3"), 12.0)
	var _f48 = func():
		return J.ge(T_("clrN4"), 15.0)
	var _f49 = func():
		return J.ge(T_("clrN5"), 25.0)
	var _f50 = func():
		return J.gt(T_("heat1"), 0.0)
	var _f51 = func():
		return J.gt(T_("heat2"), 0.0)
	var _f52 = func():
		return J.gt(T_("nm0"), 0.0)
	var _f53 = func():
		return J.gt(T_("nm1"), 0.0)
	var _f54 = func():
		return J.gt(T_("nm2"), 0.0)
	var _f55 = func():
		return J.gt(T_("nm3"), 0.0)
	var _f56 = func():
		return J.gt(T_("nm4"), 0.0)
	var _f57 = func():
		return J.gt(T_("nm5"), 0.0)
	var _f58 = func():
		return J.gt(T_("damned3"), 0.0)
	var _f59 = func():
		return J.gt(T_("secret_0"), 0.0)
	var _f60 = func():
		return J.gt(T_("secret_1"), 0.0)
	var _f61 = func():
		return J.gt(T_("secret_2"), 0.0)
	var _f62 = func():
		return J.gt(T_("secret_3"), 0.0)
	var _f63 = func():
		return J.gt(T_("secret_4"), 0.0)
	var _f64 = func():
		return J.gt(T_("secret_5"), 0.0)
	var _f65 = func():
		return J.ge(J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best"), 75.0)
	var _f66 = func():
		return J.ge(J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best"), 200.0)
	var _f67 = func():
		return J.ge(T_("twRuns"), 50.0)
	var _f68 = func():
		return J.ge(T_("cur_volatile"), 1.0)
	var _f69 = func():
		return J.ge(T_("cur_drought"), 1.0)
	var _f70 = func():
		return J.ge(T_("cur_fury"), 1.0)
	var _f71 = func():
		var _f72 = func(k_1 = null):
			return J.ge(T_(("cur_" + J.s(k_1))), 1.0)
		return J.mc_every(L_GameValley.NEW_CURSES, _f72)
	var _f73 = func():
		return J.ge(T_("paidFull"), 1.0)
	var _f74 = func():
		return J.ge(T_("cur_bulwark"), 1.0)
	var _f75 = func():
		return J.ge(T_("cur_horde"), 1.0)
	var _f76 = func():
		return J.ge(T_("cursed"), 25.0)
	var _f77 = func():
		return J.ge(T_("shrine"), 10.0)
	var _f78 = func():
		return J.ge(T_("pedlar"), 10.0)
	var _f79 = func():
		return J.ge(T_("coffer"), 15.0)
	var _f80 = func():
		return J.ge(T_("trap"), 5.0)
	var _f81 = func():
		return J.ge(T_("straggler"), 10.0)
	var _f82 = func():
		return J.ge(T_("poisoned"), 200.0)
	var _f83 = func():
		return J.ge(T_("cures"), 25.0)
	var _f84 = func():
		var _f85 = func(m = null):
			return L_GameSkillsMarket.hasTrait(m, "venom")
		return J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f85)
	var _f86 = func():
		return J.ge(T_("drank"), 25.0)
	var _f87 = func():
		return J.ge(T_("drank"), 100.0)
	var _f88 = func():
		return J.ge(T_("sk_spear"), 100.0)
	var _f89 = func():
		return J.ge(T_("sk_blast"), 50.0)
	var _f90 = func():
		return J.ge(T_("frozen"), 50.0)
	var _f91 = func():
		return J.ge(T_("sk_reap"), 100.0)
	var _f92 = func():
		var _f93 = func(r = null):
			return J.ge(r, L_GameSkillsMarket.SK_MAX)
		return (J.length_(J.mc_filter(J.call_static("Object", "values", [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills")]), _f93)) >= 3.0)
	var _f94 = func():
		var _f95 = func(s = null):
			return J.gt(L_GameData.sk((s.get("id") if s is Dictionary else J.g(s, "id"))), 0.0)
		return J.mc_every(L_GameSkillsMarket.SKILLS, _f95)
	var _f96 = func():
		return J.ge(T_("crits"), 100.0)
	var _f97 = func():
		return J.ge(T_("crits"), 1000.0)
	var _f98 = func():
		return J.ge(T_("flawless"), 1.0)
	var _f99 = func():
		return J.ge(T_("lastBreath"), 1.0)
	var _f100 = func():
		return J.ge(T_("bosses"), 25.0)
	var _f101 = func():
		return J.ge(T_("elites"), 100.0)
	var _f102 = func():
		return J.ge(L_("gold"), 50000.0)
	var _f103 = func():
		return J.ge(L_("items"), 200.0)
	var _f104 = func():
		return J.ge(T_("reforged"), 25.0)
	var _f105 = func():
		return J.ge(T_("soldItems"), 100.0)
	var _f106 = func():
		return J.ge(T_("raisedBoss"), 1.0)
	var _f107 = func():
		return J.ge(T_("raised"), 500.0)
	var _f108 = func():
		var _f109 = func(t = null):
			var _f110 = func(m_1 = null):
				return L_GameSkillsMarket.hasTrait(m_1, t)
			return J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f110)
		return J.mc_every(L_GameSkillsMarket.TRAIT_IDS, _f109)
	var _f111 = func():
		var _f112 = func(m_2 = null):
			return J.ge((m_2.get("stage") if m_2 is Dictionary else J.g(m_2, "stage")), 2.0)
		return (J.length_(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f112)) >= 3.0)
	var _f113 = func():
		return J.ge(T_("raidWins"), 1.0)
	var _f114 = func():
		return J.ge(T_("raidWins"), 25.0)
	var _f115 = func():
		return J.ge(T_("expLong"), 1.0)
	var _f116 = func():
		return J.ge(T_("exp_hunt"), 10.0)
	var _f117 = func():
		return J.ge(T_("expClean"), 20.0)
	var _f118 = func():
		return J.ge(T_("rallies"), 100.0)
	var _f119 = func():
		return J.ge(T_("wagerWins"), 5.0)
	var _f120 = func():
		return J.ge(T_("reclaimed"), 10.0)
	var _f121 = func():
		return J.ge(T_("rivalEnded"), 1.0)
	var _f122 = func():
		return J.ge(T_("rivalSpared"), 1.0)
	var _f123 = func():
		return J.ge(T_("arcClean"), 1.0)
	var _f124 = func():
		return J.ge(T_("r5_hon"), 1.0)
	var _f125 = func():
		return J.ge(T_("r5_vesh"), 1.0)
	var _f126 = func():
		return J.ge(T_("r5_ulm"), 1.0)
	var _f127 = func():
		return J.ge(T_("r5_choir"), 1.0)
	var _f128 = func():
		return J.ge(T_("r5_dis"), 1.0)
	var _f129 = func():
		return J.ge(T_("godless"), 1.0)
	var _f130 = func():
		return J.ge(T_("converted"), 3.0)
	var _f131 = func():
		return J.ge(T_("godCalls"), 20.0)
	var _f132 = func():
		return J.ge(L_GameSkillsMarket.riftBest(), 5.0)
	var _f133 = func():
		return J.ge(L_GameSkillsMarket.riftBest(), 15.0)
	var _f134 = func():
		return J.ge(L_GameSkillsMarket.riftBest(), 30.0)
	var _f135 = func():
		return J.ge(((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")) if J.t((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))) else 0.0), 3.0)
	var _f136 = func():
		return J.ge(((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")) if J.t((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))) else 0.0), 6.0)
	var _f137 = func():
		return J.ge(((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")) if J.t((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))) else 0.0), 10.0)
	var _f138 = func():
		var _f139 = func(k_2 = null):
			return (J.gi((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), ("asc_" + J.s(k_2))) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else (L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")))
		return J.mc_every(L_GameAsc.ASC_IDS, _f139)
	var _f140 = func():
		return J.ge(T_("rewritten"), 6.0)
	var _f141 = func():
		return J.ge(T_("longHaul"), 1.0)
	var _f142 = func():
		return L_GameBuilds.fiveByFive()
	var _f143 = func():
		var _t144 = J.call_static("Array", "isArray", [(L_GameData.S.get("runes") if L_GameData.S is Dictionary else J.g(L_GameData.S, "runes"))])
		return ((J.length_((L_GameData.S.get("runes") if L_GameData.S is Dictionary else J.g(L_GameData.S, "runes"))) >= 16.0) if (_t144 is Array or _t144 is Dictionary or (_t144 and _t144 == _t144)) else _t144)
	var _f145 = func():
		return J.ge(T_("sgnCast"), 100.0)
	var _f146 = func():
		var _f147 = func(k_3 = null):
			return J.ge(T_(("chK_" + J.s(k_3))), 1.0)
		return J.mc_every(L_GameKits.KIT_IDS, _f147)
	var _f148 = func():
		return J.ge(T_("nameLines"), 1.0)
	var _f149 = func():
		var _t150 = J.call_static("Array", "isArray", [(L_GameData.S.get("nameLines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nameLines"))])
		return ((J.length_((L_GameData.S.get("nameLines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nameLines"))) >= 10.0) if (_t150 is Array or _t150 is Dictionary or (_t150 and _t150 == _t150)) else _t150)
	var _f151 = func():
		var _f152 = func(m_3 = null):
			return (J.ge(((m_3.get("stage") if m_3 is Dictionary else J.g(m_3, "stage")) if J.t((m_3.get("stage") if m_3 is Dictionary else J.g(m_3, "stage"))) else 0.0), L_GameSkillsMarket.STAGE_MAX) if J.t(J.eq((m_3.get("role") if m_3 is Dictionary else J.g(m_3, "role")), "hexer")) else J.eq((m_3.get("role") if m_3 is Dictionary else J.g(m_3, "role")), "hexer"))
		return J.mc_some(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])), _f152)
	var _f153 = func():
		var _f154 = func(r_1 = null):
			var _f155 = func(m_4 = null):
				return (J.ge(((m_4.get("stage") if m_4 is Dictionary else J.g(m_4, "stage")) if J.t((m_4.get("stage") if m_4 is Dictionary else J.g(m_4, "stage"))) else 0.0), 2.0) if J.t(J.eq((m_4.get("role") if m_4 is Dictionary else J.g(m_4, "role")), r_1)) else J.eq((m_4.get("role") if m_4 is Dictionary else J.g(m_4, "role")), r_1))
			return J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f155)
		return J.mc_every(J.call_static("Object", "keys", [L_GameData.ROLES]), _f154)
	var _f156 = func():
		return J.ge(T_("actives"), 500.0)
	var _f157 = func():
		return J.ge(T_("nemSlain"), 1.0)
	var _f158 = func():
		return J.ge(T_("nemSlain"), 5.0)
	var _f159 = func():
		return J.ge(T_("nemSlain"), 15.0)
	var _f160 = func():
		return J.ge(T_("nemOld"), 1.0)
	var _f161 = func():
		var _f162 = func(_g = null, i_3 = null):
			return (not not ((J.t((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift"))) and J.t(J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "gk"))) and J.t(J.gi(J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "gk"), i_3))))
		return J.mc_every(L_GameRift.GUARDIANS, _f162)
	var _f163 = func():
		return J.ge(T_("sig3_20"), 1.0)
	var _f164 = func():
		return J.ge(T_("weekBests"), 10.0)
	var _f165 = func():
		return J.ge(T_("rb50"), 1.0)
	var _f166 = func():
		return J.ge(L_GameRift.fragN(), (float(L_GameRift.RIFT_FRAGS.size()) if L_GameRift.RIFT_FRAGS is Array else J.length_(L_GameRift.RIFT_FRAGS)))
	var _f167 = func():
		return J.ge(T_("ancient"), 1.0)
	var _f168 = func():
		return J.ge(T_("eternal"), 1.0)
	var _f169 = func():
		return J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 100.0)
	var _f170 = func():
		return J.ge(L_("runs"), 100.0)
	var _f171 = func():
		return J.ge(L_("rooms"), 1000.0)
	var _f172 = func():
		return J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 75.0)
	var _f173 = func(a_1 = null):
		return J.mc_push(TITLES, {"id": (a_1[0] if a_1 is Array and a_1.size() > 0 else J.gi(a_1, 0.0)), "grp": (a_1[1] if a_1 is Array and a_1.size() > 1 else J.gi(a_1, 1.0)), "name": (a_1[2] if a_1 is Array and a_1.size() > 2 else J.gi(a_1, 2.0)), "req": (a_1[3] if a_1 is Array and a_1.size() > 3 else J.gi(a_1, 3.0)), "ok": (a_1[4] if a_1 is Array and a_1.size() > 4 else J.gi(a_1, 4.0)), "b": (a_1[5] if a_1 is Array and a_1.size() > 5 else J.gi(a_1, 5.0))})
	J.mc_forEach([["m0", "Gates", "Warren-Born", "Clear the Rat Warren 10 times.", _f44, {"constitution": 1.0}], ["m1", "Gates", "Crypt-Keeper", "Clear the Sunken Crypt 10 times.", _f45, {"intelligence": 2.0}], ["m2", "Gates", "Ember-Tongued", "Clear the Ashen Barrow 12 times.", _f46, {"strength": 2.0}], ["m3", "Gates", "Cantor of Bones", "Clear the Hollow Cathedral 12 times.", _f47, {"will": 2.0}], ["m4", "Gates", "Orchard-Walker", "Clear the Iron Orchard 15 times.", _f48, {"hpp": 4.0}], ["m5", "Gates", "Throne-Breaker", "Clear the Throne of Ash 25 times.", _f49, {"dmgp": 4.0}], ["hd1", "Gates", "Hard-Won", "Clear any gate on Hard.", _f50, {"xpp": 2.0}], ["hd2", "Gates", "Unbowed", "Clear any gate on Brutal.", _f51, {"drp": 2.0}], ["nm0", "Gates", "Nightmare of the Warren", "Clear the Rat Warren on Nightmare.", _f52, {"goldp": 3.0}], ["nm1", "Gates", "Nightmare of the Crypt", "Clear the Sunken Crypt on Nightmare.", _f53, {"manap": 3.0}], ["nm2", "Gates", "Nightmare of the Barrow", "Clear the Ashen Barrow on Nightmare.", _f54, {"hpp": 2.0}], ["nm3", "Gates", "Nightmare of the Cathedral", "Clear the Hollow Cathedral on Nightmare.", _f55, {"mpow": 3.0}], ["nm4", "Gates", "Nightmare of the Orchard", "Clear the Iron Orchard on Nightmare.", _f56, {"dmgp": 2.0}], ["nm5", "Gates", "Nightmare Sovereign", "Clear the Throne of Ash on Nightmare.", _f57, {"dmgp": 2.0, "hpp": 2.0}], ["dm3", "Gates", "The Damned", "Clear a cursed gate on Nightmare.", _f58, {"xpp": 3.0, "goldp": 3.0}], ["sb0", "Gates", "Plague-Ender", "Slay the Plague Matriarch, the Rat Warren's secret master.", _f59, {"xpp": 3.0}], ["sb1", "Gates", "Tide-Breaker", "Slay the Drowned Abbot, the Sunken Crypt's secret master.", _f60, {"manap": 3.0}], ["sb2", "Gates", "Wyrmsbane", "Slay the Cinder Wyrm, the Ashen Barrow's secret master.", _f61, {"dmgp": 2.0}], ["sb3", "Gates", "Last Note", "Slay the Choir Eternal, the Hollow Cathedral's secret master.", _f62, {"mpow": 3.0}], ["sb4", "Gates", "Root-Burner", "Slay the Rootking, the Iron Orchard's secret master.", _f63, {"hpp": 2.0}], ["sb5", "Gates", "The Named", "Slay the Nameless Sovereign, the Throne of Ash's secret master.", _f64, {"dmgp": 3.0, "drp": 2.0}], ["tw75", "Hell Tower", "Ash-Climber", "Reach floor 75 of the Hell Tower.", _f65, {"hpp": 4.0}], ["tw200", "Hell Tower", "Lord of the Abyss", "Reach floor 200 of the Hell Tower.", _f66, {"dmgp": 8.0}], ["twruns", "Hell Tower", "Tower Regular", "Climb the Hell Tower 50 times.", _f67, {"ward": 5.0}], ["c_volatile", "Curses and events", "Ember-Proof", "Clear a gate cursed with Volatile dead.", _f68, {"drp": 2.0}], ["c_drought", "Curses and events", "Dry-Souled", "Clear a gate cursed with Drought.", _f69, {"regen": 1.0}], ["c_fury", "Curses and events", "Fury-Tamer", "Clear a gate cursed with Fury.", _f70, {"drp": 2.0}], ["c_five", "Curses and events", "Five Curses Broken", "Clear a gate under each of Hunger, Mirror, Silent, Long and Thin.", _f71, {"xpp": 4.0}], ["c_paid", "Curses and events", "Paid in Full", "Settle the Rat King's debts.", _f73, {"goldp": 5.0}], ["c_bulwark", "Curses and events", "Wallbreaker", "Clear a gate cursed with Bulwark.", _f74, {"dmgp": 3.0}], ["c_horde", "Curses and events", "Horde-Reaper", "Clear a gate cursed with Horde.", _f75, {"mpow": 4.0}], ["c_25", "Curses and events", "Curse-Eater", "Clear 25 cursed gates.", _f76, {"goldp": 8.0}], ["e_shrine", "Curses and events", "Blood-Sworn", "Feed 10 blood shrines.", _f77, {"dmgp": 3.0}], ["e_pedlar", "Curses and events", "Haggler", "Buy from 10 wandering pedlars.", _f78, {"goldp": 4.0}], ["e_coffer", "Curses and events", "Lockbreaker", "Force open 15 sealed coffers.", _f79, {"goldp": 5.0}], ["e_trap", "Curses and events", "Needle-Scarred", "Spring 5 coffer traps.", _f80, {"hp": 20.0}], ["e_strag", "Curses and events", "Shepherd of Stragglers", "Raise 10 wounded stragglers.", _f81, {"raise": 3.0}], ["s_poison", "Deeds", "Plaguebringer", "Poison foes 200 times with Venomous minions.", _f82, {"mpow": 3.0}], ["s_cure", "Deeds", "Bloodless", "Cure bleeding, burns or poison 25 times.", _f83, {"hpp": 3.0}], ["s_venom", "Deeds", "Venom-Keeper", "Command a Venomous minion.", _f84, {"mpow": 2.0}], ["p_25", "Deeds", "Tippler", "Drink 25 potions.", _f86, {"hp": 15.0}], ["p_100", "Deeds", "Alchemist's Friend", "Drink 100 potions.", _f87, {"manap": 5.0}], ["k_spear", "Deeds", "Spearwright", "Hurl 100 Bone Spears.", _f88, {"atk": 3.0}], ["k_blast", "Deeds", "Corpse-Burster", "Set off 50 Corpse Explosions.", _f89, {"siph": 4.0}], ["k_chill", "Deeds", "Frostbinder", "Freeze 50 foes with Grave Chill.", _f90, {"siph": 3.0}], ["k_reap", "Deeds", "Reaper of Souls", "Reap 100 times.", _f91, {"dmgp": 3.0}], ["k_master3", "Deeds", "Adept of Bones", "Master three skills.", _f92, {"intelligence": 2.0}], ["k_all", "Deeds", "Fully Versed", "Learn every skill.", _f94, {"manap": 4.0}], ["f_crit", "Deeds", "Keen Eye", "Land 100 critical hits (you or your army).", _f96, {"crit": 2.0}], ["f_crit1000", "Deeds", "Butcher's Eye", "Land 1,000 critical hits.", _f97, {"crit": 4.0}], ["f_flawless", "Deeds", "Untouched", "Clear a gate without losing any HP.", _f98, {"ward": 4.0}], ["f_last", "Deeds", "Last Breath", "Win a room with 10% of your HP or less.", _f99, {"drp": 3.0}], ["f_boss25", "Deeds", "Giant-Slayer", "Defeat 25 bosses or wardens.", _f100, {"dmgp": 3.0}], ["f_elite100", "Deeds", "Elite Hunter", "Defeat 100 elites.", _f101, {"crit": 2.0, "goldp": 2.0}], ["g_gold", "Deeds", "Merchant Prince", "Find 50,000 gold in your runs.", _f102, {"goldp": 6.0}], ["g_items", "Deeds", "Collector", "Find 200 pieces of gear.", _f103, {"goldp": 3.0}], ["g_reforge", "Deeds", "Reforger", "Reforge gear 25 times.", _f104, {"mana": 15.0}], ["g_sold", "Deeds", "Junk Dealer", "Sell 100 pieces of gear.", _f105, {"goldp": 4.0}], ["g_roll3", "Deeds", "Fortune's Favourite", "Own a Legendary with three bonus lines.", J.fv(roll3), {"xpp": 3.0}], ["a_boss", "Deeds", "Kingmaker", "Raise a boss.", _f106, {"mpow": 3.0}], ["a_raise500", "Deeds", "Boneyard Lord", "Raise 500 minions.", _f107, {"mpow": 6.0}], ["a_traits", "Deeds", "Menagerie", "Command minions with every common trait at once.", _f108, {"mpow": 4.0}], ["a_elders", "Deeds", "Elder Council", "Command three Elder minions at once.", _f111, {"mpow": 5.0}], ["a_raid1", "Deeds", "Absent Warlord", "Win a raid led by a Commander.", _f113, {"goldp": 4.0}], ["a_raid25", "Deeds", "General of the Dead", "Win 25 raids.", _f114, {"mpow": 5.0, "goldp": 4.0}], ["x_long", "Deeds", "Long Road", "Bring a squad home whole from an expedition of two nights.", _f115, {"goldp": 4.0}], ["x_hunt", "Deeds", "Hunt Master", "Come home from 10 hunts with spoils.", _f116, {"dmgp": 4.0}], ["x_clean", "Deeds", "Not a Scratch", "Come home from 20 expeditions with spoils and no one lost.", _f117, {"mpow": 5.0}], ["x_rally", "Deeds", "Rallying Cry", "Rally your dead 100 times.", _f118, {"mpow": 4.0, "dmgp": 3.0}], ["r_stakes", "Deeds", "High Stakes", "Win 5 wagers against the rival.", _f119, {"goldp": 4.0, "mpow": 3.0}], ["r_reclaim", "Deeds", "Reclaimer", "Win back 10 bodies the rival stole.", _f120, {"mpow": 5.0}], ["r_end", "Deeds", "Last Word", "End the rival after the Reckoning.", _f121, {"dmgp": 4.0, "mpow": 3.0}], ["r_spare", "Deeds", "Mercy in Red Ink", "Spare the rival after the Reckoning.", _f122, {"hpp": 4.0, "mpow": 3.0}], ["r_clean", "Deeds", "Not in Their Book", "Finish the rival's story with fewer than 5 bodies ever stolen.", _f123, {"raise": 4.0}], ["f_hon", "Deeds", "Bearer of the Last Light", "Reach rank 5 with Morrow.", _f124, {"hpp": 3.0, "mpow": 2.0}], ["f_vesh", "Deeds", "Child of the Cold Mother", "Reach rank 5 with Vesh.", _f125, {"siph": 4.0}], ["f_ulm", "Deeds", "Keeper of the Furrow", "Reach rank 5 with Ulm.", _f126, {"goldp": 4.0, "raise": 2.0}], ["f_choir", "Deeds", "Voice of the Choir", "Reach rank 5 with the Hollow Choir.", _f127, {"mpow": 5.0}], ["f_dis", "Deeds", "Wholly Profane", "Reach rank 5 on the Profane path.", _f128, {"dmgp": 4.0}], ["f_godless", "Deeds", "Godless", "Finish a cycle on the Profane path (begin New Game+ while Profane).", _f129, {"dmgp": 3.0, "goldp": 3.0}], ["f_turncoat", "Deeds", "Turncoat", "Convert to another god at their shrine 3 times.", _f130, {"xpp": 3.0}], ["f_weather", "Deeds", "Weather-Maker", "Have your god call 20 omens.", _f131, {"goldp": 3.0, "xpp": 2.0}], ["r_5", "Deeds", "Rift-Walker", "Clear depth 5 of the Rift.", _f132, {"dmgp": 4.0}], ["r_15", "Deeds", "Riftborn", "Clear depth 15 of the Rift.", _f133, {"dmgp": 5.0, "hpp": 4.0}], ["r_30", "Deeds", "Lord of the Torn Sky", "Clear depth 30 of the Rift.", _f134, {"dmgp": 6.0, "mpow": 6.0}], ["as_3", "Deeds", "Ascendant III", "Reach ascension level 3 (New Game+ 3).", _f135, {"xpp": 3.0, "goldp": 3.0}], ["as_6", "Deeds", "Ascendant VI", "Reach ascension level 6.", _f136, {"xpp": 4.0, "goldp": 4.0}], ["as_10", "Deeds", "Ascendant X", "Reach ascension level 10.", _f137, {"xpp": 5.0, "goldp": 5.0}], ["as_all", "Deeds", "Every Rule", "Choose every ascension rule once.", _f138, {"dmgp": 4.0, "hpp": 4.0}], ["as_rw", "Deeds", "Rewritten", "Clear six gates the Ledger wrote over (one a cycle).", _f140, {"dmgp": 3.0, "goldp": 3.0}], ["b_haul", "Deeds", "Long Haul", (("Win a fight that lasts " + J.s(L_GameData.LONG_HAUL)) + " turns or more."), _f141, {"hpp": 3.0}], ["b_five", "Deeds", "Five by Five", "Rank every skill of one path to 3.", _f142, {"dmgp": 3.0, "xpp": 2.0}], ["b_runes", "Deeds", "Runesmith", "Find all 16 skill runes.", _f143, {"dmgp": 3.0, "manap": 3.0}], ["b_sgn", "Deeds", "Signature", "Cast your signature 100 times.", _f145, {"dmgp": 3.0}], ["ar_charmed", "Deeds", "Charmed", "Make a charm of each of the sixteen kits.", _f146, {"mpow": 6.0}], ["ar_hundred", "Deeds", "Hundred Kills", "Have a minion take 100 lives.", _f148, {"mpow": 4.0}], ["ar_tennames", "Deeds", "Ten Names", "Write ten names into the Ledger.", _f149, {"mpow": 8.0}], ["ar_witch", "Deeds", "Witch-Keeper", "Raise a hexer to Eternal.", _f151, {"mpow": 5.0}], ["ar_roles", "Deeds", "Every Role", "Field all five roles at Elder or above at once.", _f153, {"mpow": 6.0}], ["ar_order", "Deeds", "By My Order", "Use 500 Elder actives.", _f156, {"mpow": 5.0}], ["nm_1", "Deeds", "Avenger I", "Kill a nemesis.", _f157, {"mpow": 2.0}], ["nm_5", "Deeds", "Avenger II", "Kill 5 nemeses.", _f158, {"mpow": 4.0}], ["nm_15", "Deeds", "Avenger III", "Kill 15 nemeses.", _f159, {"mpow": 6.0}], ["nm_old", "Deeds", "Old Grudge", "Kill a nemesis that has lived four weeks.", _f160, {"mpow": 4.0}], ["r_six", "Deeds", "Six Guardians", "Fell all six guardians of the Rift.", _f161, {"dmgp": 3.0, "hpp": 3.0}], ["r_sigil3", "Deeds", "Fully Sigiled", "Clear depth 20 of the Rift or deeper with three sigils.", _f163, {"mpow": 4.0}], ["r_weekly", "Deeds", "Weekly Diver", "Set 10 weekly dive bests.", _f164, {"xpp": 3.0}], ["r_attuned", "Deeds", "Attuned", "Attune a Riftborn piece to depth 50.", _f165, {"hpp": 4.0}], ["r_half", "Deeds", "Other Half", "Read all four fragments of the other half in the Rift.", _f166, {"mpow": 3.0, "xpp": 2.0}], ["a_ancient", "Deeds", "Bones of Ages", "Evolve a minion into an Ancient.", _f167, {"mpow": 4.0}], ["a_eternal", "Deeds", "The Undying Court", "Evolve a minion into an Eternal.", _f168, {"mpow": 6.0, "hpp": 3.0}], ["e_day100", "Deeds", "Centurion of Days", "Reach day 100.", _f169, {"xpp": 4.0}], ["e_runs100", "Deeds", "Veteran", "Go on 100 runs.", _f170, {"hp": 25.0}], ["e_rooms1000", "Deeds", "Thousand Rooms", "Win 1,000 rooms.", _f171, {"hpp": 4.0}], ["e_lv75", "Deeds", "Deathless Sage", "Reach level 75.", _f172, {"hpp": 5.0, "manap": 5.0}]], _f173)
	var _f174 = func():
		return J.ge(L_("clears"), 100.0)
	var _f175 = func():
		var _f176 = func(_D__1 = null, i_4 = null):
			return T_(("clrN" + J.s(i_4)))
		return (J.m_min_v(J.concat_all([J.to_array(J.mc_map(J.mc_slice(L_GameData.DUNGEONS, 0.0, L_GameData.GATE_N), _f176))])) >= 10.0)
	var _f177 = func():
		return recFast(16.0)
	var _f178 = func():
		return J.ge(T_("flawless"), 10.0)
	var _f179 = func():
		return J.ge(L_GameGateRules.recV("streak"), 10.0)
	var _f180 = func():
		var o = (J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "tw10") if J.t((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec"))) else (L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")))
		return (J.le((o.get("v") if o is Dictionary else J.g(o, "v")), 75.0) if J.t((not not (o is Array or o is Dictionary or (o and o == o)))) else (not not (o is Array or o is Dictionary or (o and o == o))))
	var _f181 = func():
		return J.ge(T_("floors"), 500.0)
	var _f182 = func():
		return (J.ge(L_GameSkillsMarket.riftBest(), 30.0) if J.t(J.ge(J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best"), 150.0)) else J.ge(J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best"), 150.0))
	var _f183 = func():
		return J.ge(T_("riftRuns"), 25.0)
	var _f184 = func():
		return J.ge(T_("rifts"), 50.0)
	var _f185 = func():
		return J.le(L_GameGateRules.riftFastBest(10.0), 25.0)
	var _f186 = func():
		return J.ge(T_("fused"), 10.0)
	var _f187 = func():
		return J.ge(L_GameGateRules.recV("ftr"), L_GamePhasesTown.FUSE_TRAITS)
	var _f188 = func():
		return J.ge(L_GameGateRules.recV("mlv"), 50.0)
	var _f189 = func():
		return J.ge(T_("omenRuns"), 1.0)
	var _f190 = func():
		return J.ge(T_("omenWins"), 25.0)
	var _f191 = func():
		var _f192 = func(id = null):
			return J.ge(T_(("om_" + J.s(id))), 1.0)
		return J.mc_every(L_GameGateRules.OMEN_NAT, _f192)
	var _f193 = func():
		return (J.ge(T_("omw_eclipse"), 5.0) if J.t((L_GameGateRules.OMENS.get("eclipse") if L_GameGateRules.OMENS is Dictionary else J.g(L_GameGateRules.OMENS, "eclipse"))) else J.ge(T_("omenWins"), 15.0))
	var _f194 = func():
		return J.ge(masteredN(["mastered", "ledgered"]), 25.0)
	var _f195 = func():
		return J.ge(masteredN(["ledgered"]), 10.0)
	var _f196 = func():
		return (J.length_(ownedUniques()) >= 6.0)
	var _f197 = func():
		return J.ge(L_GameGateRules.recV("held"), 25000.0)
	var _f198 = func():
		return J.ge(titlesGot(), 50.0)
	var _f199 = func():
		return J.ge(titlesGot(), 100.0)
	var _f200 = func():
		var _f201 = func(k_4 = null):
			return J.gt(T_(("ks_" + J.s(k_4))), 0.0)
		return J.mc_every(L_GameKits.KIT_IDS, _f201)
	var _f202 = func():
		return J.ge(T_("weakK"), 500.0)
	var _f203 = func():
		return J.ge(T_("defused"), 25.0)
	var _f204 = func():
		return J.ge(T_("gcBane"), 50.0)
	var _f205 = func():
		return J.gt(T_("ub_0"), 0.0)
	var _f206 = func():
		return J.gt(T_("ub_1"), 0.0)
	var _f207 = func():
		return J.gt(T_("ub_2"), 0.0)
	var _f208 = func():
		return J.gt(T_("ub_3"), 0.0)
	var _f209 = func():
		return J.gt(T_("ub_4"), 0.0)
	var _f210 = func():
		return J.gt(T_("ub_5"), 0.0)
	var _f211 = func():
		var _f212 = func(i_5 = null):
			return J.gt(T_(("tf_" + J.s(i_5))), 0.0)
		return J.mc_every([0.0, 1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.0, 9.0], _f212)
	var _f213 = func():
		return (not not (J.t((L_GameData.S.get("abbey") if L_GameData.S is Dictionary else J.g(L_GameData.S, "abbey"))) and J.t(J.g((L_GameData.S.get("abbey") if L_GameData.S is Dictionary else J.g(L_GameData.S, "abbey")), "open"))))
	var _f214 = func():
		return J.gt(T_("scriptor"), 0.0)
	var _f215 = func():
		return J.gt(T_("echoBreak"), 0.0)
	var _f216 = func():
		return J.gt(T_("nm6"), 0.0)
	var _f217 = func():
		var _f218 = func(_D__2 = null, i_6 = null):
			return (not not ((J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"))) and J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), i_6))))
		return J.mc_every(L_GameData.DUNGEONS, _f218)
	var _f219 = func():
		return L_GameAbbey.endedAs("closed")
	var _f220 = func():
		return L_GameAbbey.endedAs("kept")
	var _f221 = func():
		var _t222 = L_GameAbbey.endedAs("closed")
		return (L_GameAbbey.endedAs("kept") if (_t222 is Array or _t222 is Dictionary or (_t222 and _t222 == _t222)) else _t222)
	var _f223 = func():
		var _t224 = L_GameModes.ironOn()
		return ((not not (J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr")) and J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), 5.0)))) if (_t224 is Array or _t224 is Dictionary or (_t224 and _t224 == _t224)) else _t224)
	var _f225 = func():
		var _t227 = L_GameModes.ironOn()
		var _t228 = _t227
		if (_t228 is Array or _t228 is Dictionary or (_t228 and _t228 == _t228)):
			var _t229 = L_GameAbbey.endedAs("closed")
			_t228 = (_t229 if (_t229 is Array or _t229 is Dictionary or (_t229 and _t229 == _t229)) else L_GameAbbey.endedAs("kept"))
		return _t228
	var _f230 = func():
		var _t231 = L_GameModes.ironOn()
		return (J.ge(J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best"), 100.0) if (_t231 is Array or _t231 is Dictionary or (_t231 and _t231 == _t231)) else _t231)
	var _f232 = func():
		return J.gt(T_("purgeWon"), 0.0)
	var _f233 = func():
		return J.ge(T_("roadNorth"), 10.0)
	var _f234 = func():
		return J.ge(T_("stier5"), 2.0)
	var _f235 = func():
		return J.gt(T_("pyreProof"), 0.0)
	var _f236 = func():
		var _f237 = func(k_5 = null):
			return L_GameSiege2.worksOwn(k_5)
		return J.mc_every(L_GameSiege2.WORK_IDS, _f237)
	var _f238 = func(a_2 = null):
		return J.mc_push(TITLES, {"id": (a_2[0] if a_2 is Array and a_2.size() > 0 else J.gi(a_2, 0.0)), "grp": (a_2[1] if a_2 is Array and a_2.size() > 1 else J.gi(a_2, 1.0)), "name": (a_2[2] if a_2 is Array and a_2.size() > 2 else J.gi(a_2, 2.0)), "req": (a_2[3] if a_2 is Array and a_2.size() > 3 else J.gi(a_2, 3.0)), "ok": (a_2[4] if a_2 is Array and a_2.size() > 4 else J.gi(a_2, 4.0)), "b": (a_2[5] if a_2 is Array and a_2.size() > 5 else J.gi(a_2, 5.0))})
	J.mc_forEach([["x_clr100", "Gates", "Gatewarden", "Clear 100 gates.", _f174, {"goldp": 4.0}], ["x_allgates", "Gates", "Walker of Every Gate", "Clear every gate 10 times.", _f175, {"xpp": 3.0}], ["x_swift", "Gates", "Swift Reaper", "Clear a gate in 16 turns or fewer.", _f177, {"crit": 2.0}], ["x_flaw10", "Gates", "Untouchable", "Clear 10 gates or Rift dives without losing any HP.", _f178, {"drp": 3.0}], ["x_streak10", "Gates", "Unbroken Chain", "Win 10 runs in a row.", _f179, {"dmgp": 3.0}], ["x_tw10", "Hell Tower", "Stairs of Cinders", "Climb 10 Tower floors in one run within 75 turns.", _f180, {"hpp": 3.0}], ["x_floors500", "Hell Tower", "Stair-Worn", "Clear 500 Tower floors.", _f181, {"ward": 4.0}], ["x_abyss", "Hell Tower", "Abyssal Sovereign", "Reach floor 150 of the Hell Tower and depth 30 of the Rift.", _f182, {"dmgp": 3.0, "drp": 2.0}], ["x_rift25", "Deeds", "Sky-Torn", "Dive into the Rift 25 times.", _f183, {"manap": 4.0}], ["x_rift50", "Deeds", "Warden of the Tear", "Clear 50 Rift dives.", _f184, {"hpp": 3.0}], ["x_riftfast", "Deeds", "Rift-Runner", "Clear a Rift dive of depth 10 or deeper in 25 turns or fewer.", _f185, {"dmgp": 3.0}], ["x_fuse10", "Deeds", "Flesh-Weaver", "Fuse minions 10 times.", _f186, {"mpow": 3.0}], ["x_ftr", "Deeds", "Architect of Bones", "Fuse a minion that carries 3 traits.", _f187, {"mpow": 4.0}], ["x_mlv50", "Deeds", "Bonelord Ascendant", "Raise a minion to level 50.", _f188, {"mpow": 4.0}], ["x_omen1", "Curses and events", "Omen-Born", "Survive a run under an omen.", _f189, {"xpp": 2.0}], ["x_omen25", "Curses and events", "Omen-Reader", "Win 25 runs under an omen.", _f190, {"drp": 2.0}], ["x_omenall", "Curses and events", "Herald of Every Sign", "Survive a run under every kind of omen.", _f191, {"goldp": 4.0}], ["x_eclipse", "Curses and events", "Lord of the Eclipse", "Win 5 runs under the Eclipse.", _f193, {"dmgp": 2.0, "mpow": 2.0}], ["x_mastered25", "Deeds", "Ledger-Scholar", "Bring 25 kinds of foe to Mastered or better in the bestiary.", _f194, {"xpp": 3.0}], ["x_ledger10", "Deeds", "Master of the Bestiary", "Bring 10 kinds of foe to Ledgered in the bestiary.", _f195, {"dmgp": 3.0}], ["x_relics", "Deeds", "Collector of Relics", "Hold 6 different unique items at once.", _f196, {"goldp": 4.0}], ["x_hoard", "Deeds", "Gilded Ossuary", "Hold 25,000 gold at once.", _f197, {"goldp": 4.0}], ["x_titles50", "Deeds", "Keeper of Names", "Earn 50 titles.", _f198, {"goldp": 3.0}], ["x_titles100", "Deeds", "Grand Ledger-Keeper", "Earn 100 titles.", _f199, {"xpp": 5.0}], ["k_reader", "Deeds", "Kit-Reader", "Meet all 16 foe kits.", _f200, {"drp": 2.0}], ["k_weak", "Deeds", "Weakness Hunter", "Kill 500 foes with damage they are weak to.", _f202, {"dmgp": 3.0}], ["k_defuse", "Deeds", "Defuser", "Kill 25 Bombers while frozen, with frost, Reap or Execute, so they cannot burst.", _f203, {"hpp": 3.0}], ["k_gcbane", "Deeds", "Gravedigger's Bane", "Kill 50 Gravecallers before they call anyone back.", _f204, {"xpp": 3.0}], ["b_ub0", "Deeds", "Rat-Proof", "Beat the Rat King through his Crown of Rats (Hard or harder) without a minion falling in his second phase.", _f205, {"hpp": 2.0}], ["b_ub1", "Deeds", "The Watch Outlasted", "Beat the Crypt Warden through The Last Watch without a minion falling in his second phase.", _f206, {"drp": 2.0}], ["b_ub2", "Deeds", "Unburnt", "Beat the Ember Knight through Let It Burn without a minion falling in his second phase.", _f207, {"dmgp": 2.0}], ["b_ub3", "Deeds", "The Choir Unanswered", "Beat the Bishop of Teeth through The Choir Answers without a minion falling in his second phase.", _f208, {"manap": 3.0}], ["b_ub4", "Deeds", "Root and Branch", "Beat the Orchard Mother through Bloom without a minion falling in her second phase.", _f209, {"mpow": 3.0}], ["b_ub5", "Deeds", "The Edict Unwritten", "Beat the Pale Sovereign through What the Book Gave Me without a minion falling in his second phase.", _f210, {"dmgp": 3.0}], ["b_ten", "Deeds", "Ten Faces", "Beat each of the ten Tower wardens after it has shown you its signature move.", _f211, {"drp": 3.0}], ["a_river", "Gates", "Riverturner", "Open Vane Abbey, the seventh gate.", _f213, {"hpp": 3.0}], ["a_script", "Gates", "Scriptor", "Cross out a name in the Scriptorium of Vane Abbey.", _f214, {"mpow": 4.0}], ["a_echo", "Deeds", "Echo-Breaker", "Beat the Hunger's second phase without a minion of yours falling in it.", _f215, {"drp": 3.0}], ["a_unwritten", "Gates", "Unwritten", "Beat the Hunger on Nightmare.", _f216, {"dmgp": 4.0, "drp": 3.0}], ["a_seven", "Gates", "Seven Seals", "Clear all seven gates, Vane Abbey too.", _f217, {"dmgp": 4.0, "hpp": 4.0}], ["a_keeper", "Deeds", "The Last Keeper", "Close the book: write your own name on the last page.", _f219, {"hpp": 4.0, "drp": 2.0}], ["a_hand", "Deeds", "The Hand That Writes", "Keep writing: turn the last page and go on.", _f220, {"dmgp": 4.0, "mpow": 4.0}], ["a_both", "Deeds", "Both Endings", "End one cycle each way.", _f221, {"xpp": 5.0, "goldp": 5.0}], ["i_keeper", "Deeds", "Iron Keeper", "Clear the Throne of Ash in an Ironman game.", _f223, {"hpp": 4.0, "drp": 2.0}], ["i_book", "Deeds", "Iron Book", "End a cycle in an Ironman game.", _f225, {"dmgp": 4.0, "xpp": 3.0}], ["i_climb", "Deeds", "Iron Climb", "Reach Hell Tower floor 100 in an Ironman game.", _f230, {"mpow": 4.0, "hpp": 3.0}], ["s_unburnt", "Deeds", "The Unburnt", "Break the Inquisition's Purge.", _f232, {"drp": 3.0, "hpp": 3.0}], ["s_road", "Deeds", "Holding the Road", "Hold 10 sieges on the North road.", _f233, {"dmgp": 3.0}], ["s_tiers", "Deeds", "Ten Tiers", "Bring the sieges to tier 5 twice.", _f234, {"goldp": 4.0}], ["s_pyre", "Deeds", "Pyre-Proof", "Hold a siege of tier 4 or higher without a minion of yours down at the end.", _f235, {"mpow": 3.0}], ["s_works", "Deeds", "Every Work Built", "Build all five siege works.", _f236, {"goldp": 3.0}]], _f238)
	var _f239 = func(x = null):
		return J.eq((x.get("id") if x is Dictionary else J.g(x, "id")), "x_eclipse")
	var t_1 = J.mc_find(TITLES, _f239)
	var _f240 = func(x_1 = null):
		return J.eq((x_1.get("id") if x_1 is Dictionary else J.g(x_1, "id")), "x_ftr")
	var u_1 = J.mc_find(TITLES, _f240)
	var _f241 = func():
		return ("Win 5 runs under the Eclipse." if J.t((L_GameGateRules.OMENS.get("eclipse") if L_GameGateRules.OMENS is Dictionary else J.g(L_GameGateRules.OMENS, "eclipse"))) else "Win 15 runs under an omen.")
	J.call_static("Object", "defineProperty", [t_1, "req", {"enumerable": true, "get": _f241}])
	var _f242 = func():
		return (("Fuse a minion that carries " + J.s(L_GamePhasesTown.FUSE_TRAITS)) + " traits.")
	J.call_static("Object", "defineProperty", [u_1, "req", {"enumerable": true, "get": _f242}])
	TITLE_BUFF = J.data("game_player", "TITLE_BUFF")
	var _f243 = func(t_2 = null):
		if not J.t((t_2.get("b") if t_2 is Dictionary else J.g(t_2, "b"))):
			if t_2 is Dictionary: t_2["b"] = (J.gi(TITLE_BUFF, (t_2.get("id") if t_2 is Dictionary else J.g(t_2, "id"))) if J.t(J.gi(TITLE_BUFF, (t_2.get("id") if t_2 is Dictionary else J.g(t_2, "id")))) else {})
			else: J.sk(t_2, "b", (J.gi(TITLE_BUFF, (t_2.get("id") if t_2 is Dictionary else J.g(t_2, "id"))) if J.t(J.gi(TITLE_BUFF, (t_2.get("id") if t_2 is Dictionary else J.g(t_2, "id")))) else {}))
			pass
	J.mc_forEach(TITLES, _f243)
	TBUFF_L = J.data("game_player", "TBUFF_L")
	TCOL_STEP = 10.0
	TCOL_MAX = 10.0
	TITLE_RARITY = J.data("game_player", "TITLE_RARITY")
	J.call_static("Object", "assign", [TITLE_RARITY, J.data("game_player", "TITLE_RARITY+")])
	RARITY_MUL = [1.0, 1.0, 1.25, 1.5, 2.0, 3.0]
	HIDDEN_FROM = 3.0
	var _f244 = func(t_3 = null):
		if t_3 is Dictionary: t_3["r"] = (J.gi(TITLE_RARITY, (t_3.get("id") if t_3 is Dictionary else J.g(t_3, "id"))) if (J.gi(TITLE_RARITY, (t_3.get("id") if t_3 is Dictionary else J.g(t_3, "id"))) != null) else 1.0)
		else: J.sk(t_3, "r", (J.gi(TITLE_RARITY, (t_3.get("id") if t_3 is Dictionary else J.g(t_3, "id"))) if (J.gi(TITLE_RARITY, (t_3.get("id") if t_3 is Dictionary else J.g(t_3, "id"))) != null) else 1.0))
		var m_5 = J.gi(RARITY_MUL, (t_3.get("r") if t_3 is Dictionary else J.g(t_3, "r")))
		for k_6 in J.keys((t_3.get("b") if t_3 is Dictionary else J.g(t_3, "b"))):
			J.si((t_3.get("b") if t_3 is Dictionary else J.g(t_3, "b")), k_6, J.m_max_v([J.gi((t_3.get("b") if t_3 is Dictionary else J.g(t_3, "b")), k_6), J.m_round((J.n(J.gi((t_3.get("b") if t_3 is Dictionary else J.g(t_3, "b")), k_6)) * J.n(m_5)))]))
			pass
	J.mc_forEach(TITLES, _f244)
	var _f245 = func(t_4 = null):
		var id = J.s((t_4.get("id") if t_4 is Dictionary else J.g(t_4, "id")))
		if J.mc_test(_RE1, id):
			var _f246 = func():
				return J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best")
			t_4["prog"] = {"get": _f246, "n": J.n(J.mc_slice(id, 1.0))}
			return null
		if PROG_N.has(id):
			t_4["prog"] = {"get": func(): return progOf(id), "n": PROG_N[id]}
	J.mc_forEach(TITLES, _f245)
	var _f248 = func(t_5 = null):
		return [(t_5.get("id") if t_5 is Dictionary else J.g(t_5, "id")), t_5]
	TITLE = J.call_static("Object", "fromEntries", [J.mc_map(TITLES, _f248)])

static func pMax():
	return J.m_round((((((J.n(J.add(J.add(((24.0 + (J.n(L_GameData.A("constitution")) * J.n(CON_HP))) + (J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")) * 4.0)), J.fcall(L_GameData.G, ["hp"])), cmdHp())) * (1.0 + (0.06 * J.n(L_GameData.sk("bonearmor"))))) * (1.0 + J.div(J.n(L_GameFaithStory.xb("hpp")), 100.0))) * J.n(L_GameRift.tearK())) * J.n(L_GamePhyl.hungerHpK())) * J.n(L_GamePhyl.formHpK())))

static func pMana():
	return J.m_round((((J.n(J.add(((20.0 + (J.n(L_GameData.A("intelligence")) * 6.0)) + (J.n(L_GameData.A("will")) * 3.0)), J.fcall(L_GameData.G, ["mana"]))) * (1.0 + J.div(J.n(L_GameFaithStory.xb("manap")), 100.0))) * (1.0 + (J.n(L_GamePhasesTown.B_ALT_MANA) * J.n(L_GamePhasesTown.bl("altar"))))) * J.n(L_GameTown2.manaK())))

static func pAtk():
	return J.m_round(J.add(J.add(J.add((3.0 + (J.n(L_GameData.A("strength")) * 2.2)), J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")), J.fcall(L_GameData.G, ["atk"])), cmdAtk()))

static func pSiph():
	return J.m_round(J.add(J.add(J.add((6.0 + (J.n(L_GameData.A("intelligence")) * 2.8)), J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")), J.fcall(L_GameData.G, ["siph"])), cmdSiph()))

static func pWard():
	return J.m_round((((J.n(J.add(((10.0 + (J.n(L_GameData.A("intelligence")) * 3.0)) + (J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")) * 1.5)), J.fcall(L_GameData.G, ["ward"]))) * J.n((L_GameFaithStory.MARROW if J.t(L_GameFaithStory.hasMod("bonearmor", "b")) else 1.0))) * J.n(L_GamePhyl.formWardK())) * J.n(L_GameResearch.rsWard())))

static func strCrit():
	return J.m_min_v([STR_CRIT_CAP, (J.m_max_v([0.0, L_GameData.A("strength")]) * J.n(STR_CRIT))])

static func strPen():
	return J.div(J.m_min_v([STR_PEN_CAP, J.m_floor(J.div(J.m_max_v([0.0, L_GameData.A("strength")]), J.n(STR_PEN)))]), 100.0)

static func conDr():
	return J.m_min_v([CON_DR_CAP, (J.m_max_v([0.0, L_GameData.A("constitution")]) * J.n(CON_DR))])

static func conHeal():
	return J.m_min_v([CON_HEAL_CAP, (J.m_max_v([0.0, L_GameData.A("constitution")]) * J.n(CON_HEAL))])

static func intSkill():
	return (J.m_max_v([0.0, L_GameData.A("intelligence")]) * J.n(INT_SKILL))

static func conMinion():
	return (J.m_max_v([0.0, L_GameData.A("constitution")]) * J.n(CON_MINION))

static func cmdPow(army = null):
	var _f1 = func(m = null):
		return ((not J.t((m.get("wall") if m is Dictionary else J.g(m, "wall")))) if J.t((not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall"))))) else (not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))))
	var _f2 = func(x = null, y = null):
		return (J.n(((y.get("atk") if y is Dictionary else J.g(y, "atk")) if J.t((y.get("atk") if y is Dictionary else J.g(y, "atk"))) else 0.0)) - J.n(((x.get("atk") if x is Dictionary else J.g(x, "atk")) if J.t((x.get("atk") if x is Dictionary else J.g(x, "atk"))) else 0.0)))
	var a = J.mc_slice(J.mc_sort(J.mc_slice(J.mc_filter(((army if (army is Array or army is Dictionary or (army and army == army)) else (L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) if J.t((army if (army is Array or army is Dictionary or (army and army == army)) else (L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))) else []), _f1)), _f2), 0.0, CMD_TOP)
	var _f3 = func(k = null):
		var _f4 = func(t = null, m_1 = null):
			return J.add(t, (J.gi(m_1, k) if J.is_finite_(J.gi(m_1, k)) else 0.0))
		return J.mc_reduce(a, _f4, 0.0)
	var sum = _f3
	return {"a": J.m_round(J.div(J.n(J.fcall(sum, ["atk"])), J.n(CMD_TOP))), "h": J.m_round(J.div(J.n(J.fcall(sum, ["maxHp"])), J.n(CMD_TOP)))}

static func cmd():
	var c = (J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "cmd") if J.t(((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)) else ((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S))
	return (c if (((((c is Array or c is Dictionary or (c and c == c)) and J.ge((c.get("a") if c is Dictionary else J.g(c, "a")), 0.0)) and J.ge((c.get("h") if c is Dictionary else J.g(c, "h")), 0.0)) and J.is_finite_((c.get("a") if c is Dictionary else J.g(c, "a")))) and J.is_finite_((c.get("h") if c is Dictionary else J.g(c, "h")))) else {"a": 0.0, "h": 0.0})

static func cmdAtk():
	return J.m_round(J.div(((J.n(J.g(cmd(), "a")) * J.m_max_v([0.0, L_GameData.A("strength")])) * J.n(CMD_STR)), 100.0))

static func cmdSiph():
	return J.m_round(J.div(((J.n(J.g(cmd(), "a")) * J.m_max_v([0.0, L_GameData.A("intelligence")])) * J.n(CMD_INT)), 100.0))

static func cmdHp():
	return J.m_round(J.div(((J.n(J.g(cmd(), "h")) * J.m_max_v([0.0, L_GameData.A("constitution")])) * J.n(CMD_CON)), 100.0))

static func cmdSync():
	var P_ = ((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)
	if not (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)):
		return null
	if P_ is Dictionary: P_["cmd"] = cmdPow()
	else: J.sk(P_, "cmd", cmdPow())
	if P_ is Dictionary: P_["hp"] = J.m_min_v([(P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), pMax()])
	else: J.sk(P_, "hp", J.m_min_v([(P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), pMax()]))

static func statMinion():
	return ((J.m_max_v([0.0, L_GameData.A("strength")]) * J.n(STR_MINION)) + (J.m_max_v([0.0, L_GameData.A("intelligence")]) * J.n(INT_MINION)))

static func skMul():
	return ((((1.0 + J.div(J.n(intSkill()), 100.0)) * J.n((L_GameGateRules.hexK((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))) if J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) else 1.0))) * J.n(L_GameScars.scarSkK())) * J.n(L_GameResearch.rsSkill()))

static func pDr():
	return J.m_min_v([DR_CAP, J.add(L_GameFaithStory.xb("drp"), conDr())])

static func critChance():
	return J.add(J.add((0.1 + J.div(J.n(J.add(J.add(J.fcall(L_GameData.G, ["crit"]), strCrit()), (L_GameFaithStory.RENDING if J.t(L_GameFaithStory.hasMod("edge", "a")) else 0.0))), 100.0)), L_GameRift.sigCrit()), L_GameValley.mistCrit())

static func slots():
	return J.m_min_v([J.add(J.add(ARMY_CAP, L_GamePhasesTown.bl("crypt")), L_GameTown2.cryptSlot()), J.add(J.add(J.add(J.add(((1.0 + J.m_floor(J.div((J.n(L_GameData.A("will")) * 2.0), 5.0))) + J.m_floor(J.div(J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")), 4.0))), J.fcall(L_GameData.G, ["slot"])), L_GamePhasesTown.bl("crypt")), L_GameTown2.cryptSlot()), L_GameScars.scarSlot())])

static func pRankI():
	var l = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")
	return (0.0 if J.lt(l, 4.0) else (1.0 if J.lt(l, 8.0) else (2.0 if J.lt(l, 12.0) else (3.0 if J.lt(l, 17.0) else (4.0 if J.lt(l, 23.0) else 5.0)))))

static func mobStats(rankI = null, lvl = null, hf = null, af = null, boss = null, elite = null):
	var R = J.gi(L_GameData.RK, rankI)
	var hp = (((((14.0 * J.n((R.get("hp") if R is Dictionary else J.g(R, "hp")))) * J.n(hf)) * J.n((L_GameData.DIFF.get("hp") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "hp")))) * J.n(J.gi((L_GameData.DIFF.get("gate") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "gate")), rankI))) * (1.0 + (J.n(L_GameData.LV_HP) * (J.n(lvl) - 1.0))))
	var atk = (((((3.2 * J.n((R.get("atk") if R is Dictionary else J.g(R, "atk")))) * J.n(af)) * J.n((L_GameData.DIFF.get("atk") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "atk")))) * J.n(J.gi((L_GameData.DIFF.get("gate") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "gate")), rankI))) * (1.0 + (J.n(L_GameData.LV_ATK) * (J.n(lvl) - 1.0))))
	if (boss is Array or boss is Dictionary or (boss and boss == boss)):
		hp = (J.n(hp) * 3.2)
		atk = (J.n(atk) * 1.4)
		pass
	if (elite is Array or elite is Dictionary or (elite and elite == elite)):
		hp = (J.n(hp) * 1.5)
		atk = (J.n(atk) * 1.3)
		pass
	return {"hp": J.m_round(hp), "atk": J.m_max_v([1.0, J.m_round(atk)])}

static func gearBonus(m = null):
	var o = {"atk": 0.0, "hp": 0.0, "mpow": 0.0}
	if not J.t((m.get("eq") if m is Dictionary else J.g(m, "eq"))):
		return o
	for sl in J.iter(L_GameData.GEAR_SLOTS):
		var it = J.gi((m.get("eq") if m is Dictionary else J.g(m, "eq")), sl)
		if (not (it is Array or it is Dictionary or (it and it == it)) or not J.t(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))))):
			continue
			pass
		var t = L_GameData.itStats(it)
		var _o1 = o
		var _t2 = J.add((_o1.get("atk") if _o1 is Dictionary else J.g(_o1, "atk")), J.add(J.add(J.add(J.add(((t.get("atk") if t is Dictionary else J.g(t, "atk")) if J.t((t.get("atk") if t is Dictionary else J.g(t, "atk"))) else 0.0), (2.0 * J.n(((t.get("strength") if t is Dictionary else J.g(t, "strength")) if J.t((t.get("strength") if t is Dictionary else J.g(t, "strength"))) else 0.0)))), (0.5 * J.n(((t.get("crit") if t is Dictionary else J.g(t, "crit")) if J.t((t.get("crit") if t is Dictionary else J.g(t, "crit"))) else 0.0)))), (0.4 * J.n(((t.get("siph") if t is Dictionary else J.g(t, "siph")) if J.t((t.get("siph") if t is Dictionary else J.g(t, "siph"))) else 0.0)))), (0.5 * J.n(((t.get("intelligence") if t is Dictionary else J.g(t, "intelligence")) if J.t((t.get("intelligence") if t is Dictionary else J.g(t, "intelligence"))) else 0.0)))))
		if _o1 is Dictionary: _o1["atk"] = _t2
		else: J.sk(_o1, "atk", _t2)
		var _o3 = o
		var _t4 = J.add((_o3.get("hp") if _o3 is Dictionary else J.g(_o3, "hp")), J.add(J.add(J.add(J.add(((t.get("hp") if t is Dictionary else J.g(t, "hp")) if J.t((t.get("hp") if t is Dictionary else J.g(t, "hp"))) else 0.0), (8.0 * J.n(((t.get("constitution") if t is Dictionary else J.g(t, "constitution")) if J.t((t.get("constitution") if t is Dictionary else J.g(t, "constitution"))) else 0.0)))), (2.5 * J.n(((t.get("ward") if t is Dictionary else J.g(t, "ward")) if J.t((t.get("ward") if t is Dictionary else J.g(t, "ward"))) else 0.0)))), (0.25 * J.n(((t.get("mana") if t is Dictionary else J.g(t, "mana")) if J.t((t.get("mana") if t is Dictionary else J.g(t, "mana"))) else 0.0)))), (4.0 * J.n(((t.get("will") if t is Dictionary else J.g(t, "will")) if J.t((t.get("will") if t is Dictionary else J.g(t, "will"))) else 0.0)))))
		if _o3 is Dictionary: _o3["hp"] = _t4
		else: J.sk(_o3, "hp", _t4)
		var _o5 = o
		var _t6 = J.add((_o5.get("mpow") if _o5 is Dictionary else J.g(_o5, "mpow")), ((t.get("mpow") if t is Dictionary else J.g(t, "mpow")) if J.t((t.get("mpow") if t is Dictionary else J.g(t, "mpow"))) else 0.0))
		if _o5 is Dictionary: _o5["mpow"] = _t6
		else: J.sk(_o5, "mpow", _t6)
		pass
	if o is Dictionary: o["atk"] = J.m_round((o.get("atk") if o is Dictionary else J.g(o, "atk")))
	else: J.sk(o, "atk", J.m_round((o.get("atk") if o is Dictionary else J.g(o, "atk"))))
	if o is Dictionary: o["hp"] = J.m_round((o.get("hp") if o is Dictionary else J.g(o, "hp")))
	else: J.sk(o, "hp", J.m_round((o.get("hp") if o is Dictionary else J.g(o, "hp"))))
	return o

static func syncMinion(m = null):
	var s = L_GameData.minionBase(m)
	var gg = gearBonus(m)
	var b = ((1.0 + (0.02 * J.n(hv("will")))) * (1.0 + J.div(J.n(J.add(J.add(hv("mpow"), (gg.get("mpow") if gg is Dictionary else J.g(gg, "mpow"))), (6.0 * J.n(hv("gravepact"))))), 100.0)))
	var nh = J.m_round((((((((J.n(J.add(((J.n((s.get("hp") if s is Dictionary else J.g(s, "hp"))) * J.n(b)) * J.n(L_GameSkillsMarket.stageMul(m, "hp"))), (gg.get("hp") if gg is Dictionary else J.g(gg, "hp")))) * (1.25 if J.t(L_GameSkillsMarket.hasTrait(m, "thick")) else 1.0)) * J.n((J.add(1.0, L_GameGateRules.UNMARRED_K) if J.t(L_GameSkillsMarket.hasTrait(m, "unmarred")) else 1.0))) * J.n((L_GameGateRules.STITCH_MAX if J.t(L_GameSkillsMarket.hasTrait(m, "stitched")) else 1.0))) * J.n(L_GamePhasesTown.siegeHpMul(m))) * J.n((J.add(1.0, L_GamePhasesTown.MEM_HP) if J.t(hv("remembered")) else 1.0))) * (1.0 + J.div(J.n(hv("con")), 100.0))) * J.n(L_GameFaithStory.extraMul(m, "hp")) * J.n(hv("bone"))))
	var na = J.m_round(((((J.n(J.add(((J.n((s.get("atk") if s is Dictionary else J.g(s, "atk"))) * J.n(b)) * J.n(L_GameSkillsMarket.stageMul(m, "atk"))), (gg.get("atk") if gg is Dictionary else J.g(gg, "atk")))) * (1.2 if J.t(L_GameSkillsMarket.hasTrait(m, "vicious")) else 1.0)) * J.n((J.add(1.0, L_GameGateRules.UNMARRED_K) if J.t(L_GameSkillsMarket.hasTrait(m, "unmarred")) else 1.0))) * (1.0 + J.div(J.n(hv("stat")), 100.0))) * J.n(L_GameFaithStory.extraMul(m, "atk"))))
	if (((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")) != null) and J.gt(nh, (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")))):
		var _o1 = m
		var _t2 = J.add((_o1.get("hp") if _o1 is Dictionary else J.g(_o1, "hp")), (J.n(nh) - J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")))))
		if _o1 is Dictionary: _o1["hp"] = _t2
		else: J.sk(_o1, "hp", _t2)
		pass
	if m is Dictionary: m["maxHp"] = nh
	else: J.sk(m, "maxHp", nh)
	if m is Dictionary: m["atk"] = na
	else: J.sk(m, "atk", na)
	if m is Dictionary: m["hp"] = J.m_min_v([(m.get("hp") if m is Dictionary else J.g(m, "hp")), (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))])
	else: J.sk(m, "hp", J.m_min_v([(m.get("hp") if m is Dictionary else J.g(m, "hp")), (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))]))

# R108: what every minion's numbers share (the hero's will, power and constitution, the Ledger's and the town's army
# bonuses) is worked out once per syncArmy instead of once per minion: syncing a minion changes only that minion, and
# none of these reads a minion's own numbers. Outside syncArmy, hv() asks each time.
static var army_memo = null

static func hv(key: String) -> Variant:
	if army_memo != null and army_memo.has(key): return army_memo[key]
	var v = null
	match key:
		"will": v = L_GameData.A("will")
		"mpow": v = J.fcall(L_GameData.G, ["mpow"])
		"gravepact": v = L_GameData.sk("gravepact")
		"bone": v = 1.0 + (L_GameMakes.BONE_HP / 100.0 * J.n(L_GameData.sk("bonearmor")) if L_GameMakes.ON else 0.0)
		"remembered": v = L_GamePhasesTown.remembered()
		"con": v = conMinion()
		"stat": v = statMinion()
		"head": v = L_GamePhasesTown.headBonus()
		"fallen": v = L_GameAbbey.fallenK()
		"insc": v = L_GameCollection.inscArmy()
		"ascHp": v = L_GameAsc.ascArmyHp()
		"maus": v = L_GameFaithStory.mausN()
		"chain": v = L_GameAbbey.chainK()
		"book": v = L_GameRivalArc.rivalBook()
		"choir": v = L_GamePantheon.choirK()
		"night": v = L_GamePantheon.nightK()
		"form": v = L_GamePhyl.formArmyK()
		_: push_error("hv: no " + key)
	if army_memo != null: army_memo[key] = v
	return v

static func syncArmy():
	var outer = army_memo
	army_memo = {}
	_sync_all()
	army_memo = outer

static func _sync_all():
	J.mc_forEach((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), J.fv(syncMinion))
	J.mc_forEach(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), J.fv(syncMinion))
	J.mc_forEach(((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")) if J.t((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))) else []), J.fv(syncMinion))
	J.mc_forEach(((L_GameData.S.get("broken") if L_GameData.S is Dictionary else J.g(L_GameData.S, "broken")) if J.t((L_GameData.S.get("broken") if L_GameData.S is Dictionary else J.g(L_GameData.S, "broken"))) else []), J.fv(syncMinion))

static func moment(t = null, c = null, k = null):
	J.mc_push(MOMENTS, ({"t": t, "c": (c if (c is Array or c is Dictionary or (c and c == c)) else "ok"), "k": k} if (k is Array or k is Dictionary or (k and k == k)) else {"t": t, "c": (c if (c is Array or c is Dictionary or (c and c == c)) else "ok")}))
	if ((float(MOMENTS.size()) if MOMENTS is Array else J.length_(MOMENTS)) > 3.0):
		J.mc_shift(MOMENTS)
		pass

static func notify(m = null, c = null):
	J.mc_unshift((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), {"m": m, "c": (c if (c is Array or c is Dictionary or (c and c == c)) else "info")})
	J.set_len((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), J.m_min_v([J.length_((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices"))), 6.0]))
	if (L_GameBoard.DAWN is Array or L_GameBoard.DAWN is Dictionary or (L_GameBoard.DAWN and L_GameBoard.DAWN == L_GameBoard.DAWN)):
		J.mc_push((L_GameBoard.DAWN.get("list") if L_GameBoard.DAWN is Dictionary else J.g(L_GameBoard.DAWN, "list")), {"s": (L_GameBoard.DAWN.get("sys") if L_GameBoard.DAWN is Dictionary else J.g(L_GameBoard.DAWN, "sys")), "m": m, "c": (c if (c is Array or c is Dictionary or (c and c == c)) else "info")})
		pass

static func freshState():
	var _f1 = func(k = null):
		return [k, 0.0]
	return {"v": 2.0, "day": 1.0, "watches": L_GameData.WATCHES, "uid": 0.0, "mode": "town", "run": null, "notices": [], "runs": 0.0, "kills": {}, "tower": {"best": 0.0, "got": {}}, "inv": [], "equip": {"weapon": null, "armor": null, "relic": null}, "player": {"id": "p", "name": "You", "lvl": 1.0, "xp": 0.0, "pts": 3.0, "hp": 0.0, "mana": 0.0, "shield": 0.0, "stats": {"strength": 4.0, "constitution": 4.0, "intelligence": 4.0, "will": 4.0}, "sp": 0.0, "skills": {}, "skMod": {}, "cmd": {"a": 0.0, "h": 0.0}}, "army": [], "quest": {"kills": 0.0, "rooms": 0.0, "clears": 0.0, "claimed": false}, "gold": 0.0, "trophies": {}, "belt": {"hp": 0.0, "mp": 0.0}, "stash": {}, "prep": {}, "comm": null, "bm": null, "spec": {}, "embalm": [], "dread": L_GameDread.DREAD_START, "orders": null, "unpaid": {}, "shop": null, "bagLv": 0.0, "salts": 0.0, "tips": {}, "ngp": 0.0, "firstRaise": 1.0, "mod": null, "hist": [], "story": {}, "life": J.call_static("Object", "fromEntries", [J.mc_map(L_GameGateRules.LIFE_KEYS, _f1)]), "build": {}, "dust": 0.0, "bounty": null, "heat": {}, "heatMax": {}, "raids": [], "raidOrders": [], "raidLog": [], "abbey": L_GameAbbey.abbeyFix(null), "inscriptions": [], "endHist": [], "ending": null, "lastPage": 0.0, "cycle": null, "rift": {"best": 0.0}, "siege": {"next": 0.0, "pending": false, "dmg": null, "warned": 0.0}, "reserve": [], "waiting": [], "memorial": [], "honor": null, "loadouts": [{"n": "", "s": null}, {"n": "", "s": null}, {"n": "", "s": null}], "rival": L_GameRivalTrials.rivalDef(), "trials": L_GameRivalTrials.trialDef(), "pacts": [], "ally": null}

static func newGame():
	L_GameData.S = freshState()
	if OPEN_HELP is Dictionary: OPEN_HELP["on"] = true
	else: J.sk(OPEN_HELP, "on", true)
	if (L_GameWx.WX_ON is Array or L_GameWx.WX_ON is Dictionary or (L_GameWx.WX_ON and L_GameWx.WX_ON == L_GameWx.WX_ON)):
		if L_GameData.S is Dictionary: L_GameData.S["wxs"] = J.m_floor((J.m_random() * 2147483647.0))
		else: J.sk(L_GameData.S, "wxs", J.m_floor((J.m_random() * 2147483647.0)))
		pass
	J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", pMax())
	J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", pMana())
	notify("The Ledger is open. Spend your 3 points, then enter the Rat Warren. Raise what you kill.")
	L_GameFaithStory.unlockStory("intro")

static func canNGP():
	return (not not ((J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"))) and J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), 5.0))))

static func ownedUniques():
	var _f1 = func(it = null):
		return (J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "uq") if J.t((J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))) if (it is Array or it is Dictionary or (it and it == it)) else it)) else (J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))) if (it is Array or it is Dictionary or (it and it == it)) else it))
	var _f2 = func(it_1 = null):
		return (it_1.get("id") if it_1 is Dictionary else J.g(it_1, "id"))
	return J.concat_all([J.to_array(J.new_obj("Set", [J.mc_map(J.mc_filter(J.mc_concat((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), J.call_static("Object", "values", [(L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip"))])), _f1), _f2)]))])

static func startNGP(carry = null, pacts = null, rule = null, carries = null):
	if ((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or not J.t(canNGP())):
		return false
	if J.eq(L_GamePantheon.faithOf(), "dis"):
		tally("godless")
		pass
	var oldP = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var own = ownedUniques()
	var _f1 = func(it = null):
		return (J.eq((it.get("id") if it is Dictionary else J.g(it, "id")), carry) if (it is Array or it is Dictionary or (it and it == it)) else it)
	var _f2 = func(it_1 = null):
		return J.bor((it_1.get("aw") if it_1 is Dictionary else J.g(it_1, "aw")), 0.0)
	var carryAw = (J.m_max_v(J.concat_all([[0.0], J.to_array(J.mc_map(J.mc_filter(J.mc_concat((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), J.call_static("Object", "values", [(L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip"))])), _f1), _f2))])) if (carry is Array or carry is Dictionary or (carry and carry == carry)) else 0.0)
	var keep = {"ti": (L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "kills": (L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "tips": (L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")), "life": (L_GameData.S.get("life") if L_GameData.S is Dictionary else J.g(L_GameData.S, "life")), "story": ((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")) if J.t((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story"))) else {}), "rec": ((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")) if J.t((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec"))) else {}), "pages": ((L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages")) if J.t((L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages"))) else 0.0), "rift": ((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")) if J.t((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift"))) else {"best": 0.0}), "memorial": ((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else []), "rival": L_GameRivalTrials.rivalNgp((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))), "trials": J.call_static("Object", "assign", [L_GameRivalTrials.trialDef(), ((L_GameData.S.get("trials") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trials")) if J.t((L_GameData.S.get("trials") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trials"))) else {}), {"cur": null, "day": 0.0}]), "ngp": J.add(((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")) if J.t((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))) else 0.0), 1.0), "pacts": L_GameProgression.cleanPacts(pacts), "ally": ((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")) if J.t((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally"))) else null)}
	if J.t((L_GameData.S.get("iron") if L_GameData.S is Dictionary else J.g(L_GameData.S, "iron"))):
		if keep is Dictionary: keep["iron"] = true
		else: J.sk(keep, "iron", true)
		if keep is Dictionary: keep["ironDeaths"] = J.bor((L_GameData.S.get("ironDeaths") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ironDeaths")), 0.0)
		else: J.sk(keep, "ironDeaths", J.bor((L_GameData.S.get("ironDeaths") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ironDeaths")), 0.0))
		pass
	if J.t((L_GameData.S.get("custom") if L_GameData.S is Dictionary else J.g(L_GameData.S, "custom"))):
		if keep is Dictionary: keep["custom"] = (L_GameData.S.get("custom") if L_GameData.S is Dictionary else J.g(L_GameData.S, "custom"))
		else: J.sk(keep, "custom", (L_GameData.S.get("custom") if L_GameData.S is Dictionary else J.g(L_GameData.S, "custom")))
		pass
	if J.t((L_GameData.S.get("code") if L_GameData.S is Dictionary else J.g(L_GameData.S, "code"))):
		if keep is Dictionary: keep["code"] = (L_GameData.S.get("code") if L_GameData.S is Dictionary else J.g(L_GameData.S, "code"))
		else: J.sk(keep, "code", (L_GameData.S.get("code") if L_GameData.S is Dictionary else J.g(L_GameData.S, "code")))
		pass
	if J.t((L_GameData.S.get("insc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "insc"))):
		if keep is Dictionary: keep["insc"] = (L_GameData.S.get("insc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "insc"))
		else: J.sk(keep, "insc", (L_GameData.S.get("insc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "insc")))
		pass
	if J.t((L_GameData.S.get("coll") if L_GameData.S is Dictionary else J.g(L_GameData.S, "coll"))):
		if keep is Dictionary: keep["coll"] = (L_GameData.S.get("coll") if L_GameData.S is Dictionary else J.g(L_GameData.S, "coll"))
		else: J.sk(keep, "coll", (L_GameData.S.get("coll") if L_GameData.S is Dictionary else J.g(L_GameData.S, "coll")))
		pass
	if J.t((L_GameData.S.get("cos") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cos"))):
		if keep is Dictionary: keep["cos"] = (L_GameData.S.get("cos") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cos"))
		else: J.sk(keep, "cos", (L_GameData.S.get("cos") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cos")))
		pass
	L_GameAbbey.ngpEnding(keep)
	L_GameAsc.ascStart(keep, rule, carries)
	var heir = L_GameAppr.heirTake()
	L_GameResearch.rsKeep(keep)
	newGame()
	J.call_static("Object", "assign", [L_GameData.S, keep])
	J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {})
	L_GameAbbey.ngpEndingStart()
	L_GameAsc.ascBegin()
	L_GamePhyl.phylNgp(oldP)
	L_GameAppr.heirStart(heir)
	if L_GameData.S is Dictionary: L_GameData.S["watches"] = (J.n(L_GameData.WATCHES) - J.n(L_GameProgression.pactWatch()))
	else: J.sk(L_GameData.S, "watches", (J.n(L_GameData.WATCHES) - J.n(L_GameProgression.pactWatch())))
	if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
	else: J.sk(L_GameData.S, "notices", [])
	if ((carry is Array or carry is Dictionary or (carry and carry == carry)) and J.mc_includes(own, carry)):
		var it_2 = L_GameRuns.addItem(carry, null)
		if ((it_2 is Array or it_2 is Dictionary or (it_2 and it_2 == it_2)) and (carryAw is Array or carryAw is Dictionary or (carryAw and carryAw == carryAw))):
			if it_2 is Dictionary: it_2["aw"] = carryAw
			else: J.sk(it_2, "aw", carryAw)
			pass
		pass
	L_GameFaithStory.unlockStory("ngp")
	notify(((((((("New Game+ " + J.s((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")))) + " begins. Foes have ") + J.s(J.m_round(((J.n(L_GameData.NGP_FOE) * J.n((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")))) * 100.0)))) + "% more HP and attack, and pay ") + J.s(J.m_round(((J.n(L_GameData.NGP_REWARD) * J.n((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")))) * 100.0)))) + "% more XP and gold.") + J.s(L_GameData.ngpShareTxt()) + (((" " + J.s(J.g(J.gi(L_GameData.ITEM, carry), "name"))) + " is in your bag.") if ((carry is Array or carry is Dictionary or (carry and carry == carry)) and J.mc_includes(own, carry)) else "")), "ok")
	return true

static func snapshot():
	if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"):
		return L_GameData.S
	var c = J.json_clone(L_GameData.S)   # JSON.parse(JSON.stringify(S)), without the text (R54)
	if (J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "siege"))):
		L_GameGateRules.recordRun(c, (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), L_GameGateRules.runResult((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))))
		pass
	var _f1 = func(m = null):
		return (m.get("wall") if m is Dictionary else J.g(m, "wall"))
	var w = J.mc_filter((c.get("army") if c is Dictionary else J.g(c, "army")), _f1)
	var _f2 = func(m_1 = null):
		return ((not J.t((m_1.get("wall") if m_1 is Dictionary else J.g(m_1, "wall")))) if J.t((not J.t((m_1.get("thrall") if m_1 is Dictionary else J.g(m_1, "thrall"))))) else (not J.t((m_1.get("thrall") if m_1 is Dictionary else J.g(m_1, "thrall")))))
	if c is Dictionary: c["army"] = J.mc_filter((c.get("army") if c is Dictionary else J.g(c, "army")), _f2)
	else: J.sk(c, "army", J.mc_filter((c.get("army") if c is Dictionary else J.g(c, "army")), _f2))
	L_GamePhasesTown.wallHome(c, w)
	if c is Dictionary: c["mode"] = "town"
	else: J.sk(c, "mode", "town")
	if c is Dictionary: c["run"] = null
	else: J.sk(c, "run", null)
	J.sk((c.get("player") if c is Dictionary else J.g(c, "player")), "hp", pMax())
	J.sk((c.get("player") if c is Dictionary else J.g(c, "player")), "mana", pMana())
	J.sk((c.get("player") if c is Dictionary else J.g(c, "player")), "shield", 0.0)
	J.del((c.get("player") if c is Dictionary else J.g(c, "player")), "dots")
	J.del((c.get("player") if c is Dictionary else J.g(c, "player")), "st")
	var _f3 = func(m_2 = null):
		if m_2 is Dictionary: m_2["hp"] = (m_2.get("maxHp") if m_2 is Dictionary else J.g(m_2, "maxHp"))
		else: J.sk(m_2, "hp", (m_2.get("maxHp") if m_2 is Dictionary else J.g(m_2, "maxHp")))
		J.del(m_2, "dots")
		J.del(m_2, "st")
	J.mc_forEach((c.get("army") if c is Dictionary else J.g(c, "army")), _f3)
	return c

# save(): the save, written to the (in-memory) localStorage and measured. Rewritten as plain GDScript in R54 (the hottest
# part of a press): one snapshot and one JSON text per save. The text is made with savedAt 0, so an unchanged game is
# seen without writing; a changed one gets the time put into that same text instead of a second snapshot.
static func save__f():
	if J.t(TAB.get("blocked")):
		return null
	var S_: Dictionary = L_GameData.S
	var t = S_.get("savedAt")
	S_["savedAt"] = 0.0
	var j: String = J.json_stringify(snapshot())
	if j == TAB.get("last") and J.eq(J.call_static("localStorage", "getItem", [L_GameData.SAVE_KEY]), TAB.get("out")):
		S_["savedAt"] = t
		return null
	var now = J.call_static("Date", "now", [])
	S_["savedAt"] = now
	var out: String
	var at := j.find("\"savedAt\":0")
	var tail := at + 11
	if at >= 0 and j.find("\"savedAt\":", at + 1) < 0 and tail < j.length() and (j[tail] == "," or j[tail] == "}"):
		out = j.substr(0, at) + "\"savedAt\":" + J.num_s(J.n(now)) + j.substr(tail)
	else:
		out = J.json_stringify(snapshot())
	TAB["size"] = float(out.length())
	var xs = J.exc_save()
	J.call_static("localStorage", "setItem", [L_GameData.SAVE_KEY, out])
	if J.exc != null:
		J.exc_take()
		J.exc_restore(xs)
		TAB["full"] = true
		L_GamePlaylog.plogTick()
		return null
	J.exc_restore(xs)
	TAB["full"] = false
	TAB["last"] = j
	TAB["out"] = out
	dayBackup(out)
	L_GamePlaylog.plogTick()

static func bakKey(i = null):
	return ((J.s(L_GameData.SAVE_KEY) + "-bak") + J.s(i))

static func bakRead(i = null):
	var _xs1 = J.exc_save()
	var r = J.call_static("localStorage", "getItem", [bakKey(i)])
	pass
	if J.exc == null:
		if not (r is Array or r is Dictionary or (r and r == r)):
			return null
		pass
		if J.exc == null:
			var g = J.call_static("JSON", "parse", [r])
			pass
			if J.exc == null:
				return (g if ((g is Array or g is Dictionary or (g and g == g)) and J.t(validSave((g.get("data") if g is Dictionary else J.g(g, "data"))))) else null)
	if J.exc != null:
		var _e = J.exc_take()
		return null
	J.exc_restore(_xs1)

static func dayBackup(out = null):
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return null
	if ((TAB.get("bakDay") if TAB is Dictionary else J.g(TAB, "bakDay")) == null):
		var b = bakRead(1.0)
		if TAB is Dictionary: TAB["bakDay"] = ((b.get("day") if b is Dictionary else J.g(b, "day")) if (b is Array or b is Dictionary or (b and b == b)) else (-1.0))
		else: J.sk(TAB, "bakDay", ((b.get("day") if b is Dictionary else J.g(b, "day")) if (b is Array or b is Dictionary or (b and b == b)) else (-1.0)))
		pass
	if J.eq((TAB.get("bakDay") if TAB is Dictionary else J.g(TAB, "bakDay")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))):
		return null
	var _xs1 = J.exc_save()
	var i = BAK_N
	var _first2 = true
	while true:
		if not _first2:
			i = J.n(i) + -1.0
			pass
		_first2 = false
		if not (J.gt(i, 1.0)):
			break
		var r = J.call_static("localStorage", "getItem", [bakKey((J.n(i) - 1.0))])
		if (r is Array or r is Dictionary or (r and r == r)):
			J.call_static("localStorage", "setItem", [bakKey(i), r])
			pass
		pass
	pass
	if J.exc == null:
		J.call_static("localStorage", "setItem", [bakKey(1.0), J.call_static("JSON", "stringify", [{"t": J.call_static("Date", "now", []), "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "data": J.call_static("JSON", "parse", [out])}])])
		pass
		if J.exc == null:
			if TAB is Dictionary: TAB["bakDay"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			else: J.sk(TAB, "bakDay", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			pass
	if J.exc != null:
		var _e = J.exc_take()
		pass
	J.exc_restore(_xs1)

static func bakLoad(i = null):
	var g = bakRead(i)
	return (adoptSave((g.get("data") if g is Dictionary else J.g(g, "data"))) if (g is Array or g is Dictionary or (g and g == g)) else false)

static func slotKey(i = null):
	return ((J.s(L_GameData.SAVE_KEY) + "-slot") + J.s(i))

static func fin(v = null):
	return (J.is_finite_(v) if J.t(J.eq(J.typeof_(v), "number")) else J.eq(J.typeof_(v), "number"))

static func num(v = null, def = null):
	return (v if J.t(fin(v)) else def)

static func normalizeSave(src = null):
	if (((not (src is Array or src is Dictionary or (src and src == src)) or (not J.eq(J.typeof_(src), "object"))) or not J.t((src.get("player") if src is Dictionary else J.g(src, "player")))) or (not J.eq(J.typeof_((src.get("player") if src is Dictionary else J.g(src, "player"))), "object"))):
		return null
	var g = [null]
	var _xs1 = J.exc_save()
	g[0] = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [src])])
	pass
	if J.exc != null:
		var _e = J.exc_take()
		return null
	J.exc_restore(_xs1)
	if J.eq(J.g(g[0], "v"), 1.0):
		var st = (J.g(J.g(g[0], "player"), "stats") if J.t(J.g(J.g(g[0], "player"), "stats")) else {})
		var ren = {"might": "strength", "vigor": "constitution", "intellect": "intelligence"}
		for o in J.keys(ren):
			if J.has_key(st, o):
				J.si(st, J.gi(ren, o), J.gi(st, o))
				J.del(st, o)
				pass
			pass
		J.sk(J.g(g[0], "player"), "stats", st)
		J.sk(g[0], "v", 2.0)
		pass
	if (((not J.eq(J.g(g[0], "v"), 2.0)) or (not J.eq(J.typeof_(J.g(J.g(g[0], "player"), "lvl")), "number"))) or not J.ge(J.g(J.g(g[0], "player"), "lvl"), 1.0)):
		return null
	var d = freshState()
	var _f2 = func(v = null):
		return ((not J.call_static("Array", "isArray", [v])) if J.t((J.eq(J.typeof_(v), "object") if (v is Array or v is Dictionary or (v and v == v)) else v)) else (J.eq(J.typeof_(v), "object") if (v is Array or v is Dictionary or (v and v == v)) else v))
	var obj = _f2
	var hadSp = J.eq(J.typeof_(J.g(J.g(g[0], "player"), "sp")), "number")
	var hadCmd = J.fcall(obj, [J.g(J.g(g[0], "player"), "cmd")])
	var _t3 = J.call_static("Object", "assign", [{}, (d.get("player") if d is Dictionary else J.g(d, "player")), J.g(g[0], "player")])
	J.sk(g[0], "player", _t3)
	var P_ = _t3
	if P_ is Dictionary: P_["stats"] = J.call_static("Object", "assign", [{}, J.g((d.get("player") if d is Dictionary else J.g(d, "player")), "stats"), ((P_.get("stats") if P_ is Dictionary else J.g(P_, "stats")) if J.t(J.fcall(obj, [(P_.get("stats") if P_ is Dictionary else J.g(P_, "stats"))])) else {})])
	else: J.sk(P_, "stats", J.call_static("Object", "assign", [{}, J.g((d.get("player") if d is Dictionary else J.g(d, "player")), "stats"), ((P_.get("stats") if P_ is Dictionary else J.g(P_, "stats")) if J.t(J.fcall(obj, [(P_.get("stats") if P_ is Dictionary else J.g(P_, "stats"))])) else {})]))
	for k in J.keys(J.g((d.get("player") if d is Dictionary else J.g(d, "player")), "stats")):
		J.si((P_.get("stats") if P_ is Dictionary else J.g(P_, "stats")), k, num(J.gi((P_.get("stats") if P_ is Dictionary else J.g(P_, "stats")), k), J.gi(J.g((d.get("player") if d is Dictionary else J.g(d, "player")), "stats"), k)))
		pass
	if P_ is Dictionary: P_["lvl"] = J.m_floor((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl")))
	else: J.sk(P_, "lvl", J.m_floor((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl"))))
	if P_ is Dictionary: P_["xp"] = num((P_.get("xp") if P_ is Dictionary else J.g(P_, "xp")), 0.0)
	else: J.sk(P_, "xp", num((P_.get("xp") if P_ is Dictionary else J.g(P_, "xp")), 0.0))
	if P_ is Dictionary: P_["pts"] = num((P_.get("pts") if P_ is Dictionary else J.g(P_, "pts")), 0.0)
	else: J.sk(P_, "pts", num((P_.get("pts") if P_ is Dictionary else J.g(P_, "pts")), 0.0))
	if P_ is Dictionary: P_["hp"] = num((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), 0.0)
	else: J.sk(P_, "hp", num((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), 0.0))
	if P_ is Dictionary: P_["mana"] = num((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), 0.0)
	else: J.sk(P_, "mana", num((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), 0.0))
	if P_ is Dictionary: P_["shield"] = 0.0
	else: J.sk(P_, "shield", 0.0)
	if P_ is Dictionary: P_["skills"] = ((P_.get("skills") if P_ is Dictionary else J.g(P_, "skills")) if J.t(J.fcall(obj, [(P_.get("skills") if P_ is Dictionary else J.g(P_, "skills"))])) else {})
	else: J.sk(P_, "skills", ((P_.get("skills") if P_ is Dictionary else J.g(P_, "skills")) if J.t(J.fcall(obj, [(P_.get("skills") if P_ is Dictionary else J.g(P_, "skills"))])) else {}))
	for k_1 in J.keys((P_.get("skills") if P_ is Dictionary else J.g(P_, "skills"))):
		if (not J.t(J.gi(L_GameSkillsMarket.SKILL, k_1)) or (not J.eq(J.typeof_(J.gi((P_.get("skills") if P_ is Dictionary else J.g(P_, "skills")), k_1)), "number"))):
			J.del((P_.get("skills") if P_ is Dictionary else J.g(P_, "skills")), k_1)
			pass
		pass
	if P_ is Dictionary: P_["sp"] = (num((P_.get("sp") if P_ is Dictionary else J.g(P_, "sp")), 0.0) if (hadSp is Array or hadSp is Dictionary or (hadSp and hadSp == hadSp)) else J.m_max_v([0.0, (J.n((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl"))) - 1.0)]))
	else: J.sk(P_, "sp", (num((P_.get("sp") if P_ is Dictionary else J.g(P_, "sp")), 0.0) if (hadSp is Array or hadSp is Dictionary or (hadSp and hadSp == hadSp)) else J.m_max_v([0.0, (J.n((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl"))) - 1.0)])))
	if (J.has_key(P_, "ult") and not J.t(J.gi(L_GamePhasesTown.ULTS, (P_.get("ult") if P_ is Dictionary else J.g(P_, "ult"))))):
		J.del(P_, "ult")
		pass
	var sm = ((P_.get("skMod") if P_ is Dictionary else J.g(P_, "skMod")) if J.t(J.fcall(obj, [(P_.get("skMod") if P_ is Dictionary else J.g(P_, "skMod"))])) else {})
	if P_ is Dictionary: P_["skMod"] = {}
	else: J.sk(P_, "skMod", {})
	for k_2 in J.keys(sm):
		if ((J.t(J.gi(L_GameFaithStory.SKILL_MODS, k_2)) and (J.eq(J.gi(sm, k_2), "a") or J.eq(J.gi(sm, k_2), "b"))) and J.ge(J.gi((P_.get("skills") if P_ is Dictionary else J.g(P_, "skills")), k_2), L_GameSkillsMarket.SK_MAX)):
			J.si((P_.get("skMod") if P_ is Dictionary else J.g(P_, "skMod")), k_2, J.gi(sm, k_2))
			pass
		pass
	J.sk(g[0], "day", J.m_max_v([1.0, num(J.g(g[0], "day"), 1.0)]))
	J.sk(g[0], "watches", L_GameData.clamp_(num(J.g(g[0], "watches"), L_GameData.WATCHES), 0.0, L_GameData.WATCHES))
	J.sk(g[0], "runs", num(J.g(g[0], "runs"), 0.0))
	for k_3 in J.iter(["notices", "inv", "army"]):
		if not J.call_static("Array", "isArray", [J.gi(g[0], k_3)]):
			J.si(g[0], k_3, [])
			pass
		pass
	var _f4 = func(n = null):
		var _t5 = J.fcall(obj, [n])
		return (J.eq(J.typeof_((n.get("m") if n is Dictionary else J.g(n, "m"))), "string") if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
	var _f6 = func(n_1 = null):
		return {"m": J.mc_replace((n_1.get("m") if n_1 is Dictionary else J.g(n_1, "m")), J.re("[<>]", "g"), ""), "c": ((n_1.get("c") if n_1 is Dictionary else J.g(n_1, "c")) if J.mc_test(_RE2, (n_1.get("c") if n_1 is Dictionary else J.g(n_1, "c"))) else "info")}
	J.sk(g[0], "notices", J.mc_map(J.mc_slice(J.mc_filter(J.g(g[0], "notices"), _f4), 0.0, 6.0), _f6))
	for k_4 in J.iter(["kills", "tower", "equip", "quest"]):
		if not J.t(J.fcall(obj, [J.gi(g[0], k_4)])):
			J.si(g[0], k_4, J.gi(d, k_4))
			pass
		pass
	for k_5 in J.keys(J.g(g[0], "kills")):
		var v_1 = J.gi(J.g(g[0], "kills"), k_5)
		if (J.t(fin(v_1)) and J.ge(v_1, 0.0)):
			J.si(J.g(g[0], "kills"), k_5, J.m_floor(v_1))
			pass
		else:
			J.del(J.g(g[0], "kills"), k_5)
			pass
		pass
	J.sk(g[0], "quest", J.call_static("Object", "assign", [{}, (d.get("quest") if d is Dictionary else J.g(d, "quest")), J.g(g[0], "quest")]))
	if J.has_key(J.g(g[0], "quest"), "raises"):
		J.del(J.g(g[0], "quest"), "raises")
		pass
	J.sk(g[0], "tower", {"best": num(J.g(J.g(g[0], "tower"), "best"), 0.0), "got": (J.g(J.g(g[0], "tower"), "got") if J.t(J.fcall(obj, [J.g(J.g(g[0], "tower"), "got")])) else {})})
	var _f7 = func(it = null):
		return (not not (((it is Array or it is Dictionary or (it and it == it)) and J.t(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))))) and J.eq(J.typeof_((it.get("u") if it is Dictionary else J.g(it, "u"))), "number")))
	var okItem = _f7
	J.sk(g[0], "inv", J.mc_filter(J.g(g[0], "inv"), okItem))
	for k_6 in J.keys(J.g(g[0], "equip")):
		if not J.mc_includes(L_GameData.GEAR_SLOTS, k_6):
			J.del(J.g(g[0], "equip"), k_6)
			pass
		pass
	for sl in J.iter(L_GameData.GEAR_SLOTS):
		if not J.t(J.fcall(okItem, [J.gi(J.g(g[0], "equip"), sl)])):
			J.si(J.g(g[0], "equip"), sl, null)
			pass
		pass
	J.mc_forEach(J.mc_concat(J.g(g[0], "inv"), J.call_static("Object", "values", [J.g(g[0], "equip")])), J.fv(L_GameForge.hfFix))
	var _f8 = func(x = null):
		var _t9 = J.fcall(obj, [x])
		var _t10 = (J.gi(L_GameData.RK, (x.get("di") if x is Dictionary else J.g(x, "di"))) if (_t9 is Array or _t9 is Dictionary or (_t9 and _t9 == _t9)) else _t9)
		return (J.call_static("Array", "isArray", [(x.get("units") if x is Dictionary else J.g(x, "units"))]) if (_t10 is Array or _t10 is Dictionary or (_t10 and _t10 == _t10)) else _t10)
	var RA = (J.mc_filter(J.g(g[0], "raids"), _f8) if J.call_static("Array", "isArray", [J.g(g[0], "raids")]) else [])
	var _f11 = func(x_1 = null, i = null):
		var _f12 = func(m = null):
			if J.t(J.fcall(obj, [m])):
				if m is Dictionary: m["_raid"] = i
				else: J.sk(m, "_raid", i)
				J.mc_push(J.g(g[0], "army"), m)
				pass
		return J.mc_forEach((x_1.get("units") if x_1 is Dictionary else J.g(x_1, "units")), _f12)
	J.mc_forEach(RA, _f11)
	for k_7 in J.iter(["reserve", "waiting"]):
		var _f13 = func(m_1 = null):
			if J.t(J.fcall(obj, [m_1])):
				if m_1 is Dictionary: m_1["_raid"] = k_7
				else: J.sk(m_1, "_raid", k_7)
				J.mc_push(J.g(g[0], "army"), m_1)
				pass
		J.mc_forEach((J.gi(g[0], k_7) if J.call_static("Array", "isArray", [J.gi(g[0], k_7)]) else []), _f13)
		pass
	L_GameAppr.apprIn(g[0])
	var _f14 = func(m_2 = null):
		var _t15 = ((not J.t((m_2.get("thrall") if m_2 is Dictionary else J.g(m_2, "thrall")))) if J.t((J.eq(J.typeof_(m_2), "object") if (m_2 is Array or m_2 is Dictionary or (m_2 and m_2 == m_2)) else m_2)) else (J.eq(J.typeof_(m_2), "object") if (m_2 is Array or m_2 is Dictionary or (m_2 and m_2 == m_2)) else m_2))
		var _t16 = (J.eq(J.typeof_((m_2.get("lvl") if m_2 is Dictionary else J.g(m_2, "lvl"))), "number") if J.t((J.gi(L_GameData.ROLES, (m_2.get("role") if m_2 is Dictionary else J.g(m_2, "role"))) if (_t15 is Array or _t15 is Dictionary or (_t15 and _t15 == _t15)) else _t15)) else (J.gi(L_GameData.ROLES, (m_2.get("role") if m_2 is Dictionary else J.g(m_2, "role"))) if (_t15 is Array or _t15 is Dictionary or (_t15 and _t15 == _t15)) else _t15))
		return (((m_2.get("tw") if m_2 is Dictionary else J.g(m_2, "tw")) if J.t((m_2.get("tw") if m_2 is Dictionary else J.g(m_2, "tw"))) else J.gi(L_GameData.RK, (m_2.get("rankI") if m_2 is Dictionary else J.g(m_2, "rankI")))) if (_t16 is Array or _t16 is Dictionary or (_t16 and _t16 == _t16)) else _t16)
	J.sk(g[0], "army", J.mc_filter(J.g(g[0], "army"), _f14))
	for m_3 in J.iter(J.g(g[0], "army")):
		if m_3 is Dictionary: m_3["hf"] = num((m_3.get("hf") if m_3 is Dictionary else J.g(m_3, "hf")), 1.0)
		else: J.sk(m_3, "hf", num((m_3.get("hf") if m_3 is Dictionary else J.g(m_3, "hf")), 1.0))
		if m_3 is Dictionary: m_3["af"] = num((m_3.get("af") if m_3 is Dictionary else J.g(m_3, "af")), 1.0)
		else: J.sk(m_3, "af", num((m_3.get("af") if m_3 is Dictionary else J.g(m_3, "af")), 1.0))
		if m_3 is Dictionary: m_3["xp"] = num((m_3.get("xp") if m_3 is Dictionary else J.g(m_3, "xp")), 0.0)
		else: J.sk(m_3, "xp", num((m_3.get("xp") if m_3 is Dictionary else J.g(m_3, "xp")), 0.0))
		if m_3 is Dictionary: m_3["hp"] = num((m_3.get("hp") if m_3 is Dictionary else J.g(m_3, "hp")), 1.0)
		else: J.sk(m_3, "hp", num((m_3.get("hp") if m_3 is Dictionary else J.g(m_3, "hp")), 1.0))
		var _t17 = L_GamePhasesTown.cleanNick((m_3.get("nick") if m_3 is Dictionary else J.g(m_3, "nick")))
		if m_3 is Dictionary: m_3["nick"] = (_t17 if (_t17 is Array or _t17 is Dictionary or (_t17 and _t17 == _t17)) else "Nameless")
		else: J.sk(m_3, "nick", (_t17 if (_t17 is Array or _t17 is Dictionary or (_t17 and _t17 == _t17)) else "Nameless"))
		if m_3 is Dictionary: m_3["name"] = L_GamePhasesTown.cleanText((m_3.get("name") if m_3 is Dictionary else J.g(m_3, "name")))
		else: J.sk(m_3, "name", L_GamePhasesTown.cleanText((m_3.get("name") if m_3 is Dictionary else J.g(m_3, "name"))))
		if m_3 is Dictionary: m_3["kind"] = L_GamePhasesTown.cleanText((m_3.get("kind") if m_3 is Dictionary else J.g(m_3, "kind")))
		else: J.sk(m_3, "kind", L_GamePhasesTown.cleanText((m_3.get("kind") if m_3 is Dictionary else J.g(m_3, "kind"))))
		if J.has_key(m_3, "fused"):
			if m_3 is Dictionary: m_3["fused"] = L_GameData.clamp_(J.m_floor(num(J.n((m_3.get("fused") if m_3 is Dictionary else J.g(m_3, "fused"))), 0.0)), 0.0, L_GamePhasesTown.FUSE_MAX)
			else: J.sk(m_3, "fused", L_GameData.clamp_(J.m_floor(num(J.n((m_3.get("fused") if m_3 is Dictionary else J.g(m_3, "fused"))), 0.0)), 0.0, L_GamePhasesTown.FUSE_MAX))
			pass
		if m_3 is Dictionary: m_3["kind"] = ((m_3.get("kind") if m_3 is Dictionary else J.g(m_3, "kind")) if J.t((m_3.get("kind") if m_3 is Dictionary else J.g(m_3, "kind"))) else (m_3.get("name") if m_3 is Dictionary else J.g(m_3, "name")))
		else: J.sk(m_3, "kind", ((m_3.get("kind") if m_3 is Dictionary else J.g(m_3, "kind")) if J.t((m_3.get("kind") if m_3 is Dictionary else J.g(m_3, "kind"))) else (m_3.get("name") if m_3 is Dictionary else J.g(m_3, "name"))))
		if ((not J.eq((m_3.get("row") if m_3 is Dictionary else J.g(m_3, "row")), "f")) and (not J.eq((m_3.get("row") if m_3 is Dictionary else J.g(m_3, "row")), "b"))):
			J.del(m_3, "row")
			pass
		if not J.t(J.gi(L_GameData.RK, (m_3.get("rankI") if m_3 is Dictionary else J.g(m_3, "rankI")))):
			if m_3 is Dictionary: m_3["rankI"] = L_GameData.twRank(J.m_floor(num((m_3.get("tw") if m_3 is Dictionary else J.g(m_3, "tw")), 1.0)))
			else: J.sk(m_3, "rankI", L_GameData.twRank(J.m_floor(num((m_3.get("tw") if m_3 is Dictionary else J.g(m_3, "tw")), 1.0))))
			pass
		var _f18 = func(t = null):
			return (((not (t is String and t == "commander")) if J.t((not (t is String and t == "commander"))) else L_GameSkillsMarket.canLead(m_3)) if J.t(J.gi(L_GameSkillsMarket.TRAITS, t)) else J.gi(L_GameSkillsMarket.TRAITS, t))
		if m_3 is Dictionary: m_3["traits"] = (J.mc_filter((m_3.get("traits") if m_3 is Dictionary else J.g(m_3, "traits")), _f18) if J.call_static("Array", "isArray", [(m_3.get("traits") if m_3 is Dictionary else J.g(m_3, "traits"))]) else [])
		else: J.sk(m_3, "traits", (J.mc_filter((m_3.get("traits") if m_3 is Dictionary else J.g(m_3, "traits")), _f18) if J.call_static("Array", "isArray", [(m_3.get("traits") if m_3 is Dictionary else J.g(m_3, "traits"))]) else []))
		if m_3 is Dictionary: m_3["stage"] = L_GameData.clamp_(J.m_floor(num((m_3.get("stage") if m_3 is Dictionary else J.g(m_3, "stage")), 0.0)), 0.0, L_GameSkillsMarket.STAGE_MAX)
		else: J.sk(m_3, "stage", L_GameData.clamp_(J.m_floor(num((m_3.get("stage") if m_3 is Dictionary else J.g(m_3, "stage")), 0.0)), 0.0, L_GameSkillsMarket.STAGE_MAX))
		if m_3 is Dictionary: m_3["lvl0"] = num((m_3.get("lvl0") if m_3 is Dictionary else J.g(m_3, "lvl0")), (m_3.get("lvl") if m_3 is Dictionary else J.g(m_3, "lvl")))
		else: J.sk(m_3, "lvl0", num((m_3.get("lvl0") if m_3 is Dictionary else J.g(m_3, "lvl0")), (m_3.get("lvl") if m_3 is Dictionary else J.g(m_3, "lvl"))))
		if (J.t((m_3.get("cd") if m_3 is Dictionary else J.g(m_3, "cd"))) and not J.t(J.gi(L_GameGateRules.CORPSE_CONDS, (m_3.get("cd") if m_3 is Dictionary else J.g(m_3, "cd"))))):
			J.del(m_3, "cd")
			pass
		L_GameSkillsMarket.normMarks(m_3)
		if J.t((m_3.get("armed") if m_3 is Dictionary else J.g(m_3, "armed"))):
			if m_3 is Dictionary: m_3["eq"] = ((m_3.get("eq") if m_3 is Dictionary else J.g(m_3, "eq")) if J.t(J.fcall(obj, [(m_3.get("eq") if m_3 is Dictionary else J.g(m_3, "eq"))])) else {})
			else: J.sk(m_3, "eq", ((m_3.get("eq") if m_3 is Dictionary else J.g(m_3, "eq")) if J.t(J.fcall(obj, [(m_3.get("eq") if m_3 is Dictionary else J.g(m_3, "eq"))])) else {}))
			J.mc_forEach(J.call_static("Object", "values", [(m_3.get("eq") if m_3 is Dictionary else J.g(m_3, "eq"))]), J.fv(L_GameForge.hfFix))
			for k_8 in J.keys((m_3.get("eq") if m_3 is Dictionary else J.g(m_3, "eq"))):
				if not J.mc_includes(L_GameData.GEAR_SLOTS, k_8):
					J.del((m_3.get("eq") if m_3 is Dictionary else J.g(m_3, "eq")), k_8)
					pass
				pass
			for sl_1 in J.iter(L_GameData.GEAR_SLOTS):
				if not J.t(J.fcall(okItem, [J.gi((m_3.get("eq") if m_3 is Dictionary else J.g(m_3, "eq")), sl_1)])):
					J.si((m_3.get("eq") if m_3 is Dictionary else J.g(m_3, "eq")), sl_1, null)
					pass
				pass
			pass
		else:
			if ((m_3.get("eq") if m_3 is Dictionary else J.g(m_3, "eq")) != null):
				if m_3 is Dictionary: m_3["eq"] = null
				else: J.sk(m_3, "eq", null)
				pass
		pass
	var top = [null]
	top[0] = num(J.g(g[0], "uid"), 0.0)
	var _f19 = func(m_4 = null):
		return (J.call_static("Object", "values", [(m_4.get("eq") if m_4 is Dictionary else J.g(m_4, "eq"))]) if J.t((m_4.get("eq") if m_4 is Dictionary else J.g(m_4, "eq"))) else [])
	var _f20 = func(it_1 = null):
		if (it_1 is Array or it_1 is Dictionary or (it_1 and it_1 == it_1)):
			top[0] = J.m_max_v([top[0], (it_1.get("u") if it_1 is Dictionary else J.g(it_1, "u"))])
			pass
	J.mc_forEach(J.mcall(J.g(g[0], "inv"), "concat", J.concat_all([[J.call_static("Object", "values", [J.g(g[0], "equip")])], J.to_array(J.mc_map(J.g(g[0], "army"), _f19))])), _f20)
	var _f21 = func(m_5 = null):
		top[0] = J.m_max_v([top[0], num((m_5.get("uid") if m_5 is Dictionary else J.g(m_5, "uid")), 0.0)])
	J.mc_forEach(J.g(g[0], "army"), _f21)
	var _f22 = func(m_6 = null):
		if (not J.eq(J.typeof_((m_6.get("uid") if m_6 is Dictionary else J.g(m_6, "uid"))), "number")):
			var _t23 = J.n(top[0])
			top[0] = _t23 + 1.0
			if m_6 is Dictionary: m_6["uid"] = (_t23 + 1.0)
			else: J.sk(m_6, "uid", (_t23 + 1.0))
			pass
	J.mc_forEach(J.g(g[0], "army"), _f22)
	var _f24 = func(x_2 = null, i_1 = null):
		var _f25 = func(m_7 = null):
			return J.eq((m_7.get("_raid") if m_7 is Dictionary else J.g(m_7, "_raid")), i_1)
		var _f26 = func(u = null):
			return J.eq(J.typeof_(u), "number")
		return J.call_static("Object", "assign", [{"di": (x_2.get("di") if x_2 is Dictionary else J.g(x_2, "di")), "day": J.m_floor(num((x_2.get("day") if x_2 is Dictionary else J.g(x_2, "day")), J.g(g[0], "day"))), "units": J.mc_filter(J.g(g[0], "army"), _f25)}, ({"res": J.mc_filter((x_2.get("res") if x_2 is Dictionary else J.g(x_2, "res")), _f26)} if J.call_static("Array", "isArray", [(x_2.get("res") if x_2 is Dictionary else J.g(x_2, "res"))]) else {}), ({"odds": L_GameData.clamp_((x_2.get("odds") if x_2 is Dictionary else J.g(x_2, "odds")), L_GameSkillsMarket.RAID_MIN, L_GameSkillsMarket.RAID_MAX)} if (J.eq(J.typeof_((x_2.get("odds") if x_2 is Dictionary else J.g(x_2, "odds"))), "number") and J.is_finite_((x_2.get("odds") if x_2 is Dictionary else J.g(x_2, "odds")))) else {}), ({"bn": (x_2.get("bn") if x_2 is Dictionary else J.g(x_2, "bn"))} if J.t(J.gi(L_GameBrew.BREWS, (x_2.get("bn") if x_2 is Dictionary else J.g(x_2, "bn")))) else {}), L_GameExp.expFix(x_2)])
	var _f27 = func(x_3 = null):
		return J.length_((x_3.get("units") if x_3 is Dictionary else J.g(x_3, "units")))
	J.sk(g[0], "raids", J.mc_filter(J.mc_map(RA, _f24), _f27))
	for k_9 in J.iter(["reserve", "waiting"]):
		var _f28 = func(m_8 = null):
			return J.eq((m_8.get("_raid") if m_8 is Dictionary else J.g(m_8, "_raid")), k_9)
		J.si(g[0], k_9, J.mc_filter(J.g(g[0], "army"), _f28))
		pass
	L_GameAppr.apprOut(g[0])
	var _f29 = func(m_9 = null):
		return ((m_9.get("_raid") if m_9 is Dictionary else J.g(m_9, "_raid")) == null)
	J.sk(g[0], "army", J.mc_filter(J.g(g[0], "army"), _f29))
	var _f30 = func(x_4 = null):
		var _f31 = func(m_10 = null):
			J.del(m_10, "_raid")
		return J.mc_forEach((x_4.get("units") if x_4 is Dictionary else J.g(x_4, "units")), _f31)
	J.mc_forEach(J.g(g[0], "raids"), _f30)
	var _f32 = func(m_11 = null):
		J.del(m_11, "_raid")
	J.mc_forEach(J.mc_concat(J.g(g[0], "reserve"), J.g(g[0], "waiting")), _f32)
	var _f33 = func(o_1 = null):
		var _t34 = J.fcall(obj, [o_1])
		var _t35 = (J.gi(L_GameData.RK, (o_1.get("di") if o_1 is Dictionary else J.g(o_1, "di"))) if (_t34 is Array or _t34 is Dictionary or (_t34 and _t34 == _t34)) else _t34)
		var _t36 = (fin((o_1.get("cu") if o_1 is Dictionary else J.g(o_1, "cu"))) if (_t35 is Array or _t35 is Dictionary or (_t35 and _t35 == _t35)) else _t35)
		return (J.call_static("Array", "isArray", [(o_1.get("uids") if o_1 is Dictionary else J.g(o_1, "uids"))]) if (_t36 is Array or _t36 is Dictionary or (_t36 and _t36 == _t36)) else _t36)
	var _f37 = func(o_2 = null):
		return L_GameNemesis.keepOrder(o_2, J.call_static("Object", "assign", [{"di": (o_2.get("di") if o_2 is Dictionary else J.g(o_2, "di")), "day": J.m_floor(num((o_2.get("day") if o_2 is Dictionary else J.g(o_2, "day")), J.g(g[0], "day"))), "cu": (o_2.get("cu") if o_2 is Dictionary else J.g(o_2, "cu")), "uids": J.mc_slice(J.mc_filter((o_2.get("uids") if o_2 is Dictionary else J.g(o_2, "uids")), J.fv(fin)), 0.0, 12.0)}, ({"bn": (o_2.get("bn") if o_2 is Dictionary else J.g(o_2, "bn"))} if (J.t(J.gi(L_GameBrew.BREWS, (o_2.get("bn") if o_2 is Dictionary else J.g(o_2, "bn")))) and J.eq(J.g(J.gi(L_GameBrew.BREWS, (o_2.get("bn") if o_2 is Dictionary else J.g(o_2, "bn"))), "kind"), "banner")) else {}), L_GameExp.expOrderFix(o_2)]))
	J.sk(g[0], "raidOrders", (J.mc_map(J.mc_filter(J.g(g[0], "raidOrders"), _f33), _f37) if J.call_static("Array", "isArray", [J.g(g[0], "raidOrders")]) else []))
	var _f38 = func(x_5 = null):
		var _t39 = J.fcall(obj, [x_5])
		var _t40 = (J.gi(L_GameData.RK, (x_5.get("di") if x_5 is Dictionary else J.g(x_5, "di"))) if (_t39 is Array or _t39 is Dictionary or (_t39 and _t39 == _t39)) else _t39)
		return (J.eq(J.typeof_((x_5.get("nick") if x_5 is Dictionary else J.g(x_5, "nick"))), "string") if (_t40 is Array or _t40 is Dictionary or (_t40 and _t40 == _t40)) else _t40)
	var _f41 = func(x_6 = null):
		var _t42 = L_GamePhasesTown.cleanNick((x_6.get("nick") if x_6 is Dictionary else J.g(x_6, "nick")))
		return J.obj_spread([{"day": J.m_floor(num((x_6.get("day") if x_6 is Dictionary else J.g(x_6, "day")), 1.0)), "di": (x_6.get("di") if x_6 is Dictionary else J.g(x_6, "di")), "won": (not not J.t((x_6.get("won") if x_6 is Dictionary else J.g(x_6, "won")))), "nick": (_t42 if (_t42 is Array or _t42 is Dictionary or (_t42 and _t42 == _t42)) else "Nameless"), "lost": J.m_max_v([0.0, J.m_floor(num((x_6.get("lost") if x_6 is Dictionary else J.g(x_6, "lost")), 0.0))])}, ({"k": (x_6.get("k") if x_6 is Dictionary else J.g(x_6, "k")), "nights": (2.0 if J.eq((x_6.get("nights") if x_6 is Dictionary else J.g(x_6, "nights")), 2.0) else 1.0)} if J.mc_includes(L_GameExp.EXP_TARGETS, (x_6.get("k") if x_6 is Dictionary else J.g(x_6, "k"))) else {})])
	J.sk(g[0], "raidLog", (J.mc_map(J.mc_slice(J.mc_filter(J.g(g[0], "raidLog"), _f38), 0.0, L_GameSkillsMarket.RAID_LOG), _f41) if J.call_static("Array", "isArray", [J.g(g[0], "raidLog")]) else []))
	J.sk(g[0], "abbey", L_GameAbbey.abbeyFix(J.g(g[0], "abbey")))
	L_GameTown2.townFix(g[0])
	L_GameDread.dreadFix(g[0])
	L_GameAbbey.endingFix(g[0])
	J.sk(g[0], "rift", (J.call_static("Object", "assign", [{}, J.g(g[0], "rift")]) if J.t(J.fcall(obj, [J.g(g[0], "rift")])) else {"best": 0.0}))
	L_GameRift.riftFix(g[0])
	J.sk(g[0], "uid", top[0])
	J.sk(g[0], "mode", "town")
	J.sk(g[0], "run", null)
	J.sk_acc(g[0], "gold", J.m_max_v([0.0, J.m_floor(num(J.g(g[0], "gold"), 0.0))]))
	var tr_ = {}
	if J.t(J.fcall(obj, [J.g(g[0], "trophies")])):
		for k_10 in J.keys(J.g(g[0], "trophies")):
			var n_2 = J.m_floor(num(J.gi(J.g(g[0], "trophies"), k_10), 0.0))
			if (J.t(J.gi(L_GameSkillsMarket.TROPHY, k_10)) and J.gt(n_2, 0.0)):
				J.si(tr_, k_10, n_2)
				pass
			pass
		pass
	J.sk(g[0], "trophies", tr_)
	var b = (J.g(g[0], "belt") if J.t(J.fcall(obj, [J.g(g[0], "belt")])) else {})
	J.sk(g[0], "belt", {})
	var bf = (J.m_floor(num(J.g(J.g(g[0], "build"), "forge"), 0.0)) if J.t(J.fcall(obj, [J.g(g[0], "build")])) else 0.0)
	var bm = J.m_min_v([L_GameBrew.BELT_CAP, J.add(J.add(L_GameSkillsMarket.BELT_MAX, (1.0 if J.ge(bf, 2.0) else 0.0)), (1.0 if J.ge(bf, 3.0) else 0.0))])
	var _f43 = func(k_11 = null):
		var n_3 = L_GameData.clamp_(J.m_floor(num(J.gi(b, k_11), 0.0)), 0.0, bm)
		if (((n_3 is Array or n_3 is Dictionary or (n_3 and n_3 == n_3)) or J.t(J.gi(L_GameSkillsMarket.POTIONS, k_11))) or (J.gi(b, k_11) != null)):
			J.si(J.g(g[0], "belt"), k_11, n_3)
			pass
	J.mc_forEach(L_GameBrew.DRINK_IDS, _f43)
	L_GameBrew.brewFix(g[0])
	if (J.has_key(g[0], "ti") and not J.t(J.fcall(obj, [J.g(g[0], "ti")]))):
		J.sk(g[0], "ti", {})
		pass
	if J.t(J.fcall(obj, [J.g(g[0], "ti")])):
		var T__ = J.g(g[0], "ti")
		for k_12 in J.keys(T__):
			if (not J.mc_includes(["got", "clr", "sel", "compounds"], k_12) and not (J.t(fin(J.gi(T__, k_12))) or J.eq(J.gi(T__, k_12), true))):
				J.del(T__, k_12)
				pass
			pass
		for k_13 in J.iter(["got", "clr"]):
			if (J.has_key(T__, k_13) and not J.t(J.fcall(obj, [J.gi(T__, k_13)]))):
				J.si(T__, k_13, {})
				pass
			pass
		if J.t((T__.get("got") if T__ is Dictionary else J.g(T__, "got"))):
			for k_14 in J.keys((T__.get("got") if T__ is Dictionary else J.g(T__, "got"))):
				if not (J.t(fin(J.gi((T__.get("got") if T__ is Dictionary else J.g(T__, "got")), k_14))) and J.gt(J.gi((T__.get("got") if T__ is Dictionary else J.g(T__, "got")), k_14), 0.0)):
					J.del((T__.get("got") if T__ is Dictionary else J.g(T__, "got")), k_14)
					pass
				pass
			pass
		if ((J.has_key(T__, "sel") and ((T__.get("sel") if T__ is Dictionary else J.g(T__, "sel")) != null)) and (not J.eq(J.typeof_((T__.get("sel") if T__ is Dictionary else J.g(T__, "sel"))), "string"))):
			J.del(T__, "sel")
			pass
		if J.has_key(T__, "compounds"):
			var _f44 = func(c = null, i_2 = null, a = null):
				return (J.eq(J.mc_indexOf(a, c), i_2) if J.t(J.gi(L_GameSkillsMarket.COMPOUND, c)) else J.gi(L_GameSkillsMarket.COMPOUND, c))
			if T__ is Dictionary: T__["compounds"] = (J.mc_filter((T__.get("compounds") if T__ is Dictionary else J.g(T__, "compounds")), _f44) if J.call_static("Array", "isArray", [(T__.get("compounds") if T__ is Dictionary else J.g(T__, "compounds"))]) else [])
			else: J.sk(T__, "compounds", (J.mc_filter((T__.get("compounds") if T__ is Dictionary else J.g(T__, "compounds")), _f44) if J.call_static("Array", "isArray", [(T__.get("compounds") if T__ is Dictionary else J.g(T__, "compounds"))]) else []))
			pass
		pass
	J.sk(g[0], "tips", (J.g(g[0], "tips") if J.t(J.fcall(obj, [J.g(g[0], "tips")])) else {}))
	if J.has_key(J.g(g[0], "tips"), "pace"):
		var q = J.g(J.g(g[0], "tips"), "pace")
		if ((not J.t(J.fcall(obj, [q])) or not J.is_finite_((q.get("d") if q is Dictionary else J.g(q, "d")))) or not J.is_finite_((q.get("sys") if q is Dictionary else J.g(q, "sys")))):
			J.del(J.g(g[0], "tips"), "pace")
			pass
		else:
			J.sk(J.g(g[0], "tips"), "pace", {"d": J.m_floor((q.get("d") if q is Dictionary else J.g(q, "d"))), "sys": J.m_max_v([0.0, J.m_floor((q.get("sys") if q is Dictionary else J.g(q, "sys")))])})
			pass
		pass
	J.sk(g[0], "ngp", J.m_max_v([0.0, J.m_floor(num(J.g(g[0], "ngp"), 0.0))]))
	J.sk(g[0], "pacts", (L_GameProgression.cleanPacts(J.g(g[0], "pacts")) if J.t(J.g(g[0], "ngp")) else []))
	L_GameAsc.ascFix(g[0])
	L_GameBuilds.runesFix(g[0])
	L_GameArmy.armyFix(g[0])
	if not J.t(J.gi(L_GameProgression.PATHS, (P_.get("capPath") if P_ is Dictionary else J.g(P_, "capPath")))):
		J.del(P_, "capPath")
		pass
	J.sk(g[0], "firstRaise", ((1.0 if J.t(J.g(g[0], "firstRaise")) else 0.0) if J.has_key(g[0], "firstRaise") else (0.0 if (((((((((J.t(J.length_(J.g(g[0], "army"))) or J.t(J.length_(J.g(g[0], "raids")))) or J.t(J.length_(J.g(g[0], "reserve")))) or (J.t(J.fcall(obj, [J.g(g[0], "ti")])) and J.t(J.g(J.g(g[0], "ti"), "raised")))) or J.t(J.g(g[0], "runs"))) or (J.call_static("Array", "isArray", [J.g(g[0], "hist")]) and J.t(J.length_(J.g(g[0], "hist"))))) or (J.t(J.fcall(obj, [J.g(g[0], "life")])) and J.t(J.g(J.g(g[0], "life"), "runs")))) or J.gt(J.g(g[0], "day"), 1.0)) or J.gt((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl")), 1.0)) or J.t(J.g(g[0], "ngp"))) else 1.0)))
	J.sk(g[0], "bagLv", L_GameData.clamp_(J.m_floor(num(J.g(g[0], "bagLv"), 0.0)), 0.0, (float(L_GameData.BAG_COST.size()) if L_GameData.BAG_COST is Array else J.length_(L_GameData.BAG_COST))))
	J.sk(g[0], "salts", L_GameData.clamp_(J.m_floor(num(J.g(g[0], "salts"), 0.0)), 0.0, L_GameRuns.SALT_MAX))
	var _f45 = func(s = null):
		return (J.gi(L_GameData.ITEM, (s.get("id") if s is Dictionary else J.g(s, "id"))) if (s is Array or s is Dictionary or (s and s == s)) else s)
	J.sk(g[0], "shop", (J.g(g[0], "shop") if (((J.t(J.fcall(obj, [J.g(g[0], "shop")])) and J.eq(J.typeof_(J.g(J.g(g[0], "shop"), "day")), "number")) and J.call_static("Array", "isArray", [J.g(J.g(g[0], "shop"), "stock")])) and J.mc_every(J.g(J.g(g[0], "shop"), "stock"), _f45)) else null))
	var _f46 = func(it_2 = null):
		if not J.t(J.fcall(obj, [it_2])):
			return null
		if J.call_static("Array", "isArray", [(it_2.get("ro") if it_2 is Dictionary else J.g(it_2, "ro"))]):
			var _f47 = func(r = null):
				var _t48 = J.call_static("Array", "isArray", [r])
				var _t49 = (J.gi(L_GameData.ROLL_KEYS, (r[0] if r is Array and r.size() > 0 else J.gi(r, 0.0))) if (_t48 is Array or _t48 is Dictionary or (_t48 and _t48 == _t48)) else _t48)
				var _t50 = (J.eq(J.typeof_((r[1] if r is Array and r.size() > 1 else J.gi(r, 1.0))), "number") if (_t49 is Array or _t49 is Dictionary or (_t49 and _t49 == _t49)) else _t49)
				var _t51 = (J.is_finite_((r[1] if r is Array and r.size() > 1 else J.gi(r, 1.0))) if (_t50 is Array or _t50 is Dictionary or (_t50 and _t50 == _t50)) else _t50)
				return (J.gt((r[1] if r is Array and r.size() > 1 else J.gi(r, 1.0)), 0.0) if (_t51 is Array or _t51 is Dictionary or (_t51 and _t51 == _t51)) else _t51)
			var _f52 = func(r_1 = null):
				return [(r_1[0] if r_1 is Array and r_1.size() > 0 else J.gi(r_1, 0.0)), J.m_round((r_1[1] if r_1 is Array and r_1.size() > 1 else J.gi(r_1, 1.0)))]
			if it_2 is Dictionary: it_2["ro"] = J.mc_map(J.mc_slice(J.mc_filter((it_2.get("ro") if it_2 is Dictionary else J.g(it_2, "ro")), _f47), 0.0, (4.0 if (J.t(J.gi(L_GameData.ITEM, (it_2.get("id") if it_2 is Dictionary else J.g(it_2, "id")))) and J.eq(J.g(J.gi(L_GameData.ITEM, (it_2.get("id") if it_2 is Dictionary else J.g(it_2, "id"))), "set"), 5.0)) else 3.0)), _f52)
			else: J.sk(it_2, "ro", J.mc_map(J.mc_slice(J.mc_filter((it_2.get("ro") if it_2 is Dictionary else J.g(it_2, "ro")), _f47), 0.0, (4.0 if (J.t(J.gi(L_GameData.ITEM, (it_2.get("id") if it_2 is Dictionary else J.g(it_2, "id")))) and J.eq(J.g(J.gi(L_GameData.ITEM, (it_2.get("id") if it_2 is Dictionary else J.g(it_2, "id"))), "set"), 5.0)) else 3.0)), _f52))
			pass
		if ((not J.call_static("Array", "isArray", [(it_2.get("ro") if it_2 is Dictionary else J.g(it_2, "ro"))]) or not J.t(J.length_((it_2.get("ro") if it_2 is Dictionary else J.g(it_2, "ro"))))) or J.t(J.g(J.gi(L_GameData.ITEM, (it_2.get("id") if it_2 is Dictionary else J.g(it_2, "id"))), "uq"))):
			J.del(it_2, "ro")
			pass
		if (not J.eq((it_2.get("lk") if it_2 is Dictionary else J.g(it_2, "lk")), true)):
			J.del(it_2, "lk")
			pass
		if J.has_key(it_2, "tp"):
			var t_1 = J.m_floor(num(J.n((it_2.get("tp") if it_2 is Dictionary else J.g(it_2, "tp"))), 0.0))
			if (J.gt(t_1, 0.0) and not J.t(J.g(J.gi(L_GameData.ITEM, (it_2.get("id") if it_2 is Dictionary else J.g(it_2, "id"))), "uq"))):
				if it_2 is Dictionary: it_2["tp"] = J.m_min_v([t_1, 99.0])
				else: J.sk(it_2, "tp", J.m_min_v([t_1, 99.0]))
				pass
			else:
				J.del(it_2, "tp")
				pass
			pass
		if J.has_key(it_2, "aw"):
			var a_1 = J.m_floor(num(J.n((it_2.get("aw") if it_2 is Dictionary else J.g(it_2, "aw"))), 0.0))
			if (J.gt(a_1, 0.0) and J.t(J.g(J.gi(L_GameData.ITEM, (it_2.get("id") if it_2 is Dictionary else J.g(it_2, "id"))), "uq"))):
				if it_2 is Dictionary: it_2["aw"] = J.m_min_v([a_1, L_GamePhasesTown.AWAKEN_MAX])
				else: J.sk(it_2, "aw", J.m_min_v([a_1, L_GamePhasesTown.AWAKEN_MAX]))
				pass
			else:
				J.del(it_2, "aw")
				pass
			pass
	var fixRo = _f46
	var _f53 = func(x_7 = null):
		return (x_7.get("units") if x_7 is Dictionary else J.g(x_7, "units"))
	var _f54 = func(m_12 = null):
		return (J.call_static("Object", "values", [(m_12.get("eq") if m_12 is Dictionary else J.g(m_12, "eq"))]) if J.t((m_12.get("eq") if m_12 is Dictionary else J.g(m_12, "eq"))) else [])
	J.mc_forEach(J.mcall(J.g(g[0], "inv"), "concat", J.concat_all([[J.call_static("Object", "values", [J.g(g[0], "equip")])], J.to_array(J.mc_map(J.mcall(J.g(g[0], "army"), "concat", J.concat_all([[J.g(g[0], "reserve"), J.g(g[0], "waiting")], J.to_array(J.mc_map(J.g(g[0], "raids"), _f53))])), _f54)), [(J.g(J.g(g[0], "shop"), "stock") if J.t(J.g(g[0], "shop")) else [])]])), fixRo)
	J.del(P_, "dots")
	J.del(P_, "st")
	J.del(P_, "debuff")
	var _f55 = func(m_13 = null):
		J.del(m_13, "dots")
		J.del(m_13, "st")
	J.mc_forEach(J.g(g[0], "army"), _f55)
	J.sk(g[0], "mod", ({"day": J.g(J.g(g[0], "mod"), "day"), "gi": J.g(J.g(g[0], "mod"), "gi"), "id": (null if J.lt(J.g(J.g(g[0], "mod"), "gi"), 0.0) else J.g(J.g(g[0], "mod"), "id"))} if (((J.t(J.fcall(obj, [J.g(g[0], "mod")])) and J.eq(J.typeof_(J.g(J.g(g[0], "mod"), "day")), "number")) and J.eq(J.typeof_(J.g(J.g(g[0], "mod"), "gi")), "number")) and (J.lt(J.g(J.g(g[0], "mod"), "gi"), 0.0) or (J.t(J.gi(L_GameGateRules.MODS, J.g(J.g(g[0], "mod"), "id"))) and J.t(J.gi(L_GameData.RK, J.g(J.g(g[0], "mod"), "gi")))))) else null))
	var so = (J.g(g[0], "story") if J.t(J.fcall(obj, [J.g(g[0], "story")])) else {})
	J.sk(g[0], "story", {})
	for k_15 in J.keys(so):
		if (J.t(J.gi(L_GameFaithStory.STORY_BY, k_15)) and J.eq(J.typeof_(J.gi(so, k_15)), "number")):
			J.si(J.g(g[0], "story"), k_15, J.gi(so, k_15))
			pass
		pass
	var _f56 = func(h = null):
		var _t57 = J.fcall(obj, [h])
		var _t58 = (fin((h.get("d") if h is Dictionary else J.g(h, "d"))) if (_t57 is Array or _t57 is Dictionary or (_t57 and _t57 == _t57)) else _t57)
		var _t59 = (J.mc_includes(["cleared", "fell", "fled", "left"], (h.get("res") if h is Dictionary else J.g(h, "res"))) if (_t58 is Array or _t58 is Dictionary or (_t58 and _t58 == _t58)) else _t58)
		return ((J.lt((h.get("g") if h is Dictionary else J.g(h, "g")), 0.0) if J.t(J.lt((h.get("g") if h is Dictionary else J.g(h, "g")), 0.0)) else J.gi(L_GameData.RK, (h.get("g") if h is Dictionary else J.g(h, "g")))) if (_t59 is Array or _t59 is Dictionary or (_t59 and _t59 == _t59)) else _t59)
	J.sk(g[0], "hist", (J.mc_slice(J.mc_filter(J.g(g[0], "hist"), _f56), (-J.n(L_GameGateRules.HIST_N))) if J.call_static("Array", "isArray", [J.g(g[0], "hist")]) else []))
	var _f60 = func(h_1 = null):
		for k_16 in J.iter(["d", "rooms", "kills", "xp", "gold", "items", "raised", "f0", "f1", "rift", "trial"]):
			if J.has_key(h_1, k_16):
				J.si(h_1, k_16, J.m_max_v([0.0, J.m_floor(num(J.gi(h_1, k_16), 0.0))]))
				pass
			pass
	J.mc_forEach(J.g(g[0], "hist"), _f60)
	var _f61 = func(h_2 = null):
		if (J.has_key(h_2, "sec") and J.lt(L_GameData.secretOf((h_2.get("sec") if h_2 is Dictionary else J.g(h_2, "sec"))), 0.0)):
			J.del(h_2, "sec")
			pass
		if (J.has_key(h_2, "heat") and not J.t(J.gi(L_GameGateRules.HEAT, (h_2.get("heat") if h_2 is Dictionary else J.g(h_2, "heat"))))):
			J.del(h_2, "heat")
			pass
	J.mc_forEach(J.g(g[0], "hist"), _f61)
	var _f62 = func(h_3 = null):
		for k_17 in J.iter(["bo", "mvp"]):
			if (J.has_key(h_3, k_17) and not (J.call_static("Array", "isArray", [J.gi(h_3, k_17)]) and J.eq(J.typeof_(J.gi(J.gi(h_3, k_17), 0.0)), "string"))):
				J.del(h_3, k_17)
				pass
			pass
		for k_18 in J.iter(["om", "m2"]):
			if (J.has_key(h_3, k_18) and (not J.eq(J.typeof_(J.gi(h_3, k_18)), "string"))):
				J.del(h_3, k_18)
				pass
			pass
		for k_19 in J.iter(["tt", "lv", "dd", "mh", "dt"]):
			if (J.has_key(h_3, k_19) and not (J.eq(J.typeof_(J.gi(h_3, k_19)), "number") and J.ge(J.gi(h_3, k_19), 0.0))):
				J.del(h_3, k_19)
				pass
			pass
		if (J.has_key(h_3, "fb") and not (J.t(J.fcall(obj, [(h_3.get("fb") if h_3 is Dictionary else J.g(h_3, "fb"))])) and J.eq(J.typeof_(J.g((h_3.get("fb") if h_3 is Dictionary else J.g(h_3, "fb")), "k")), "string"))):
			J.del(h_3, "fb")
			pass
	J.mc_forEach(J.g(g[0], "hist"), _f62)
	var L__ = (J.g(g[0], "life") if J.t(J.fcall(obj, [J.g(g[0], "life")])) else {})
	J.sk(g[0], "life", {})
	for k_20 in J.iter(L_GameGateRules.LIFE_KEYS):
		J.si(J.g(g[0], "life"), k_20, J.m_max_v([0.0, num(J.gi(L__, k_20), 0.0)]))
		pass
	if not J.t(J.fcall(obj, [J.g(g[0], "build")])):
		J.sk(g[0], "build", {})
		pass
	for k_21 in J.iter(J.call_static("Object", "keys", [J.g(g[0], "build")])):
		var v_2 = J.gi(J.g(g[0], "build"), k_21)
		if ((not J.t(J.gi(L_GamePhasesTown.BUILD, k_21)) or (not J.eq(J.typeof_(v_2), "number"))) or not J.ge(v_2, 1.0)):
			J.del(J.g(g[0], "build"), k_21)
			pass
		else:
			J.si(J.g(g[0], "build"), k_21, J.m_min_v([L_GamePhasesTown.BUILD_MAX, J.m_floor(v_2)]))
			pass
		pass
	J.sk(g[0], "dust", J.m_max_v([0.0, J.m_floor(num(J.g(g[0], "dust"), 0.0))]))
	L_GamePantheon.faithFix(g[0])
	L_GamePantheon.omenNextFix(g[0])
	if J.has_key(g[0], "rec"):
		if not J.t(J.fcall(obj, [J.g(g[0], "rec")])):
			J.del(g[0], "rec")
			pass
		else:
			var R0 = J.g(g[0], "rec")
			var _f63 = func(o_3 = null):
				var _t64 = J.fcall(obj, [o_3])
				var _t65 = (J.eq(J.typeof_((o_3.get("v") if o_3 is Dictionary else J.g(o_3, "v"))), "number") if (_t64 is Array or _t64 is Dictionary or (_t64 and _t64 == _t64)) else _t64)
				var _t66 = (J.gt((o_3.get("v") if o_3 is Dictionary else J.g(o_3, "v")), 0.0) if (_t65 is Array or _t65 is Dictionary or (_t65 and _t65 == _t65)) else _t65)
				return (J.eq(J.typeof_((o_3.get("day") if o_3 is Dictionary else J.g(o_3, "day"))), "number") if (_t66 is Array or _t66 is Dictionary or (_t66 and _t66 == _t66)) else _t66)
			var okv = _f63
			for k_22 in J.iter(L_GameGateRules.REC_NUM):
				if (J.has_key(R0, k_22) and not J.t(J.fcall(okv, [J.gi(R0, k_22)]))):
					J.del(R0, k_22)
					pass
				pass
			if J.has_key(R0, "riftF"):
				if not J.t(J.fcall(obj, [(R0.get("riftF") if R0 is Dictionary else J.g(R0, "riftF"))])):
					J.del(R0, "riftF")
					pass
				else:
					for m_14 in J.iter(J.call_static("Object", "keys", [(R0.get("riftF") if R0 is Dictionary else J.g(R0, "riftF"))])):
						var o_4 = J.gi((R0.get("riftF") if R0 is Dictionary else J.g(R0, "riftF")), m_14)
						if ((((not (J.n(m_14) >= 1.0) or not J.t(J.fcall(obj, [o_4]))) or not J.gt((o_4.get("t") if o_4 is Dictionary else J.g(o_4, "t")), 0.0)) or (not J.eq(J.typeof_((o_4.get("day") if o_4 is Dictionary else J.g(o_4, "day"))), "number"))) or not J.ge((o_4.get("d") if o_4 is Dictionary else J.g(o_4, "d")), J.n(m_14))):
							J.del((R0.get("riftF") if R0 is Dictionary else J.g(R0, "riftF")), m_14)
							pass
						pass
					pass
				pass
			if J.has_key(R0, "fast"):
				if not J.t(J.fcall(obj, [(R0.get("fast") if R0 is Dictionary else J.g(R0, "fast"))])):
					J.del(R0, "fast")
					pass
				else:
					for di in J.iter(J.call_static("Object", "keys", [(R0.get("fast") if R0 is Dictionary else J.g(R0, "fast"))])):
						var o_5 = J.gi((R0.get("fast") if R0 is Dictionary else J.g(R0, "fast")), di)
						if (((not J.t(J.gi(L_GameData.RK, di)) or not J.t(J.fcall(obj, [o_5]))) or not J.gt((o_5.get("t") if o_5 is Dictionary else J.g(o_5, "t")), 0.0)) or (not J.eq(J.typeof_((o_5.get("day") if o_5 is Dictionary else J.g(o_5, "day"))), "number"))):
							J.del((R0.get("fast") if R0 is Dictionary else J.g(R0, "fast")), di)
							pass
						pass
					pass
				pass
			if J.has_key(R0, "sec"):
				if not J.t(J.fcall(obj, [(R0.get("sec") if R0 is Dictionary else J.g(R0, "sec"))])):
					J.del(R0, "sec")
					pass
				else:
					for i_3 in J.iter(J.call_static("Object", "keys", [(R0.get("sec") if R0 is Dictionary else J.g(R0, "sec"))])):
						if (not J.t(J.gi(L_GameData.SECRET, i_3)) or (not J.eq(J.typeof_(J.gi((R0.get("sec") if R0 is Dictionary else J.g(R0, "sec")), i_3)), "number"))):
							J.del((R0.get("sec") if R0 is Dictionary else J.g(R0, "sec")), i_3)
							pass
						pass
					pass
				pass
			for k_23 in J.iter(J.call_static("Object", "keys", [R0])):
				if (not J.mc_includes(L_GameGateRules.REC_NUM, k_23) and not J.mc_includes(["fast", "sec", "riftF"], k_23)):
					J.del(R0, k_23)
					pass
				pass
			pass
		pass
	if J.has_key(g[0], "pages"):
		J.sk(g[0], "pages", J.m_max_v([0.0, J.m_min_v([(float(L_GameFaithStory.LORE_PAGES.size()) if L_GameFaithStory.LORE_PAGES is Array else J.length_(L_GameFaithStory.LORE_PAGES)), J.m_floor(num(J.g(g[0], "pages"), 0.0))])]))
		pass
	if (J.has_key(g[0], "omen") and not ((J.t(J.fcall(obj, [J.g(g[0], "omen")])) and J.eq(J.typeof_(J.g(J.g(g[0], "omen"), "day")), "number")) and ((J.g(J.g(g[0], "omen"), "id") == null) or J.t(J.gi(L_GameGateRules.OMENS, J.g(J.g(g[0], "omen"), "id")))))):
		J.del(g[0], "omen")
		pass
	if J.has_key(g[0], "sbPity"):
		if not J.t(J.fcall(obj, [J.g(g[0], "sbPity")])):
			J.del(g[0], "sbPity")
			pass
		else:
			for di_1 in J.iter(J.call_static("Object", "keys", [J.g(g[0], "sbPity")])):
				var v_3 = J.gi(J.g(g[0], "sbPity"), di_1)
				if ((not J.t(J.gi(L_GameData.RK, di_1)) or (not J.eq(J.typeof_(v_3), "number"))) or not J.ge(v_3, 0.0)):
					J.del(J.g(g[0], "sbPity"), di_1)
					pass
				else:
					J.si(J.g(g[0], "sbPity"), di_1, J.m_min_v([1000.0, J.m_floor(v_3)]))
					pass
				pass
			pass
		pass
	for k_24 in J.iter(["heat", "heatMax"]):
		if not J.t(J.fcall(obj, [J.gi(g[0], k_24)])):
			J.si(g[0], k_24, {})
			pass
		for di_2 in J.iter(J.call_static("Object", "keys", [J.gi(g[0], k_24)])):
			var v_4 = J.gi(J.gi(g[0], k_24), di_2)
			if ((not J.t(J.gi(L_GameData.RK, di_2)) or (not J.eq(J.typeof_(v_4), "number"))) or not J.ge(v_4, 0.0)):
				J.del(J.gi(g[0], k_24), di_2)
				pass
			else:
				J.si(J.gi(g[0], k_24), di_2, J.m_min_v([((float(L_GameGateRules.HEAT.size()) if L_GameGateRules.HEAT is Array else J.length_(L_GameGateRules.HEAT)) - 1.0), J.m_floor(v_4)]))
				pass
			pass
		pass
	var q_1 = (J.g(g[0], "siege") if J.t(J.fcall(obj, [J.g(g[0], "siege")])) else {})
	J.sk(g[0], "siege", {"next": J.m_max_v([0.0, J.m_floor(num((q_1.get("next") if q_1 is Dictionary else J.g(q_1, "next")), 0.0))]), "pending": (not not J.t((q_1.get("pending") if q_1 is Dictionary else J.g(q_1, "pending")))), "dmg": ((q_1.get("dmg") if q_1 is Dictionary else J.g(q_1, "dmg")) if (J.t(J.gi(L_GamePhasesTown.BUILD, (q_1.get("dmg") if q_1 is Dictionary else J.g(q_1, "dmg")))) and J.ge(J.gi(J.g(g[0], "build"), (q_1.get("dmg") if q_1 is Dictionary else J.g(q_1, "dmg"))), 1.0)) else null), "warned": J.m_max_v([0.0, J.m_floor(num((q_1.get("warned") if q_1 is Dictionary else J.g(q_1, "warned")), 0.0))])})
	if J.t(J.g(J.g(g[0], "siege"), "pending")):
		if (J.t(J.gi(L_GamePhasesTown.BUILD, (q_1.get("guard") if q_1 is Dictionary else J.g(q_1, "guard")))) and J.ge(J.gi(J.g(g[0], "build"), (q_1.get("guard") if q_1 is Dictionary else J.g(q_1, "guard"))), 1.0)):
			J.sk(J.g(g[0], "siege"), "guard", (q_1.get("guard") if q_1 is Dictionary else J.g(q_1, "guard")))
			pass
		if J.call_static("Array", "isArray", [(q_1.get("wall") if q_1 is Dictionary else J.g(q_1, "wall"))]):
			var _f67 = func(u_1 = null):
				return J.call_static("Number", "isInteger", [u_1])
			J.sk(J.g(g[0], "siege"), "wall", J.mc_slice(J.mc_filter((q_1.get("wall") if q_1 is Dictionary else J.g(q_1, "wall")), _f67), 0.0, L_GamePhasesTown.SIEGE_WALL))
			pass
		pass
	L_GameSiege2.stierFix(J.g(g[0], "siege"), q_1)
	J.sk(g[0], "siege", L_GameNemesis.keepOrder(q_1, J.g(g[0], "siege")))
	var c_1 = J.g(J.g(g[0], "player"), "cmd")
	if (not (hadCmd is Array or hadCmd is Dictionary or (hadCmd and hadCmd == hadCmd)) or not ((((J.t(J.fcall(obj, [c_1])) and J.ge((c_1.get("a") if c_1 is Dictionary else J.g(c_1, "a")), 0.0)) and J.ge((c_1.get("h") if c_1 is Dictionary else J.g(c_1, "h")), 0.0)) and J.is_finite_((c_1.get("a") if c_1 is Dictionary else J.g(c_1, "a")))) and J.is_finite_((c_1.get("h") if c_1 is Dictionary else J.g(c_1, "h"))))):
		J.sk(J.g(g[0], "player"), "cmd", cmdPow((J.g(g[0], "army") if J.call_static("Array", "isArray", [J.g(g[0], "army")]) else [])))
		pass
	else:
		J.sk(J.g(g[0], "player"), "cmd", {"a": J.m_round((c_1.get("a") if c_1 is Dictionary else J.g(c_1, "a"))), "h": J.m_round((c_1.get("h") if c_1 is Dictionary else J.g(c_1, "h")))})
		pass
	var _f68 = func(b_1 = null):
		var _t69 = J.fcall(obj, [b_1])
		var _t70 = (J.gi(L_GamePhasesTown.BOUNTIES, (b_1.get("id") if b_1 is Dictionary else J.g(b_1, "id"))) if (_t69 is Array or _t69 is Dictionary or (_t69 and _t69 == _t69)) else _t69)
		var _t71 = (J.eq(J.typeof_((b_1.get("n") if b_1 is Dictionary else J.g(b_1, "n"))), "number") if (_t70 is Array or _t70 is Dictionary or (_t70 and _t70 == _t70)) else _t70)
		var _t72 = (J.eq(J.typeof_((b_1.get("base") if b_1 is Dictionary else J.g(b_1, "base"))), "number") if (_t71 is Array or _t71 is Dictionary or (_t71 and _t71 == _t71)) else _t71)
		var _t73 = (J.fcall(obj, [(b_1.get("rw") if b_1 is Dictionary else J.g(b_1, "rw"))]) if (_t72 is Array or _t72 is Dictionary or (_t72 and _t72 == _t72)) else _t72)
		return (J.eq(J.typeof_((b_1.get("claimed") if b_1 is Dictionary else J.g(b_1, "claimed"))), "boolean") if (_t73 is Array or _t73 is Dictionary or (_t73 and _t73 == _t73)) else _t73)
	var okB = _f68
	J.sk(g[0], "bounty", (J.g(g[0], "bounty") if (((J.t(J.fcall(obj, [J.g(g[0], "bounty")])) and J.eq(J.typeof_(J.g(J.g(g[0], "bounty"), "day")), "number")) and J.call_static("Array", "isArray", [J.g(J.g(g[0], "bounty"), "list")])) and J.mc_every(J.g(J.g(g[0], "bounty"), "list"), okB)) else null))
	L_GamePhasesTown.memorialFix(g[0])
	L_GameMarks.mkFix(g[0])
	L_GameDeep.dpFix(g[0])
	L_GameDead.dmFix(g[0])
	L_GamePacing.unlkFix(g[0])
	L_GameNemesis.nemFix(g[0])
	L_GameModes.modesFix(g[0])
	L_GamePlaylog.codeFix(g[0])
	L_GameCollection.inscFix(g[0])
	L_GameCollection.collFix(g[0])
	L_GameCollection.cosFix(g[0])
	L_GameLost.lostFix(g[0])
	L_GameMap.mapFix(g[0])
	L_GameVillages.vilFix(g[0])
	L_GamePhyl.phylFix(P_)
	L_GameWorkshop.consFix(g[0])
	L_GameLines.lineFix(g[0])
	L_GameGarden.gardenFix(g[0])
	L_GameAppr.heirFix(g[0])
	L_GameWx.wxFix(g[0])
	L_GameSpirit.spiritFix(g[0])
	L_GameSpirit.spellFix(g[0])
	L_GamePit.pitFix(g[0])
	L_GameScars.scarFix(g[0])
	L_GameCrypt.cryptFix(g[0])
	L_GameResearch.rsFix(g[0])
	L_GamePhasesTown.loadoutsFix(g[0])
	L_GameBoard.boardFix(g[0])
	L_GamePurse.purseFix(g[0])
	L_GameSpokes.spkFix(g[0])
	L_GameRivalTrials.rivalFix(g[0])
	J.sk(g[0], "ally", L_GameRivalArc.allyFix(J.g(g[0], "ally")))
	L_GameRivalTrials.trialsFix(g[0])
	L_GameFaithStory.bondsFix(g[0])
	L_GameFaithStory.chainsFix(g[0])
	return g[0]

static func validSave(g = null):
	return (not not J.t(normalizeSave(g)))

static func applyLoaded(g = null):
	L_GameData.S = g
	syncArmy()
	cmdSync()   # the hero's share of the army as it stands now, not as the file's old numbers had it (max HP fell at the first press)
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	if P_ is Dictionary: P_["hp"] = (J.m_min_v([(P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), pMax()]) if J.gt((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), 0.0) else pMax())
	else: J.sk(P_, "hp", (J.m_min_v([(P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), pMax()]) if J.gt((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), 0.0) else pMax()))
	if P_ is Dictionary: P_["mana"] = L_GameData.clamp_((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), 0.0, pMana())
	else: J.sk(P_, "mana", L_GameData.clamp_((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), 0.0, pMana()))
	var _f1 = func(m = null):
		if m is Dictionary: m["hp"] = L_GameData.clamp_((m.get("hp") if m is Dictionary else J.g(m, "hp")), 1.0, (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")))
		else: J.sk(m, "hp", L_GameData.clamp_((m.get("hp") if m is Dictionary else J.g(m, "hp")), 1.0, (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))))
	J.mc_forEach((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)
	var _f2 = func(m_1 = null):
		if m_1 is Dictionary: m_1["hp"] = (m_1.get("maxHp") if m_1 is Dictionary else J.g(m_1, "maxHp"))
		else: J.sk(m_1, "hp", (m_1.get("maxHp") if m_1 is Dictionary else J.g(m_1, "maxHp")))
	J.mc_forEach(L_GamePhasesTown.benched(), _f2)
	var _f3 = func(m_2 = null):
		var _t4 = (not J.is_finite_((m_2.get("maxHp") if m_2 is Dictionary else J.g(m_2, "maxHp"))))
		return (_t4 if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else (not J.is_finite_((m_2.get("atk") if m_2 is Dictionary else J.g(m_2, "atk")))))
	if (not J.is_finite_(pMax()) or J.mc_some(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), L_GamePhasesTown.benched()), _f3)):
		J.throw_(J.new_obj("Error", ["bad numbers"]))
		return null
	if J.le((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 0.0):
		endDay()
		pass
	else:
		L_GamePhasesTown.siegeTick()
		pass

static func slotRead(i = null):
	var _xs1 = J.exc_save()
	var r = J.call_static("localStorage", "getItem", [slotKey(i)])
	pass
	if J.exc == null:
		if not (r is Array or r is Dictionary or (r and r == r)):
			return null
		pass
		if J.exc == null:
			var g = J.call_static("JSON", "parse", [r])
			pass
			if J.exc == null:
				return (g if J.t(validSave((g.get("data") if g is Dictionary else J.g(g, "data")))) else null)
	if J.exc != null:
		var _e = J.exc_take()
		return null
	J.exc_restore(_xs1)

static func slotWrite(i = null):
	if ((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or J.t(L_GameModes.ironOn())):
		return false
	var _xs1 = J.exc_save()
	if L_GameData.S is Dictionary: L_GameData.S["savedAt"] = J.call_static("Date", "now", [])
	else: J.sk(L_GameData.S, "savedAt", J.call_static("Date", "now", []))
	pass
	if J.exc == null:
		J.call_static("localStorage", "setItem", [slotKey(i), J.call_static("JSON", "stringify", [{"t": J.call_static("Date", "now", []), "data": L_GameData.S}])])
		pass
		if J.exc == null:
			return true
	if J.exc != null:
		var _e = J.exc_take()
		return false
	J.exc_restore(_xs1)

static func slotDelete(i = null):
	var _xs1 = J.exc_save()
	J.call_static("localStorage", "removeItem", [slotKey(i)])
	pass
	if J.exc != null:
		var _e = J.exc_take()
		pass
	J.exc_restore(_xs1)

static func adoptSave(g = null):
	var n = normalizeSave(g)
	if not (n is Array or n is Dictionary or (n and n == n)):
		return false
	var prev = L_GameData.S
	var _xs1 = J.exc_save()
	applyLoaded(n)
	pass
	if J.exc != null:
		var _e = J.exc_take()
		L_GameData.S = prev
		return false
	J.exc_restore(_xs1)
	J.fcall(save, [])
	return true

static func slotLoad(i = null):
	var g = slotRead(i)
	return (adoptSave((g.get("data") if g is Dictionary else J.g(g, "data"))) if (g is Array or g is Dictionary or (g and g == g)) else false)

static func exportCode():
	var _xs1 = J.exc_save()
	return (J.s(CODE_TAG) + J.btoa(J.js_unescape(J.uri_enc(J.call_static("JSON", "stringify", [L_GameData.S])))))

static func importCode(txt = null):
	var _xs1 = J.exc_save()
	txt = J.mc_replace((txt if (txt is Array or txt is Dictionary or (txt and txt == txt)) else ""), J.re("\\s+", "g"), "")
	pass
	if J.exc == null:
		if (not J.eq(J.mc_indexOf(txt, CODE_TAG), 0.0)):
			return false
		pass
		if J.exc == null:
			var g = J.call_static("JSON", "parse", [J.uri_dec(J.js_escape(J.atob(J.mc_slice(txt, (float(CODE_TAG.size()) if CODE_TAG is Array else J.length_(CODE_TAG))))))])
			pass
			if J.exc == null:
				return adoptSave(g)
	if J.exc != null:
		var _e = J.exc_take()
		return false
	J.exc_restore(_xs1)

static func storageOk():
	var _xs1 = J.exc_save()
	J.call_static("localStorage", "setItem", ["lotd-test", "1"])
	pass
	if J.exc == null:
		J.call_static("localStorage", "removeItem", ["lotd-test"])
		pass
		if J.exc == null:
			return true
	if J.exc != null:
		var _e = J.exc_take()
		return false
	J.exc_restore(_xs1)

static func loadGame():
	var raw = null
	var _xs1 = J.exc_save()
	raw = J.call_static("localStorage", "getItem", [L_GameData.SAVE_KEY])
	pass
	if J.exc != null:
		var _e = J.exc_take()
		pass
	J.exc_restore(_xs1)
	if (raw is Array or raw is Dictionary or (raw and raw == raw)):
		var _xs2 = J.exc_save()
		var g = normalizeSave(J.call_static("JSON", "parse", [raw]))
		pass
		if J.exc == null:
			if (g is Array or g is Dictionary or (g and g == g)):
				applyLoaded(g)
				return null
			pass
		if J.exc != null:
			var _e_1 = J.exc_take()
			pass
		J.exc_restore(_xs2)
		var _xs3 = J.exc_save()
		J.call_static("localStorage", "setItem", [(J.s(L_GameData.SAVE_KEY) + "-broken"), raw])
		pass
		if J.exc != null:
			var _e_2 = J.exc_take()
			pass
		J.exc_restore(_xs3)
		pass
	newGame()
	if (raw is Array or raw is Dictionary or (raw and raw == raw)):
		var bak = false
		var _xs4 = J.exc_save()
		bak = (not not J.t(J.call_static("localStorage", "getItem", [bakKey(1.0)])))
		pass
		if J.exc != null:
			var _e_3 = J.exc_take()
			pass
		J.exc_restore(_xs4)
		notify(((("Your saved game could not be read, so a new one was started. The old data was kept in this browser under \"" + J.s(L_GameData.SAVE_KEY)) + "-broken\".") + (" An earlier autosave can be restored in Settings, under Earlier autosaves." if (bak is Array or bak is Dictionary or (bak and bak == bak)) else "")), "bad")
		pass

static func T_(k = null):
	var _t1 = (J.gi((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), k) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else (L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")))
	return (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else 0.0)

static func L_(k = null):
	var _t1 = (J.gi((L_GameData.S.get("life") if L_GameData.S is Dictionary else J.g(L_GameData.S, "life")), k) if J.t((L_GameData.S.get("life") if L_GameData.S is Dictionary else J.g(L_GameData.S, "life"))) else (L_GameData.S.get("life") if L_GameData.S is Dictionary else J.g(L_GameData.S, "life")))
	return (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else 0.0)

static func roll3():
	var _f1 = func(it = null):
		var _t2 = ((not J.t(J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "uq"))) if J.t((J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))) if (it is Array or it is Dictionary or (it and it == it)) else it)) else (J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))) if (it is Array or it is Dictionary or (it and it == it)) else it))
		var _t3 = (J.eq(J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "tier"), 4.0) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
		return ((J.length_((it.get("ro") if it is Dictionary else J.g(it, "ro"))) >= 3.0) if J.t(((it.get("ro") if it is Dictionary else J.g(it, "ro")) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)) else ((it.get("ro") if it is Dictionary else J.g(it, "ro")) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3))
	return J.mc_some(J.mc_concat((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), J.call_static("Object", "values", [(L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip"))])), _f1)

static func recFast(n = null):
	var _t1 = (J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "fast") if J.t((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec"))) else (L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")))
	var _f2 = func(o = null):
		return (J.le((o.get("t") if o is Dictionary else J.g(o, "t")), n) if (o is Array or o is Dictionary or (o and o == o)) else o)
	return J.mc_some(J.call_static("Object", "values", [(_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else {})]), _f2)

static func masteredN(ids = null):
	var _f1 = func(n = null):
		var t = L_GameData.masteryOf(n)
		return (J.mc_includes(ids, (t.get("id") if t is Dictionary else J.g(t, "id"))) if J.t((not not (t is Array or t is Dictionary or (t and t == t)))) else (not not (t is Array or t is Dictionary or (t and t == t))))
	return J.length_(J.mc_filter(allNames(), _f1))

static func buffTxt(b = null):
	var _f1 = func(k = null):
		if (k is String and k == "margin"):
			return L_GameAbbey.MARGIN_TXT
		var L___ = (J.gi(TBUFF_L, k) if J.t(J.gi(TBUFF_L, k)) else J.gi(L_GameData.STATL, k))
		var neg = (not J.eq(J.lt(J.gi(b, k), 0.0), J.lt(((L___[2] if L___ is Array and L___.size() > 2 else J.gi(L___, 2.0)) if J.t((L___[2] if L___ is Array and L___.size() > 2 else J.gi(L___, 2.0))) else 1.0), 0.0)))
		return ((((("&minus;" if (neg is Array or neg is Dictionary or (neg and neg == neg)) else "+") + J.s(J.m_abs(J.gi(b, k)))) + J.s((L___[1] if L___ is Array and L___.size() > 1 else J.gi(L___, 1.0)))) + " ") + J.s((L___[0] if L___ is Array and L___.size() > 0 else J.gi(L___, 0.0))))
	return J.mc_join(J.mc_map(J.call_static("Object", "keys", [(b if (b is Array or b is Dictionary or (b and b == b)) else {})]), _f1), ", ")

static func titleB(k = null):
	var id = (J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "sel") if J.t(((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)) else ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S))
	var _t1 = (J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), id) if J.t((J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got") if (id is Array or id is Dictionary or (id and id == id)) else id)) else (J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got") if (id is Array or id is Dictionary or (id and id == id)) else id))
	var t = (J.gi(TITLE, id) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	return ((J.gi((t.get("b") if t is Dictionary else J.g(t, "b")), k) if (t is Array or t is Dictionary or (t and t == t)) else t) if J.t((J.gi((t.get("b") if t is Dictionary else J.g(t, "b")), k) if (t is Array or t is Dictionary or (t and t == t)) else t)) else 0.0)

static func titlesGot():
	return L_Native.titlesGot()

static func titlesGot__js():
	var _f1 = func(n = null, t = null):
		return J.add(n, (1.0 if J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), (t.get("id") if t is Dictionary else J.g(t, "id")))) else 0.0))
	return (J.mc_reduce(TITLES, _f1, 0.0) if (((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"))) else 0.0)

static func titleColB(n = null):
	return J.m_min_v([TCOL_MAX, J.m_floor(J.div(J.n((titlesGot() if (n == null) else n)), J.n(TCOL_STEP)))])

static func titleColTxt(n = null):
	var b = titleColB(n)
	return ((((((("Collection: " + J.s(n)) + "/") + J.s((float(TITLES.size()) if TITLES is Array else J.length_(TITLES)))) + " titles &middot; +") + J.s(b)) + "% gold from kills &middot; ") + (("next at " + J.s((J.n(J.add(b, 1.0)) * J.n(TCOL_STEP)))) if J.lt(b, TCOL_MAX) else "full bonus"))

static func wearTitle(id = null):
	var T___ = (L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))
	if (((J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle") or not (T___ is Array or T___ is Dictionary or (T___ and T___ == T___))) or not J.t((T___.get("got") if T___ is Dictionary else J.g(T___, "got")))) or not J.t(J.gi((T___.get("got") if T___ is Dictionary else J.g(T___, "got")), id))):
		return false
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var _f1 = func():
		if T___ is Dictionary: T___["sel"] = (null if J.eq((T___.get("sel") if T___ is Dictionary else J.g(T___, "sel")), id) else id)
		else: J.sk(T___, "sel", (null if J.eq((T___.get("sel") if T___ is Dictionary else J.g(T___, "sel")), id) else id))
	L_GameRuns.vitals(_f1)
	if P_ is Dictionary: P_["hp"] = J.m_min_v([(P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), pMax()])
	else: J.sk(P_, "hp", J.m_min_v([(P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), pMax()]))
	if P_ is Dictionary: P_["mana"] = J.m_min_v([(P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), pMana()])
	else: J.sk(P_, "mana", J.m_min_v([(P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), pMana()]))
	syncArmy()
	return true

static func tally(k = null, n = null):
	if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
	else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
	J.si((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), k, J.add((J.gi((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), k) if J.t(J.gi((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), k)) else 0.0), (1.0 if (n == null) else n)))

static func titleHidden(t = null):
	return ((not ((((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"))) and J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), (t.get("id") if t is Dictionary else J.g(t, "id")))))) if J.t(J.ge((t.get("r") if t is Dictionary else J.g(t, "r")), HIDDEN_FROM)) else J.ge((t.get("r") if t is Dictionary else J.g(t, "r")), HIDDEN_FROM))

static func titleProg(t = null):
	if not J.t((t.get("prog") if t is Dictionary else J.g(t, "prog"))):
		return null
	var v = 0.0
	var _xs1 = J.exc_save()
	var _t2 = J.m_floor(J.n(J.mc_get((t.get("prog") if t is Dictionary else J.g(t, "prog")))))
	v = J.m_max_v([0.0, (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else 0.0)])
	pass
	if J.exc != null:
		var _e = J.exc_take()
		return null
	J.exc_restore(_xs1)
	return {"v": J.m_min_v([v, J.g((t.get("prog") if t is Dictionary else J.g(t, "prog")), "n")]), "n": J.g((t.get("prog") if t is Dictionary else J.g(t, "prog")), "n")}

static func totalKills():
	var _f1 = func(a = null, b = null):
		return J.add(a, b)
	return J.mc_reduce(J.call_static("Object", "values", [(L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills"))]), _f1, 0.0)

static func allNames():
	var a = []
	var _f1 = func(D_ = null):
		var _f2 = func(m = null):
			return J.mc_push(a, (m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0)))
		J.mc_forEach((D_.get("mobs") if D_ is Dictionary else J.g(D_, "mobs")), _f2)
		J.mc_push(a, J.gi((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")), 0.0))
	J.mc_forEach(L_GameData.DUNGEONS, _f1)
	var _f3 = func(m_1 = null):
		return J.mc_push(a, (m_1[0] if m_1 is Array and m_1.size() > 0 else J.gi(m_1, 0.0)))
	J.mc_forEach(L_GameData.TW_MOBS, _f3)
	var _f4 = func(n = null):
		return J.mc_push(a, n)
	J.mc_forEach(L_GameData.TW_BOSS, _f4)
	return a

static func checkTitles():
	if not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)):
		return null
	var _t1 = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
	if L_GameData.S is Dictionary: L_GameData.S["ti"] = _t1
	else: J.sk(L_GameData.S, "ti", _t1)
	var T____ = _t1
	if T____ is Dictionary: T____["got"] = ((T____.get("got") if T____ is Dictionary else J.g(T____, "got")) if J.t((T____.get("got") if T____ is Dictionary else J.g(T____, "got"))) else {})
	else: J.sk(T____, "got", ((T____.get("got") if T____ is Dictionary else J.g(T____, "got")) if J.t((T____.get("got") if T____ is Dictionary else J.g(T____, "got"))) else {}))
	if T____ is Dictionary: T____["clr"] = ((T____.get("clr") if T____ is Dictionary else J.g(T____, "clr")) if J.t((T____.get("clr") if T____ is Dictionary else J.g(T____, "clr"))) else {})
	else: J.sk(T____, "clr", ((T____.get("clr") if T____ is Dictionary else J.g(T____, "clr")) if J.t((T____.get("clr") if T____ is Dictionary else J.g(T____, "clr"))) else {}))
	if T____ is Dictionary: T____["raised"] = ((T____.get("raised") if T____ is Dictionary else J.g(T____, "raised")) if J.t((T____.get("raised") if T____ is Dictionary else J.g(T____, "raised"))) else 0.0)
	else: J.sk(T____, "raised", ((T____.get("raised") if T____ is Dictionary else J.g(T____, "raised")) if J.t((T____.get("raised") if T____ is Dictionary else J.g(T____, "raised"))) else 0.0))
	if T____ is Dictionary: T____["deaths"] = ((T____.get("deaths") if T____ is Dictionary else J.g(T____, "deaths")) if J.t((T____.get("deaths") if T____ is Dictionary else J.g(T____, "deaths"))) else 0.0)
	else: J.sk(T____, "deaths", ((T____.get("deaths") if T____ is Dictionary else J.g(T____, "deaths")) if J.t((T____.get("deaths") if T____ is Dictionary else J.g(T____, "deaths"))) else 0.0))
	if T____ is Dictionary: T____["claims"] = ((T____.get("claims") if T____ is Dictionary else J.g(T____, "claims")) if J.t((T____.get("claims") if T____ is Dictionary else J.g(T____, "claims"))) else 0.0)
	else: J.sk(T____, "claims", ((T____.get("claims") if T____ is Dictionary else J.g(T____, "claims")) if J.t((T____.get("claims") if T____ is Dictionary else J.g(T____, "claims"))) else 0.0))
	L_GameAbbey.abbeyCheck()
	var _f2 = func(m = null):
		var _f3 = func(sl = null):
			return J.gi((m.get("eq") if m is Dictionary else J.g(m, "eq")), sl)
		return (J.mc_every(L_GameData.GEAR_SLOTS, _f3) if J.t(((m.get("eq") if m is Dictionary else J.g(m, "eq")) if J.t((m.get("armed") if m is Dictionary else J.g(m, "armed"))) else (m.get("armed") if m is Dictionary else J.g(m, "armed")))) else ((m.get("eq") if m is Dictionary else J.g(m, "eq")) if J.t((m.get("armed") if m is Dictionary else J.g(m, "armed"))) else (m.get("armed") if m is Dictionary else J.g(m, "armed"))))
	if J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f2):
		if T____ is Dictionary: T____["fullGear"] = true
		else: J.sk(T____, "fullGear", true)
		pass
	var _f4 = func(it = null):
		return (J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "uq") if J.t((J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))) if (it is Array or it is Dictionary or (it and it == it)) else it)) else (J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))) if (it is Array or it is Dictionary or (it and it == it)) else it))
	if (not J.t((T____.get("hasUq") if T____ is Dictionary else J.g(T____, "hasUq"))) and J.mc_some(J.mc_concat((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), J.call_static("Object", "values", [(L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip"))])), _f4)):
		if T____ is Dictionary: T____["hasUq"] = true
		else: J.sk(T____, "hasUq", true)
		pass
	L_GameGateRules.recArmy()
	L_GameCollection.collCheck()
	var sel0 = (T____.get("sel") if T____ is Dictionary else J.g(T____, "sel"))
	var _t5 = (J.gi((T____.get("got") if T____ is Dictionary else J.g(T____, "got")), (T____.get("sel") if T____ is Dictionary else J.g(T____, "sel"))) if J.t((T____.get("sel") if T____ is Dictionary else J.g(T____, "sel"))) else (T____.get("sel") if T____ is Dictionary else J.g(T____, "sel")))
	var valid = (J.gi(TITLE, (T____.get("sel") if T____ is Dictionary else J.g(T____, "sel"))) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
	var next = [null]
	next[0] = ((T____.get("sel") if T____ is Dictionary else J.g(T____, "sel")) if (valid is Array or valid is Dictionary or (valid and valid == valid)) else null)
	var won = []
	for t in J.iter(TITLES):
		if (J.t(J.gi((T____.get("got") if T____ is Dictionary else J.g(T____, "got")), (t.get("id") if t is Dictionary else J.g(t, "id")))) or J.t(L_GameModes.custEasy())):
			continue
			pass
		var ok = false
		var _xs6 = J.exc_save()
		ok = J.mcall(t, "ok", [])
		pass
		if J.exc != null:
			var _e = J.exc_take()
			pass
		J.exc_restore(_xs6)
		if (ok is Array or ok is Dictionary or (ok and ok == ok)):
			J.si((T____.get("got") if T____ is Dictionary else J.g(T____, "got")), (t.get("id") if t is Dictionary else J.g(t, "id")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			if not J.t(next[0]):
				next[0] = (t.get("id") if t is Dictionary else J.g(t, "id"))
				pass
			J.mc_push(won, t)
			pass
		pass
	if J.eq((float(won.size()) if won is Array else J.length_(won)), 1.0):
		var t_1 = (won[0] if won is Array and won.size() > 0 else J.gi(won, 0.0))
		notify((((("Title earned: " + J.s((t_1.get("name") if t_1 is Dictionary else J.g(t_1, "name")))) + ". ") + J.s(J.g(t_1, "req"))) + (((" Worn, it gives " + J.s(buffTxt((t_1.get("b") if t_1 is Dictionary else J.g(t_1, "b"))))) + ".") if J.t(buffTxt((t_1.get("b") if t_1 is Dictionary else J.g(t_1, "b")))) else "")), "ok")
		pass
	else:
		if ((float(won.size()) if won is Array else J.length_(won)) > 1.0):
			var _f7 = func(t_2 = null):
				return (t_2.get("name") if t_2 is Dictionary else J.g(t_2, "name"))
			notify((((J.s((float(won.size()) if won is Array else J.length_(won))) + " titles earned: ") + J.mc_join(J.mc_map(won, _f7), ", ")) + ". See the Collection page for what each one gives."), "ok")
			pass
	if (J.t((float(won.size()) if won is Array else J.length_(won))) and J.eq(J.typeof_(J.fv(moment)), "function")):
		moment(((J.s((float(won.size()) if won is Array else J.length_(won))) + " titles earned") if ((float(won.size()) if won is Array else J.length_(won)) > 1.0) else ("Title earned: " + J.s(J.g((won[0] if won is Array and won.size() > 0 else J.gi(won, 0.0)), "name")))), "gold", "title")
		pass
	if ((not J.eq(next[0], sel0)) or (sel0 == null)):
		var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
		if T____ is Dictionary: T____["sel"] = sel0
		else: J.sk(T____, "sel", sel0)
		var _f8 = func():
			if T____ is Dictionary: T____["sel"] = next[0]
			else: J.sk(T____, "sel", next[0])
		L_GameRuns.vitals(_f8)
		if P_ is Dictionary: P_["hp"] = J.m_min_v([(P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), pMax()])
		else: J.sk(P_, "hp", J.m_min_v([(P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), pMax()]))
		if P_ is Dictionary: P_["mana"] = J.m_min_v([(P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), pMana()])
		else: J.sk(P_, "mana", J.m_min_v([(P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), pMana()]))
		syncArmy()
		pass

static func titleName():
	var _t1 = (J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "sel") if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else (L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")))
	var t = (J.gi(TITLE, J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "sel")) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	return ((t.get("name") if t is Dictionary else J.g(t, "name")) if (t is Array or t is Dictionary or (t and t == t)) else "")

static func addXp(n = null):
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var _o1 = P_
	var _t2 = J.add((_o1.get("xp") if _o1 is Dictionary else J.g(_o1, "xp")), n)
	if _o1 is Dictionary: _o1["xp"] = _t2
	else: J.sk(_o1, "xp", _t2)
	var ups = [null]
	ups[0] = 0.0
	while J.ge((P_.get("xp") if P_ is Dictionary else J.g(P_, "xp")), J.fcall(L_GameData.need, [(P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl"))])):
		var _o3 = P_
		var _t4 = (J.n((_o3.get("xp") if _o3 is Dictionary else J.g(_o3, "xp"))) - J.n(J.fcall(L_GameData.need, [(P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl"))])))
		if _o3 is Dictionary: _o3["xp"] = _t4
		else: J.sk(_o3, "xp", _t4)
		var _o5 = P_
		var _t6 = J.n((_o5.get("lvl") if _o5 is Dictionary else J.g(_o5, "lvl")))
		if _o5 is Dictionary: _o5["lvl"] = _t6 + 1.0
		else: J.sk(_o5, "lvl", _t6 + 1.0)
		var _o7 = P_
		var _t8 = J.add((_o7.get("pts") if _o7 is Dictionary else J.g(_o7, "pts")), 3.0)
		if _o7 is Dictionary: _o7["pts"] = _t8
		else: J.sk(_o7, "pts", _t8)
		if P_ is Dictionary: P_["sp"] = J.add(((P_.get("sp") if P_ is Dictionary else J.g(P_, "sp")) if J.t((P_.get("sp") if P_ is Dictionary else J.g(P_, "sp"))) else 0.0), 1.0)
		else: J.sk(P_, "sp", J.add(((P_.get("sp") if P_ is Dictionary else J.g(P_, "sp")) if J.t((P_.get("sp") if P_ is Dictionary else J.g(P_, "sp"))) else 0.0), 1.0))
		ups[0] = J.n(ups[0]) + 1.0
		pass
	if J.t(ups[0]):
		J.fcall(L_Scenes.sfx, ["level"])
		moment(("Level " + J.s((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl")))), "gold", "lvl")
		if P_ is Dictionary: P_["hp"] = pMax()
		else: J.sk(P_, "hp", pMax())
		if P_ is Dictionary: P_["mana"] = pMana()
		else: J.sk(P_, "mana", pMana())
		syncArmy()
		var _f9 = func(s = null):
			return (J.le((s.get("lv") if s is Dictionary else J.g(s, "lv")), (P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl"))) if J.t(J.gt((s.get("lv") if s is Dictionary else J.g(s, "lv")), (J.n((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl"))) - J.n(ups[0])))) else J.gt((s.get("lv") if s is Dictionary else J.g(s, "lv")), (J.n((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl"))) - J.n(ups[0]))))
		var _f10 = func(s_1 = null):
			return (s_1.get("name") if s_1 is Dictionary else J.g(s_1, "name"))
		var nu = J.mc_map(J.mc_filter(L_GameSkillsMarket.SKILLS, _f9), _f10)
		notify(((((((((("Level " + J.s((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl")))) + ". +") + J.s((3.0 * J.n(ups[0])))) + " stat points and +") + J.s(ups[0])) + " skill point") + ("s" if J.gt(ups[0], 1.0) else "")) + " to spend.") + (((" New skill: " + J.mc_join(nu, ", ")) + ".") if J.t((float(nu.size()) if nu is Array else J.length_(nu))) else "")), "ok")
		pass
	return ups[0]

static func minionXp(m = null, n = null):
	var _o1 = m
	var _t2 = J.add((_o1.get("xp") if _o1 is Dictionary else J.g(_o1, "xp")), n)
	if _o1 is Dictionary: _o1["xp"] = _t2
	else: J.sk(_o1, "xp", _t2)
	var up = 0.0
	while (J.lt((m.get("lvl") if m is Dictionary else J.g(m, "lvl")), J.add(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 2.0)) and J.ge((m.get("xp") if m is Dictionary else J.g(m, "xp")), L_GameData.mneed((m.get("lvl") if m is Dictionary else J.g(m, "lvl"))))):
		var _o3 = m
		var _t4 = (J.n((_o3.get("xp") if _o3 is Dictionary else J.g(_o3, "xp"))) - J.n(L_GameData.mneed((m.get("lvl") if m is Dictionary else J.g(m, "lvl")))))
		if _o3 is Dictionary: _o3["xp"] = _t4
		else: J.sk(_o3, "xp", _t4)
		var _o5 = m
		var _t6 = J.n((_o5.get("lvl") if _o5 is Dictionary else J.g(_o5, "lvl")))
		if _o5 is Dictionary: _o5["lvl"] = _t6 + 1.0
		else: J.sk(_o5, "lvl", _t6 + 1.0)
		up = J.n(up) + 1.0
		pass
	if J.ge((m.get("lvl") if m is Dictionary else J.g(m, "lvl")), J.add(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 2.0)):
		if m is Dictionary: m["xp"] = J.m_min_v([(m.get("xp") if m is Dictionary else J.g(m, "xp")), (J.n(L_GameData.mneed((m.get("lvl") if m is Dictionary else J.g(m, "lvl")))) - 1.0)])
		else: J.sk(m, "xp", J.m_min_v([(m.get("xp") if m is Dictionary else J.g(m, "xp")), (J.n(L_GameData.mneed((m.get("lvl") if m is Dictionary else J.g(m, "lvl")))) - 1.0)]))
		pass
	if (up is Array or up is Dictionary or (up and up == up)):
		L_GameSkillsMarket.checkEvolve(m)
		syncMinion(m)
		pass
	return up

static func alloc(k = null):
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	if (J.le((P_.get("pts") if P_ is Dictionary else J.g(P_, "pts")), 0.0) or J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")):
		return null
	if not J.has_key((P_.get("stats") if P_ is Dictionary else J.g(P_, "stats")), k):
		return null
	var _f1 = func():
		var _o2 = (P_.get("stats") if P_ is Dictionary else J.g(P_, "stats"))
		var _k3 = k
		var _t4 = J.n(J.gi(_o2, _k3))
		J.si(_o2, _k3, _t4 + 1.0)
		var _o5 = P_
		var _t6 = J.n((_o5.get("pts") if _o5 is Dictionary else J.g(_o5, "pts")))
		if _o5 is Dictionary: _o5["pts"] = _t6 + -1.0
		else: J.sk(_o5, "pts", _t6 + -1.0)
	L_GameRuns.vitals(_f1)

static func questDone():
	var _t1 = (J.ge(J.g((L_GameData.S.get("quest") if L_GameData.S is Dictionary else J.g(L_GameData.S, "quest")), "rooms"), (L_GameData.QUEST.get("rooms") if L_GameData.QUEST is Dictionary else J.g(L_GameData.QUEST, "rooms"))) if J.t(J.ge(J.g((L_GameData.S.get("quest") if L_GameData.S is Dictionary else J.g(L_GameData.S, "quest")), "kills"), (L_GameData.QUEST.get("kills") if L_GameData.QUEST is Dictionary else J.g(L_GameData.QUEST, "kills")))) else J.ge(J.g((L_GameData.S.get("quest") if L_GameData.S is Dictionary else J.g(L_GameData.S, "quest")), "kills"), (L_GameData.QUEST.get("kills") if L_GameData.QUEST is Dictionary else J.g(L_GameData.QUEST, "kills"))))
	return (J.ge(J.g((L_GameData.S.get("quest") if L_GameData.S is Dictionary else J.g(L_GameData.S, "quest")), "clears"), (L_GameData.QUEST.get("clears") if L_GameData.QUEST is Dictionary else J.g(L_GameData.QUEST, "clears"))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)

static func claimQuest():
	if (J.t(J.g((L_GameData.S.get("quest") if L_GameData.S is Dictionary else J.g(L_GameData.S, "quest")), "claimed")) or not J.t(questDone())):
		return null
	if J.t(L_GameDread.ordersOn()):
		if not ((J.t((L_GameData.S.get("orders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "orders"))) and J.eq(J.g((L_GameData.S.get("orders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "orders")), "day"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) and J.t(J.g((L_GameData.S.get("orders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "orders")), "done"))):
			L_GameDread.dayWork()
			pass
		J.sk((L_GameData.S.get("quest") if L_GameData.S is Dictionary else J.g(L_GameData.S, "quest")), "claimed", true)
		return null
	var xp = J.m_round((J.n(J.fcall(L_GameData.need, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")])) * J.n(L_GameData.QUEST_XP)))
	J.sk((L_GameData.S.get("quest") if L_GameData.S is Dictionary else J.g(L_GameData.S, "quest")), "claimed", true)
	var _o1 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var _t2 = J.add((_o1.get("pts") if _o1 is Dictionary else J.g(_o1, "pts")), L_GameData.QUEST_PTS)
	if _o1 is Dictionary: _o1["pts"] = _t2
	else: J.sk(_o1, "pts", _t2)
	addXp(xp)
	if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
	else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
	J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "claims", J.add((J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "claims") if J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "claims")) else 0.0), 1.0))
	notify((((((("Daily quest complete: +" + J.s(L_GameData.QUEST_PTS)) + " stat point") + ("s" if J.gt(L_GameData.QUEST_PTS, 1.0) else "")) + " and +") + J.s(xp)) + " XP."), "ok")

static func endDay():
	if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "siege"):
		return null
	L_GameSkillsMarket.marchRaids()
	if (J.t(J.fcall(L_GamePhasesTown.siegeOpen, [])) and (J.t(J.g(L_GamePhasesTown.sg(), "pending")) or J.t(L_GamePhasesTown.siegeTonight()))):
		L_GamePhasesTown.startSiege()
		return null
	var L____ = L_GameCrypt.cryptNight()
	if (L____ is Array or L____ is Dictionary or (L____ and L____ == L____)):
		L_GameCrypt.CR_DAWN = L____
		pass
	closeDay()

static func closeDay():
	L_GamePlaylog.chSeeded(J.fv(closeDay0), (L_GamePlaylog.CH_SYS.get("dawn") if L_GamePlaylog.CH_SYS is Dictionary else J.g(L_GamePlaylog.CH_SYS, "dawn")), J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0))
	L_GamePlaylog.chHistNote()
	L_GamePlaylog.plogFlush()

static func closeDay0():
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	if (not J.t(J.g((L_GameData.S.get("quest") if L_GameData.S is Dictionary else J.g(L_GameData.S, "quest")), "claimed")) and J.t(questDone())):
		claimQuest()
		pass
	var hon = L_GamePhasesTown.remembered()
	var _o1 = L_GameData.S
	var _t2 = J.n((_o1.get("day") if _o1 is Dictionary else J.g(_o1, "day")))
	if _o1 is Dictionary: _o1["day"] = _t2 + 1.0
	else: J.sk(_o1, "day", _t2 + 1.0)
	L_GameBoard.dawnStart()
	L_GameBoard.dawnSys("nem")
	L_GameNemesis.nemDawn()
	if L_GameData.S is Dictionary: L_GameData.S["watches"] = (J.n(L_GameData.WATCHES) - J.n(L_GameProgression.pactWatch()))
	else: J.sk(L_GameData.S, "watches", (J.n(L_GameData.WATCHES) - J.n(L_GameProgression.pactWatch())))
	if (hon is Array or hon is Dictionary or (hon and hon == hon)):
		syncArmy()
		pass
	if L_GameData.S is Dictionary: L_GameData.S["quest"] = {"kills": 0.0, "rooms": 0.0, "clears": 0.0, "claimed": false}
	else: J.sk(L_GameData.S, "quest", {"kills": 0.0, "rooms": 0.0, "clears": 0.0, "claimed": false})
	L_GameBoard.dawnSys("raid")
	var rr = L_GameExp.resolveRaids()
	L_GamePhasesTown.placeWaiting()
	L_GameBoard.dawnSys("map")
	L_GameMap.mapDawn()
	L_GameBoard.dawnSys("road")
	L_GameRoads.roadsDawn()
	L_GameBoard.dawnSys("vil")
	L_GameVillages.vilDawn()
	L_GameBoard.dawnSys("valley")
	L_GameSpokes.spkDawn()
	L_GameBoard.dawnSys("corr")
	L_GamePhyl.corrDawn()
	L_GameBoard.dawnSys("appr")
	L_GameAppr.apprDawn()
	L_GameBoard.dawnSys("garden")
	L_GameGarden.gardenDawn()
	L_GameBoard.dawnSys("wx")
	L_GameWx.wxDawn()
	L_GameBoard.dawnSys("pit")
	var pm = L_GamePit.pitDawn()
	if (pm is Array or pm is Dictionary or (pm and pm == pm)):
		notify(pm, "info")
		pass
	L_GameBoard.dawnSys("rs")
	L_GameResearch.rsDawn()
	L_GameBoard.dawnSys("crypt")
	if (L_GameCrypt.CR_DAWN is Array or L_GameCrypt.CR_DAWN is Dictionary or (L_GameCrypt.CR_DAWN and L_GameCrypt.CR_DAWN == L_GameCrypt.CR_DAWN)):
		notify(L_GameCrypt.crLine(L_GameCrypt.CR_DAWN), ("ok" if J.t((L_GameCrypt.CR_DAWN.get("won") if L_GameCrypt.CR_DAWN is Dictionary else J.g(L_GameCrypt.CR_DAWN, "won"))) else "bad"))
		L_GameCrypt.CR_DAWN = null
		pass
	L_GameBoard.dawnSys("bond")
	L_GameFaithStory.bondsDawn()
	L_GameBoard.dawnSys("yard")
	L_GameTown2.yardDawn()
	L_GameBoard.dawnSys("emb")
	L_GameTown2.embDawn()
	L_GameBoard.dawnSys("upkeep")
	L_GameDread.upkeepDawn()
	L_GameBoard.dawnSys("dread")
	L_GameDread.dreadDawn()
	L_GameBoard.dawnSys("faith")
	L_GamePantheon.faithDawn()
	L_GameBoard.dawnSys("god")
	L_GamePantheon.godDreadDawn()
	L_GameBoard.dawnSys("omen")
	L_GamePantheon.omenDusk()
	if P_ is Dictionary: P_["hp"] = pMax()
	else: J.sk(P_, "hp", pMax())
	if P_ is Dictionary: P_["mana"] = pMana()
	else: J.sk(P_, "mana", pMana())
	if P_ is Dictionary: P_["shield"] = 0.0
	else: J.sk(P_, "shield", 0.0)
	var _f3 = func(m = null):
		var _t4 = (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))
		if m is Dictionary: m["hp"] = _t4
		else: J.sk(m, "hp", _t4)
		return _t4
	J.mc_forEach((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f3)
	L_GameBoard.dawnSys("day")
	notify(((((((("Day " + J.s((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) + " begins. You have ") + J.s((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")))) + " watches.") + J.s(L_GameSkillsMarket.raidDayLine(rr))) + J.s(L_GameWx.wxDawnLine())) + J.s(L_GamePantheon.forecastLine())))
	L_GameBoard.dawnSys("siege")
	L_GamePhasesTown.siegeTick()
	L_GameBoard.dawnSys("rival")
	L_GameRivalTrials.rivalTick()
	L_GamePacing.unlkTick(true)
	L_GameBoard.dawnEnd()

static func restDay():
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return null
	if L_GameData.S is Dictionary: L_GameData.S["watches"] = 0.0
	else: J.sk(L_GameData.S, "watches", 0.0)
	endDay()

static var _RE1 = J.re("^t\\d+$", "")
static var _RE2 = J.re("^\\w+$", "")

# The bars of the count titles: in the browser they were read out of each title's ok() source text
# (new Function); a Godot lambda has no source text, so they are listed here (same titles, same counts).
const PROG_N := {"m0": 10.0, "m1": 10.0, "m2": 12.0, "m3": 12.0, "m4": 15.0, "m5": 25.0, "tw75": 75.0, "tw200": 200.0, "twruns": 50.0, "c_25": 25.0, "e_shrine": 10.0, "e_pedlar": 10.0, "e_coffer": 15.0, "e_trap": 5.0, "e_strag": 10.0, "s_poison": 200.0, "s_cure": 25.0, "p_25": 25.0, "p_100": 100.0, "k_spear": 100.0, "k_blast": 50.0, "k_chill": 50.0, "k_reap": 100.0, "k_master3": 3.0, "f_crit": 100.0, "f_crit1000": 1000.0, "f_boss25": 25.0, "f_elite100": 100.0, "g_gold": 50000.0, "g_items": 200.0, "g_reforge": 25.0, "g_sold": 100.0, "a_raise500": 500.0, "a_elders": 3.0, "a_raid25": 25.0, "x_hunt": 10.0, "x_clean": 20.0, "x_rally": 100.0, "r_stakes": 5.0, "r_reclaim": 10.0, "f_turncoat": 3.0, "f_weather": 20.0, "r_5": 5.0, "r_15": 15.0, "r_30": 30.0, "as_3": 3.0, "as_6": 6.0, "as_10": 10.0, "as_rw": 6.0, "b_runes": 16.0, "b_sgn": 100.0, "ar_tennames": 10.0, "ar_order": 500.0, "nm_5": 5.0, "nm_15": 15.0, "r_weekly": 10.0, "e_day100": 100.0, "e_runs100": 100.0, "e_rooms1000": 1000.0, "e_lv75": 75.0, "x_clr100": 100.0, "x_allgates": 10.0, "x_flaw10": 10.0, "x_streak10": 10.0, "x_floors500": 500.0, "x_abyss": 30.0, "x_rift25": 25.0, "x_rift50": 50.0, "x_fuse10": 10.0, "x_mlv50": 50.0, "x_omen25": 25.0, "x_mastered25": 25.0, "x_ledger10": 10.0, "x_relics": 6.0, "x_hoard": 25000.0, "x_titles50": 50.0, "x_titles100": 100.0, "k_weak": 500.0, "k_defuse": 25.0, "k_gcbane": 50.0, "i_climb": 100.0, "s_road": 10.0, "s_tiers": 2.0}
static func progOf(id: String) -> Variant:
	match id:
		"m0": return T_("clrN0")
		"m1": return T_("clrN1")
		"m2": return T_("clrN2")
		"m3": return T_("clrN3")
		"m4": return T_("clrN4")
		"m5": return T_("clrN5")
		"tw75": return J.g(J.g(L_GameData.S, "tower"), "best")
		"tw200": return J.g(J.g(L_GameData.S, "tower"), "best")
		"twruns": return T_("twRuns")
		"c_25": return T_("cursed")
		"e_shrine": return T_("shrine")
		"e_pedlar": return T_("pedlar")
		"e_coffer": return T_("coffer")
		"e_trap": return T_("trap")
		"e_strag": return T_("straggler")
		"s_poison": return T_("poisoned")
		"s_cure": return T_("cures")
		"p_25": return T_("drank")
		"p_100": return T_("drank")
		"k_spear": return T_("sk_spear")
		"k_blast": return T_("sk_blast")
		"k_chill": return T_("frozen")
		"k_reap": return T_("sk_reap")
		"k_master3": return J.call_static("Object", "values", [J.g(J.g(L_GameData.S, "player"), "skills")]).filter(func(r): return J.ge(r, L_GameSkillsMarket.SK_MAX)).size()
		"f_crit": return T_("crits")
		"f_crit1000": return T_("crits")
		"f_boss25": return T_("bosses")
		"f_elite100": return T_("elites")
		"g_gold": return L_("gold")
		"g_items": return L_("items")
		"g_reforge": return T_("reforged")
		"g_sold": return T_("soldItems")
		"a_raise500": return T_("raised")
		"a_elders": return J.to_array(J.g(L_GameData.S, "army")).filter(func(m): return J.ge(J.g(m, "stage"), 2.0)).size()
		"a_raid25": return T_("raidWins")
		"x_hunt": return T_("exp_hunt")
		"x_clean": return T_("expClean")
		"x_rally": return T_("rallies")
		"r_stakes": return T_("wagerWins")
		"r_reclaim": return T_("reclaimed")
		"f_turncoat": return T_("converted")
		"f_weather": return T_("godCalls")
		"r_5": return L_GameSkillsMarket.riftBest()
		"r_15": return L_GameSkillsMarket.riftBest()
		"r_30": return L_GameSkillsMarket.riftBest()
		"as_3": return J.g(L_GameData.S, "ngp")
		"as_6": return J.g(L_GameData.S, "ngp")
		"as_10": return J.g(L_GameData.S, "ngp")
		"as_rw": return T_("rewritten")
		"b_runes": return (J.g(L_GameData.S, "runes").size() if J.g(L_GameData.S, "runes") is Array else 0)
		"b_sgn": return T_("sgnCast")
		"ar_tennames": return (J.g(L_GameData.S, "nameLines").size() if J.g(L_GameData.S, "nameLines") is Array else 0)
		"ar_order": return T_("actives")
		"nm_5": return T_("nemSlain")
		"nm_15": return T_("nemSlain")
		"r_weekly": return T_("weekBests")
		"e_day100": return J.g(L_GameData.S, "day")
		"e_runs100": return L_("runs")
		"e_rooms1000": return L_("rooms")
		"e_lv75": return J.g(J.g(L_GameData.S, "player"), "lvl")
		"x_clr100": return L_("clears")
		"x_allgates": return range(int(L_GameData.GATE_N)).map(func(i): return J.n(T_("clrN" + J.s(float(i))))).min()
		"x_flaw10": return T_("flawless")
		"x_streak10": return L_GameGateRules.recV("streak")
		"x_floors500": return T_("floors")
		"x_abyss": return (L_GameSkillsMarket.riftBest() if J.ge(J.g(J.g(L_GameData.S, "tower"), "best"), 150.0) else 0)
		"x_rift25": return T_("riftRuns")
		"x_rift50": return T_("rifts")
		"x_fuse10": return T_("fused")
		"x_mlv50": return L_GameGateRules.recV("mlv")
		"x_omen25": return T_("omenWins")
		"x_mastered25": return masteredN(["mastered","ledgered"])
		"x_ledger10": return masteredN(["ledgered"])
		"x_relics": return J.length_(ownedUniques())
		"x_hoard": return L_GameGateRules.recV("held")
		"x_titles50": return titlesGot()
		"x_titles100": return titlesGot()
		"k_weak": return T_("weakK")
		"k_defuse": return T_("defused")
		"k_gcbane": return T_("gcBane")
		"i_climb": return (J.g(J.g(L_GameData.S, "tower"), "best") if J.t(L_GameModes.ironOn()) else 0)
		"s_road": return T_("roadNorth")
		"s_tiers": return T_("stier5")
	return 0.0

# Translated from src/game-pantheon.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GamePantheon
extends RefCounted

static var VESH_ROT = null
static var FAITH = null
static var GODS = null
static var FAITH_LV = null
static var DEV_STEP = null
static var DEV_RANKS = null
static var DEV_SHRINE = null
static var PROFANE_DECAY = null
static var MORROW_RAISE = null
static var CONVERT_KEEP = null
static var DEED_K = null
static var BOONS = null
static var GRACE_HP = null
static var TITHE_SOULS = null
static var MORROW_STAND = null
static var MORROW_RISE = null
static var MORROW_SCORCH = null
static var VESH_CHILL = null
static var VESH_FROZEN = null
static var VESH_PRES = null
static var ULM_TRO = null
static var ULM_ROT = null
static var ULM_POOL = null
static var CHOIR_SIPH = null
static var CHOIR_SIPH_MAX = null
static var CHOIR_STONE = null
static var CHOIR_STONE_MAX = null
static var CHOIR_REQ = null
static var CHOIR_REQ_MAX = null
static var GOD_OMENS = null
static var CALL_COST = null
static var LONG_HP = null
static var BLOOM_ROT = null
static var CHOIR_NIGHT = null
static var HOSPICE_SHATTER = null
static var BELL_CHOIR = null
static var PROFANE_DREAD = null
static var MORROW_DREAD = null
static var CHOIR_PAY = null
static var ULM_COMM = null
static var CHAPELS = null
static var CAPTAIN_SAYS = null
static var GOD_TOWN = null
static var DEEDS_SPOKE = null
static var DEEDS_SYS = null
static var GODS_REACH_ON = null
static var BOONS2 = null

static func _top():
	VESH_ROT = 3.0
	FAITH = {"hon": {"name": "Morrow, the Last Light", "short": "Morrow", "domain": "Mercy and endings", "type": "fire", "sig": "sun", "vow": (("Never raise more than " + J.s(10.0)) + " bodies in one run."), "about": "The god of the last light at the end of a life. Morrow keeps your body whole and asks for restraint.", "deeds": "A foe slain by fire (1), a minion healed from under 25% HP (2), a gate cleared with no minion lost (10)."}, "vesh": {"name": "Vesh, the Cold Mother", "short": "Vesh", "domain": "Sleep and preservation", "type": "frost", "sig": "snow", "vow": (("Let no bodies rot: " + J.s(VESH_ROT)) + " foes dying Blighted in one run breaks it (your minions' blight counts)."), "about": "She who keeps the dead as they were. Vesh wants your bodies whole and your foes asleep.", "deeds": "A foe frozen (1), a boss frozen (5), a Preserved body raised (5)."}, "ulm": J.data("game_pantheon", "FAITH.ulm"), "choir": J.data("game_pantheon", "FAITH.choir"), "dis": {"name": "The Profane", "short": "the Profane", "domain": "Defiance", "type": "phys", "sig": "horns", "vow": (("None. Devotion is spent fast: it fades " + J.s(5.0)) + " points a day."), "about": "No god at all: spit on the Old Gods and take what the grave owes you.", "deeds": "An elite or boss killed (2). Devotion fades 5 a day."}}
	GODS = ["hon", "vesh", "ulm", "choir", "dis"]
	FAITH_LV = 8.0
	DEV_STEP = 100.0
	DEV_RANKS = 5.0
	DEV_SHRINE = 20.0
	PROFANE_DECAY = 5.0
	MORROW_RAISE = 10.0
	CONVERT_KEEP = 0.5
	DEED_K = {"hon": 0.4, "vesh": 1.0, "ulm": 0.4, "choir": 3.0, "dis": 1.0}
	BOONS = J.data("game_pantheon", "BOONS")
	GRACE_HP = 0.25
	TITHE_SOULS = 3.0
	MORROW_STAND = 0.1
	MORROW_RISE = 0.3
	MORROW_SCORCH = 0.2
	VESH_CHILL = 3.0
	VESH_FROZEN = 1.1
	VESH_PRES = 10.0
	ULM_TRO = 1.15
	ULM_ROT = 1.15
	ULM_POOL = 0.15
	CHOIR_SIPH = 0.01
	CHOIR_SIPH_MAX = 0.1
	CHOIR_STONE = 0.02
	CHOIR_STONE_MAX = 0.1
	CHOIR_REQ = 0.01
	CHOIR_REQ_MAX = 0.15
	var _f1 = func():
		return J.ge(faithRank("vesh"), 1.0)
	var _f2 = func():
		return J.ge(faithRank("vesh"), 5.0)
	var _f3 = func():
		return J.ge(faithRank("ulm"), 1.0)
	var _f4 = func():
		return J.ge(faithRank("ulm"), 5.0)
	var _f5 = func():
		return J.ge(faithRank("choir"), 1.0)
	var _f6 = func():
		return J.ge(faithRank("choir"), 5.0)
	J.mc_push(L_GameFaithStory.STORY, {"act": 2.0, "id": "g_vesh1", "when": _f1, "t": "The Cold Mother", "m": "You knelt in the frost and something vast and patient looked at you without blinking. Vesh does not want your love. She wants your dead kept as they were, and your enemies quiet. You find the cold does not bite you any more."}, {"act": 3.0, "id": "g_vesh5", "when": _f2, "t": "Hibernation", "m": "The Cold Mother has closed your eyes and opened them again. Bosses freeze in your hands now and stay as they were, halfway through a breath. The Ledger writes them down slowly, the way you would write in ice."}, {"act": 2.0, "id": "g_ulm1", "when": _f3, "t": "The Furrow", "m": "Ulm answered with the smell of turned earth. Nothing is wasted in his field: the hide, the heart, the rot. You understand that every trophy you sold was a seed thrown away, and you are a little ashamed."}, {"act": 3.0, "id": "g_ulm5", "when": _f4, "t": "Harvest Home", "m": "The field is full. Every gate you clear now gives twice what it holds, and the rot in your hands is Ulm's own. The farmers in the valley have started leaving their old tools at your gate. You have not asked them why."}, {"act": 2.0, "id": "g_choir1", "when": _f5, "t": "Many voices", "m": "When you swore, every name in the Memorial spoke at once, softly, as if from the next room. The Hollow Choir is made of the silenced. It asks you to drink souls and to remember, and it promises that you will never again be the only voice in the dark."}, {"act": 3.0, "id": "g_choir5", "when": _f6, "t": "Requiem", "m": "The Choir sings through your army now. Every name you carved and every name you lost adds a voice, and the dead fight to the tune. The Ledger has started to hum while you write. You hope it is a hymn."})
	var _f7 = func(id = null):
		var _f8 = func(s = null):
			return J.eq((s.get("id") if s is Dictionary else J.g(s, "id")), id)
		J.si(L_GameFaithStory.STORY_BY, id, J.mc_find(L_GameFaithStory.STORY, _f8))
	J.mc_forEach(["g_vesh1", "g_vesh5", "g_ulm1", "g_ulm5", "g_choir1", "g_choir5"], _f7)
	GOD_OMENS = {"hon": ["paletide", "ashfall"], "vesh": ["soulstorm", "longnight"], "ulm": ["boneharvest", "rotbloom"], "choir": ["eclipse", "choirnight"], "dis": ["bloodmoon", "ironrain"]}
	CALL_COST = DEV_STEP
	LONG_HP = 1.1
	BLOOM_ROT = 0.02
	CHOIR_NIGHT = 1.15
	HOSPICE_SHATTER = 10.0
	BELL_CHOIR = 0.8
	PROFANE_DREAD = 10.0
	MORROW_DREAD = 1.0
	CHOIR_PAY = 1.1
	ULM_COMM = 1.2
	CHAPELS = {"hon": {"name": "Hospice", "d": (("a downed minion shatters " + J.s(HOSPICE_SHATTER)) + "% less often")}, "vesh": {"name": "Ice House", "d": "bodies in the Embalmery never spoil"}, "ulm": {"name": "Granary", "d": "a brew needs one part fewer"}, "choir": {"name": "Bell Choir", "d": (("headstones cost " + J.s(J.m_round(((1.0 - J.n(BELL_CHOIR)) * 100.0)))) + "% less")}, "dis": {"name": "Black Chapel", "d": "your devotion fades half as fast"}}
	CAPTAIN_SAYS = J.data("game_pantheon", "CAPTAIN_SAYS")
	GOD_TOWN = {"hon": (("the dread falls " + J.s(MORROW_DREAD)) + " more each dawn"), "vesh": "a siege's third wave stands frozen for a turn", "ulm": (("commissions pay " + J.s(J.m_round(((J.n(ULM_COMM) - 1.0) * 100.0)))) + "% more gold"), "choir": (("sieges pay " + J.s(J.m_round(((J.n(CHOIR_PAY) - 1.0) * 100.0)))) + "% more gold"), "dis": (("the dread settles " + J.s(PROFANE_DREAD)) + " points higher, so sieges come sooner")}
	DEEDS_SPOKE = {"exp": J.data("game_pantheon", "DEEDS_SPOKE.exp"), "lines": {"hon": ["retire", 10.0, "a minion retired at the Yard"], "vesh": ["pres", 5.0, "an ancestor from a Preserved body"], "ulm": ["garden", 3.0, "a planted body of a 3+ line raised"], "choir": ["anc", 5.0, "an ancestor added"], "dis": ["line8", 10.0, ("a line reaching " + J.s(8.0))]}, "map": {"hon": ["bury", 5.0, "a battlefield buried"], "vesh": ["snow", 1.0, "a walk in the snow"], "ulm": ["dig", 3.0, "a graveyard dug"], "choir": ["sing", 5.0, "a shrine sung at"], "dis": ["desecrate", 5.0, "a shrine desecrated"]}, "nem": J.data("game_pantheon", "DEEDS_SPOKE.nem"), "pit": J.data("game_pantheon", "DEEDS_SPOKE.pit"), "research": J.data("game_pantheon", "DEEDS_SPOKE.research"), "workshop": J.data("game_pantheon", "DEEDS_SPOKE.workshop")}
	DEEDS_SYS = {"exp": "Expeditions", "lines": "Bloodlines", "map": "The valley", "nem": "Nemeses", "pit": "The Pit", "research": "Research", "workshop": "The Workshop"}
	GODS_REACH_ON = true
	BOONS2 = J.data("game_pantheon", "BOONS2")

static func faithOf():
	return (J.g((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "id") if (((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")))) and J.t(J.gi(FAITH, J.g((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "id")))) else null)

static func faithDev():
	return (J.m_max_v([0.0, (J.g((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev") if J.t(J.g((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev")) else 0.0)]) if J.t(faithOf()) else 0.0)

static func faithRank(g = null):
	var id = faithOf()
	if (not (id is Array or id is Dictionary or (id and id == id)) or ((g is Array or g is Dictionary or (g and g == g)) and (not J.eq(g, id)))):
		return 0.0
		pass
	return J.m_min_v([DEV_RANKS, J.m_floor(J.div(J.n(faithDev()), J.n(DEV_STEP)))])

static func devotion():
	return faithRank()

static func blessed(id = null):
	var _t1 = J.eq(faithOf(), id)
	return (J.ge(faithRank(), DEV_RANKS) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)

static func titheSouls():
	if (J.t(blessed("dis")) and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))):
		J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls", J.m_max_v([(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls")) else 0.0), J.m_min_v([soulCap(), TITHE_SOULS])]))
		pass

static func soulCap():
	return J.m_max_v([1.0, J.add((J.n(J.add(L_GameAsc.ultCost(), (1.0 if J.ge(faithRank("dis"), 3.0) else 0.0))) - J.n(L_GameValley.windSoul())), L_GamePhyl.formSouls())])

static func faithBuff(id = null):
	var o = {}
	if (not J.eq(faithOf(), id)):
		return o
		pass
	var k = L_GameTown2.templeBuff()
	var _f1 = func(b = null):
		if J.t((b.get("s") if b is Dictionary else J.g(b, "s"))):
			for s in J.keys((b.get("s") if b is Dictionary else J.g(b, "s"))):
				J.si(o, s, J.add((J.gi(o, s) if J.t(J.gi(o, s)) else 0.0), J.gi((b.get("s") if b is Dictionary else J.g(b, "s")), s)))
				pass
			pass
	J.mc_forEach(J.mc_slice(J.gi(BOONS, id), 0.0, faithRank()), _f1)
	for s_1 in J.keys(o):
		J.si(o, s_1, J.m_round((J.n(J.gi(o, s_1)) * J.n((k if J.gt(J.gi(o, s_1), 0.0) else 1.0)))))
		pass
	return o

static func faithB(k = null):
	var id = faithOf()
	var _t2 = null
	if (id is Array or id is Dictionary or (id and id == id)):
		var _t3 = J.gi(faithBuff(id), k)
		_t2 = (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else 0.0)
	else:
		_t2 = 0.0
	return _t2

static func renounceCost():
	return (100.0 * J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")))

static func swear(id = null):
	if ((((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or not J.t(J.gi(FAITH, id))) or J.t(faithOf())) or not J.t(L_GamePhasesTown.faithOpen())):
		return false
		pass
	var _f1 = func():
		if L_GameData.S is Dictionary: L_GameData.S["faith"] = {"id": id, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "dev": (DEV_STEP if J.t(L_GameAbbey.hasInsc("faithful")) else 0.0), "dd": 0.0, "dday": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "vb": 0.0, "cv": 0.0}
		else: J.sk(L_GameData.S, "faith", {"id": id, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "dev": (DEV_STEP if J.t(L_GameAbbey.hasInsc("faithful")) else 0.0), "dd": 0.0, "dday": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "vb": 0.0, "cv": 0.0})
	L_GameRuns.vitals(_f1)
	L_GamePlayer.tally("sworn")
	L_GamePlayer.tally(("sw_" + J.s(id)))
	return true

static func renounce():
	if ((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or not J.t(faithOf())):
		return false
		pass
	var c = renounceCost()
	if J.lt(J.g(L_GameData.S, "gold"), c):
		return false
		pass
	var _o1 = L_GameData.S
	var _t2 = (J.n(J.g(_o1, "gold")) - J.n(c))
	J.sk_acc(_o1, "gold", _t2)
	L_GamePlayer.tally("renounced")
	var _f3 = func():
		J.del(L_GameData.S, "faith")
	L_GameRuns.vitals(_f3)
	J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", J.m_min_v([J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), L_GamePlayer.pMax()]))
	return true

static func deed(g = null, pts = null):
	var id = faithOf()
	if ((not (id is Array or id is Dictionary or (id and id == id)) or (not J.eq(id, g))) or not J.gt(pts, 0.0)):
		return 0.0
		pass
	var f = (L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith"))
	var r0 = faithRank()
	var p = ((((J.n(pts) * J.n(J.gi(DEED_K, id))) * J.n(L_GameTown2.templeDev())) * J.n(L_GameCollection.inscFaith())) * J.n(L_GameWx.wxDeed(id)))
	if (not J.eq((f.get("dday") if f is Dictionary else J.g(f, "dday")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))):
		if f is Dictionary: f["dday"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
		else: J.sk(f, "dday", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
		if f is Dictionary: f["dd"] = 0.0
		else: J.sk(f, "dd", 0.0)
		pass
	if f is Dictionary: f["dev"] = J.add(((f.get("dev") if f is Dictionary else J.g(f, "dev")) if J.t((f.get("dev") if f is Dictionary else J.g(f, "dev"))) else 0.0), p)
	else: J.sk(f, "dev", J.add(((f.get("dev") if f is Dictionary else J.g(f, "dev")) if J.t((f.get("dev") if f is Dictionary else J.g(f, "dev"))) else 0.0), p))
	var _o1 = f
	var _t2 = J.add((_o1.get("dd") if _o1 is Dictionary else J.g(_o1, "dd")), p)
	if _o1 is Dictionary: _o1["dd"] = _t2
	else: J.sk(_o1, "dd", _t2)
	L_GamePlayer.tally("devPts", p)
	var r1 = faithRank()
	if J.gt(r1, r0):
		var _f3 = func():
			pass
		L_GameRuns.vitals(_f3)
		L_GamePlayer.tally("rankUps")
		var b = J.gi(J.gi(BOONS, id), (J.n(r1) - 1.0))
		L_GamePlayer.notify((((((J.mc_replace(J.g(J.gi(FAITH, id), "short"), _RE0, "The ") + " grants you rank ") + J.s(r1)) + ": ") + J.s((b.get("t") if b is Dictionary else J.g(b, "t")))) + "."), "ok")
		if ((r1 is float and r1 == 1.0) or J.eq(r1, DEV_RANKS)):
			L_GameFaithStory.unlockStory(godStory(id, r1), ((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")) if (J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")) else null))
			pass
		if J.eq(r1, DEV_RANKS):
			L_GamePlayer.tally(("r5_" + J.s(id)))
			pass
		pass
	return p

static func vowBreak(g = null, why = null):
	var id = faithOf()
	if ((not (id is Array or id is Dictionary or (id and id == id)) or (not J.eq(id, g))) or (id is String and id == "dis")):
		return false
		pass
	var f = (L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith"))
	if J.eq((f.get("vb") if f is Dictionary else J.g(f, "vb")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))):
		return false
		pass
	var r0 = faithRank()
	if f is Dictionary: f["vb"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
	else: J.sk(f, "vb", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
	if f is Dictionary: f["dev"] = J.m_max_v([0.0, ((J.n(((f.get("dev") if f is Dictionary else J.g(f, "dev")) if J.t((f.get("dev") if f is Dictionary else J.g(f, "dev"))) else 0.0)) - J.n((((f.get("dd") if f is Dictionary else J.g(f, "dd")) if J.t((f.get("dd") if f is Dictionary else J.g(f, "dd"))) else 0.0) if J.eq((f.get("dday") if f is Dictionary else J.g(f, "dday")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) else 0.0))) - J.n(DEV_STEP))])
	else: J.sk(f, "dev", J.m_max_v([0.0, ((J.n(((f.get("dev") if f is Dictionary else J.g(f, "dev")) if J.t((f.get("dev") if f is Dictionary else J.g(f, "dev"))) else 0.0)) - J.n((((f.get("dd") if f is Dictionary else J.g(f, "dd")) if J.t((f.get("dd") if f is Dictionary else J.g(f, "dd"))) else 0.0) if J.eq((f.get("dday") if f is Dictionary else J.g(f, "dday")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) else 0.0))) - J.n(DEV_STEP))]))
	if f is Dictionary: f["dd"] = 0.0
	else: J.sk(f, "dd", 0.0)
	if f is Dictionary: f["dday"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
	else: J.sk(f, "dday", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
	L_GamePlayer.tally("vowsBroken")
	if J.lt(faithRank(), r0):
		var _f1 = func():
			pass
		L_GameRuns.vitals(_f1)
		pass
	var m = ((("You broke your vow to " + J.s(J.g(J.gi(FAITH, id), "short"))) + (((" (" + J.s(why)) + ")") if (why is Array or why is Dictionary or (why and why == why)) else "")) + ". You lose a rank of devotion and today's.")
	if ((J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events"))) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")):
		J.fcall(L_GameRuns.log_, [m, "bad"])
		pass
	else:
		L_GamePlayer.notify(m, "bad")
		pass
	return true

static func vowWarn(k = null):
	var _t6 = null
	if (k is String and k == "raise"):
		var _t7 = (J.eq(faithOf(), "hon") and (not not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))))
		var _t8 = (J.ge((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "raised") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "raised")) else 0.0), MORROW_RAISE) if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else _t7)
		_t6 = ((not J.eq(J.g((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "vb"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) if (_t8 is Array or _t8 is Dictionary or (_t8 and _t8 == _t8)) else _t8)
	else:
		_t6 = ((J.eq(faithOf(), "ulm") and (not J.eq(J.g((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "vb"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))) if (k is String and k == "sell") else false)
	return _t6

static func faithDawn():
	var f = (L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith"))
	if (not (f is Array or f is Dictionary or (f and f == f)) or (not J.eq(faithOf(), "dis"))):
		return null
		pass
	var r0 = faithRank()
	if f is Dictionary: f["dev"] = J.m_max_v([0.0, (J.n(((f.get("dev") if f is Dictionary else J.g(f, "dev")) if J.t((f.get("dev") if f is Dictionary else J.g(f, "dev"))) else 0.0)) - (J.n(profDecay()) * J.n(profTown())))])
	else: J.sk(f, "dev", J.m_max_v([0.0, (J.n(((f.get("dev") if f is Dictionary else J.g(f, "dev")) if J.t((f.get("dev") if f is Dictionary else J.g(f, "dev"))) else 0.0)) - (J.n(profDecay()) * J.n(profTown())))]))
	if f is Dictionary: f["rd"] = (L_GameData.S.get("runs") if L_GameData.S is Dictionary else J.g(L_GameData.S, "runs"))
	else: J.sk(f, "rd", (L_GameData.S.get("runs") if L_GameData.S is Dictionary else J.g(L_GameData.S, "runs")))
	if J.lt(faithRank(), r0):
		var _f1 = func():
			pass
		L_GameRuns.vitals(_f1)
		pass

static func faithKill(e = null, r = null):
	var id = faithOf()
	if not (id is Array or id is Dictionary or (id and id == id)):
		return null
		pass
	if ((id is String and id == "hon") and J.eq((e.get("lt") if e is Dictionary else J.g(e, "lt")), "fire")):
		deed("hon", 1.0)
		if (J.ge(faithRank(), 3.0) and J.gt((e.get("kb") if e is Dictionary else J.g(e, "kb")), 0.0)):
			morrowScorch(e, r)
			pass
		pass
	if ((id is String and id == "ulm") and J.eq((e.get("cd") if e is Dictionary else J.g(e, "cd")), "rot")):
		deed("ulm", 1.0)
		pass
	var _c2 = (((id is String and id == "vesh") and J.eq((e.get("cd") if e is Dictionary else J.g(e, "cd")), "rot")) and (r is Array or r is Dictionary or (r and r == r)))
	if _c2:
		var _t3 = J.add(((r.get("vrot") if r is Dictionary else J.g(r, "vrot")) if J.t((r.get("vrot") if r is Dictionary else J.g(r, "vrot"))) else 0.0), 1.0)
		if r is Dictionary: r["vrot"] = _t3
		else: J.sk(r, "vrot", _t3)
		_c2 = J.ge(_t3, VESH_ROT)
	if _c2:
		vowBreak("vesh", (J.s(VESH_ROT) + " bodies rotted in one run"))
		pass
	if ((id is String and id == "dis") and (J.t((e.get("elite") if e is Dictionary else J.g(e, "elite"))) or J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))))):
		deed("dis", 2.0)
		pass
	if ((id is String and id == "ulm") and J.ge(faithRank(), 3.0)):
		var _f4 = func(x = null):
			return ((not (J.t((x.get("dots") if x is Dictionary else J.g(x, "dots"))) and J.t(J.g((x.get("dots") if x is Dictionary else J.g(x, "dots")), "blight")))) if J.t((not J.eq(x, e))) else (not J.eq(x, e)))
		var o = J.mc_filter(L_GameRuns.liveFoes(), _f4)
		if J.t((float(o.size()) if o is Array else J.length_(o))):
			L_GameGateRules.addDot(L_GameData.pick(o), "blight", J.m_max_v([1.0, (J.n(L_GamePlayer.pSiph()) * J.n(ULM_POOL))]), 2.0)
			pass
		pass

static func morrowScorch(e = null, r = null):
	if J.t((r.get("scorching") if r is Dictionary else J.g(r, "scorching"))):
		return null
		pass
	if r is Dictionary: r["scorching"] = 1.0
	else: J.sk(r, "scorching", 1.0)
	var _xs1 = J.exc_save()
	var i = J.mc_indexOf((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), e)
	var d = J.m_max_v([1.0, J.m_round((J.n((e.get("kb") if e is Dictionary else J.g(e, "kb"))) * J.n(MORROW_SCORCH)))])
	pass
	if J.exc == null:
		for o in J.iter([J.gi((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), (J.n(i) - 1.0)), J.gi((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), J.add(i, 1.0))]):
			if ((o is Array or o is Dictionary or (o and o == o)) and J.gt((o.get("hp") if o is Dictionary else J.g(o, "hp")), 0.0)):
				L_GameRuns.hurtFoe(o, d, "fire")
				J.fcall(L_GameRuns.log_, [(((("Morrow's light scorches " + J.s((o.get("name") if o is Dictionary else J.g(o, "name")))) + " for ") + J.s(d)) + "."), "ok"])
				pass
			pass
		pass
	if r is Dictionary: r["scorching"] = 0.0
	else: J.sk(r, "scorching", 0.0)
	J.exc_restore(_xs1)

static func faithSave(a = null):
	if ((((not (a is Array or a is Dictionary or (a and a == a)) or J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p")) or J.t((a.get("thrall") if a is Dictionary else J.g(a, "thrall")))) or (not J.eq(faithOf(), "hon"))) or not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))):
		return false
		pass
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var k = faithRank()
	if (J.ge(k, 4.0) and (not J.eq((r.get("mst") if r is Dictionary else J.g(r, "mst")), ((J.s((r.get("room") if r is Dictionary else J.g(r, "room"))) + ":") + J.s(((r.get("tw") if r is Dictionary else J.g(r, "tw")) if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))) else 0.0)))))):
		if r is Dictionary: r["mst"] = ((J.s((r.get("room") if r is Dictionary else J.g(r, "room"))) + ":") + J.s(((r.get("tw") if r is Dictionary else J.g(r, "tw")) if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))) else 0.0)))
		else: J.sk(r, "mst", ((J.s((r.get("room") if r is Dictionary else J.g(r, "room"))) + ":") + J.s(((r.get("tw") if r is Dictionary else J.g(r, "tw")) if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))) else 0.0))))
		if a is Dictionary: a["hp"] = J.m_max_v([1.0, J.m_round((J.n((a.get("maxHp") if a is Dictionary else J.g(a, "maxHp"))) * J.n(MORROW_STAND)))])
		else: J.sk(a, "hp", J.m_max_v([1.0, J.m_round((J.n((a.get("maxHp") if a is Dictionary else J.g(a, "maxHp"))) * J.n(MORROW_STAND)))]))
		L_GamePlayer.tally("morrowStand")
		J.fcall(L_GameRuns.log_, [(((("Morrow will not let " + J.s((a.get("nick") if a is Dictionary else J.g(a, "nick")))) + " fall yet. It stands at ") + J.s((a.get("hp") if a is Dictionary else J.g(a, "hp")))) + " HP."), "ok"])
		return true
		pass
	if (J.ge(k, 5.0) and not J.t((r.get("mrise") if r is Dictionary else J.g(r, "mrise")))):
		if r is Dictionary: r["mrise"] = 1.0
		else: J.sk(r, "mrise", 1.0)
		if a is Dictionary: a["hp"] = J.m_max_v([1.0, J.m_round((J.n((a.get("maxHp") if a is Dictionary else J.g(a, "maxHp"))) * J.n(MORROW_RISE)))])
		else: J.sk(a, "hp", J.m_max_v([1.0, J.m_round((J.n((a.get("maxHp") if a is Dictionary else J.g(a, "maxHp"))) * J.n(MORROW_RISE)))]))
		L_GamePlayer.tally("morrowStand")
		J.fcall(L_GameRuns.log_, [(((J.s((a.get("nick") if a is Dictionary else J.g(a, "nick"))) + " rises in the Last Light at ") + J.s((a.get("hp") if a is Dictionary else J.g(a, "hp")))) + " HP."), "ok"])
		return true
		pass
	return false

static func faithHealed(a = null, before = null, h = null):
	if (((J.gt(h, 0.0) and (a is Array or a is Dictionary or (a and a == a))) and (not J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p"))) and J.lt(before, (J.n((a.get("maxHp") if a is Dictionary else J.g(a, "maxHp"))) * 0.25))):
		deed("hon", 2.0)
		pass

static func faithFrozen(t = null):
	deed("vesh", (5.0 if J.t((t.get("boss") if t is Dictionary else J.g(t, "boss"))) else 1.0))
	return (1.0 if (J.ge(faithRank("vesh"), 4.0) and not J.t((t.get("boss") if t is Dictionary else J.g(t, "boss")))) else 0.0)

static func faithRaised(c = null):
	if J.eq((c.get("cd") if c is Dictionary else J.g(c, "cd")), "preserved"):
		deed("vesh", 5.0)
		pass

static func faithRaiseK(c = null):
	return (VESH_PRES if (((c is Array or c is Dictionary or (c and c == c)) and J.eq((c.get("cd") if c is Dictionary else J.g(c, "cd")), "preserved")) and J.ge(faithRank("vesh"), 3.0)) else 0.0)

static func faithHit(e = null):
	return (VESH_FROZEN if (((e is Array or e is Dictionary or (e and e == e)) and J.gt((e.get("stun") if e is Dictionary else J.g(e, "stun")), 0.0)) and J.ge(faithRank("vesh"), 2.0)) else 1.0)

static func hibernates(e = null):
	return (J.ge(faithRank("vesh"), 5.0) if J.t(J.gt((e.get("stun") if e is Dictionary else J.g(e, "stun")), 0.0)) else J.gt((e.get("stun") if e is Dictionary else J.g(e, "stun")), 0.0))

static func faithChill(s = null):
	return (VESH_CHILL if (J.eq(s, (L_GameSkillsMarket.SKILL.get("chill") if L_GameSkillsMarket.SKILL is Dictionary else J.g(L_GameSkillsMarket.SKILL, "chill"))) and J.ge(faithRank("vesh"), 1.0)) else 0.0)

static func faithTro():
	return (ULM_TRO if J.ge(faithRank("ulm"), 1.0) else 1.0)

static func faithRot():
	return (ULM_ROT if J.ge(faithRank("ulm"), 2.0) else 1.0)

static func faithBlastCd():
	return (1.0 if J.ge(faithRank("ulm"), 4.0) else 0.0)

static func faithUsed(n = null):
	if J.gt(n, 0.0):
		deed("ulm", n)
		pass

static func faithHarvest(r = null):
	if (J.lt(faithRank("ulm"), 5.0) or not J.t((r.get("troph") if r is Dictionary else J.g(r, "troph")))):
		return null
		pass
	for k in J.keys((r.get("troph") if r is Dictionary else J.g(r, "troph"))):
		var _o1 = (r.get("troph") if r is Dictionary else J.g(r, "troph"))
		var _k2 = k
		var _t3 = (J.n(J.gi(_o1, _k2)) * 2.0)
		J.si(_o1, _k2, _t3)
		pass
	L_GamePlayer.tally("harvestHome")
	J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": "Harvest Home: Ulm doubles this gate's trophies.", "c": "ok"})

static func faithSiph():
	var _f1 = func(m = null):
		return J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0)
	return ((1.0 + J.m_min_v([CHOIR_SIPH_MAX, (J.n(CHOIR_SIPH) * J.length_(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)))])) if J.ge(faithRank("choir"), 1.0) else 1.0)

static func silenceT(t = null):
	return J.m_max_v([1.0, (J.n(t) - (1.0 if J.ge(faithRank("choir"), 2.0) else 0.0))])

static func honourDays():
	return (2.0 if J.ge(faithRank("choir"), 3.0) else 1.0)

static func choirK():
	if (not J.eq(faithOf(), "choir")):
		return 1.0
		pass
	var k = faithRank()
	var mem = ((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else [])
	var v = 0.0
	if J.ge(k, 4.0):
		var _f1 = func(e = null):
			return (J.bor((e.get("hs") if e is Dictionary else J.g(e, "hs")), 0.0) > 0.0)
		v = J.add(v, J.m_min_v([CHOIR_STONE_MAX, (J.n(CHOIR_STONE) * J.length_(J.mc_filter(mem, _f1)))]))
		pass
	if J.ge(k, 5.0):
		v = J.add(v, J.m_min_v([CHOIR_REQ_MAX, (J.n(CHOIR_REQ) * (float(mem.size()) if mem is Array else J.length_(mem)))]))
		pass
	return J.add(1.0, v)

static func named(m = null):
	var _t3 = ((not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))) if J.t((not not (m is Array or m is Dictionary or (m and m == m)))) else (not not (m is Array or m is Dictionary or (m and m == m))))
	if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)):
		_t3 = (J.ge(((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0), 2.0) or (J.call_static("Array", "isArray", [(m.get("marks") if m is Dictionary else J.g(m, "marks"))]) and (J.length_((m.get("marks") if m is Dictionary else J.g(m, "marks"))) > 0.0)))
	return _t3

static func faithLost(m = null):
	if J.t(named(m)):
		vowBreak("choir", (J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " was lost"))
		pass

static func faithSold():
	return vowBreak("ulm", "a trophy sold")

static func convert_(id = null):
	var f = (L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith"))
	if ((not (f is Array or f is Dictionary or (f and f == f)) or not J.t(J.gi(FAITH, id))) or J.eq(id, (f.get("id") if f is Dictionary else J.g(f, "id")))):
		return false
		pass
	var cv = J.add(((f.get("cv") if f is Dictionary else J.g(f, "cv")) if J.t((f.get("cv") if f is Dictionary else J.g(f, "cv"))) else 0.0), 1.0)
	var _f1 = func():
		if L_GameData.S is Dictionary: L_GameData.S["faith"] = {"id": id, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "dev": J.m_floor((J.n(((f.get("dev") if f is Dictionary else J.g(f, "dev")) if J.t((f.get("dev") if f is Dictionary else J.g(f, "dev"))) else 0.0)) * J.n(CONVERT_KEEP))), "dd": 0.0, "dday": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "vb": 0.0, "cv": cv}
		else: J.sk(L_GameData.S, "faith", {"id": id, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "dev": J.m_floor((J.n(((f.get("dev") if f is Dictionary else J.g(f, "dev")) if J.t((f.get("dev") if f is Dictionary else J.g(f, "dev"))) else 0.0)) * J.n(CONVERT_KEEP))), "dd": 0.0, "dday": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "vb": 0.0, "cv": cv})
	L_GameRuns.vitals(_f1)
	L_GamePlayer.tally("converted")
	return true

static func faithFix(g = null):
	if not J.has_key(g, "faith"):
		return null
		pass
	var o = (g.get("faith") if g is Dictionary else J.g(g, "faith"))
	if (((not (o is Array or o is Dictionary or (o and o == o)) or (not J.eq(J.typeof_(o), "object"))) or not J.t(J.gi(FAITH, (o.get("id") if o is Dictionary else J.g(o, "id"))))) or (not J.eq(J.typeof_((o.get("day") if o is Dictionary else J.g(o, "day"))), "number"))):
		J.del(g, "faith")
		return null
		pass
	var _f1 = func(v = null, d = null):
		return (v if (J.eq(J.typeof_(v), "number") and J.is_finite_(v)) else d)
	var n = _f1
	var day = J.m_floor(J.fcall(n, [(g.get("day") if g is Dictionary else J.g(g, "day")), 1.0]))
	var dev = J.fcall(n, [(o.get("dev") if o is Dictionary else J.g(o, "dev")), null])
	if (dev == null):
		var d_1 = (J.n(day) - J.n((o.get("day") if o is Dictionary else J.g(o, "day"))))
		dev = ((4.0 * J.n(DEV_STEP)) if J.ge(d_1, 25.0) else ((2.0 * J.n(DEV_STEP)) if J.ge(d_1, 10.0) else 0.0))
		pass
	if g is Dictionary: g["faith"] = {"id": (o.get("id") if o is Dictionary else J.g(o, "id")), "day": J.m_floor((o.get("day") if o is Dictionary else J.g(o, "day"))), "dev": L_GameData.clamp_(dev, 0.0, ((J.n(DEV_STEP) * J.n(DEV_RANKS)) * 4.0)), "dd": J.m_max_v([0.0, J.fcall(n, [(o.get("dd") if o is Dictionary else J.g(o, "dd")), 0.0])]), "dday": J.m_floor(J.fcall(n, [(o.get("dday") if o is Dictionary else J.g(o, "dday")), day])), "vb": J.m_max_v([0.0, J.m_floor(J.fcall(n, [(o.get("vb") if o is Dictionary else J.g(o, "vb")), 0.0]))]), "cv": J.m_max_v([0.0, J.m_floor(J.fcall(n, [(o.get("cv") if o is Dictionary else J.g(o, "cv")), 0.0]))])}
	else: J.sk(g, "faith", {"id": (o.get("id") if o is Dictionary else J.g(o, "id")), "day": J.m_floor((o.get("day") if o is Dictionary else J.g(o, "day"))), "dev": L_GameData.clamp_(dev, 0.0, ((J.n(DEV_STEP) * J.n(DEV_RANKS)) * 4.0)), "dd": J.m_max_v([0.0, J.fcall(n, [(o.get("dd") if o is Dictionary else J.g(o, "dd")), 0.0])]), "dday": J.m_floor(J.fcall(n, [(o.get("dday") if o is Dictionary else J.g(o, "dday")), day])), "vb": J.m_max_v([0.0, J.m_floor(J.fcall(n, [(o.get("vb") if o is Dictionary else J.g(o, "vb")), 0.0]))]), "cv": J.m_max_v([0.0, J.m_floor(J.fcall(n, [(o.get("cv") if o is Dictionary else J.g(o, "cv")), 0.0]))])})
	var _f2 = func(k = null):
		if ((J.mc_includes(["pc", "cd", "ew", "rd", "xd", "xr"], k) and J.eq(J.typeof_(J.gi(o, k)), "number")) and J.is_finite_(J.gi(o, k))):
			J.si((g.get("faith") if g is Dictionary else J.g(g, "faith")), k, J.m_floor(J.gi(o, k)))
			pass
	J.mc_forEach(J.call_static("Object", "keys", [o]), _f2)

static func godStory(id = null, k = null):
	var _t1 = J.gi({"hon1": "oath_hon", "dis1": "oath_dis", "hon5": "bless_hon", "dis5": "bless_dis"}, J.add(id, k))
	return (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else (("g_" + J.s(id)) + J.s(k)))

static func godOmens(id = null):
	return (J.gi(GOD_OMENS, id) if J.t(J.gi(GOD_OMENS, id)) else [])

static func forecast():
	return ((L_GameData.S.get("omenNext") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omenNext")) if ((J.t(faithOf()) and J.t((L_GameData.S.get("omenNext") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omenNext")))) and J.eq(J.g((L_GameData.S.get("omenNext") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omenNext")), "day"), J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0))) else null)

static func omenDusk():
	var f = (L_GameData.S.get("omenNext") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omenNext"))
	if (((f is Array or f is Dictionary or (f and f == f)) and J.eq((f.get("day") if f is Dictionary else J.g(f, "day")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) and J.eq((f.get("id") if f is Dictionary else J.g(f, "id")), "longnight")):
		var _o1 = L_GameData.S
		var _t2 = J.n((_o1.get("watches") if _o1 is Dictionary else J.g(_o1, "watches")))
		if _o1 is Dictionary: _o1["watches"] = _t2 + 1.0
		else: J.sk(_o1, "watches", _t2 + 1.0)
		L_GamePlayer.tally("longNights")
		pass
	if not J.t(faithOf()):
		return null
		pass
	L_GameGateRules.dayOmen()
	if J.t(L_GamePhasesTown.anyClear()):
		if L_GameData.S is Dictionary: L_GameData.S["omenNext"] = {"day": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0), "id": (L_GameData.pick(L_GameGateRules.OMEN_NAT) if J.lt(J.m_random(), L_GameGateRules.OMEN_CHANCE) else null)}
		else: J.sk(L_GameData.S, "omenNext", {"day": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0), "id": (L_GameData.pick(L_GameGateRules.OMEN_NAT) if J.lt(J.m_random(), L_GameGateRules.OMEN_CHANCE) else null)})
		pass

static func freeCall():
	var _t1 = J.ge(L_GamePhasesTown.bl("temple"), 5.0)
	return ((not (J.t((L_GameData.S.get("omenCall") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omenCall"))) and ((J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - J.n((L_GameData.S.get("omenCall") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omenCall")))) < 7.0))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)

static func profCall():
	var _t1 = J.eq(faithOf(), "dis")
	return ((not (J.t(J.g((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "pc")) and ((J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - J.n(J.g((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "pc"))) < 7.0))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)

static func callUsed():
	return (J.eq(J.g((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "cd"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) if J.t((not not J.t((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith"))))) else (not not J.t((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")))))

static func canCall(o = null):
	var id = faithOf()
	var f = forecast()
	if (((not (id is Array or id is Dictionary or (id and id == id)) or not (f is Array or f is Dictionary or (f and f == f))) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or J.t(callUsed())):
		return false
		pass
	if (id is String and id == "dis"):
		return profCall()
		pass
	var _t1 = J.mc_includes(godOmens(id), o)
	var _t3 = ((not J.eq((f.get("id") if f is Dictionary else J.g(f, "id")), o)) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _t4 = _t3
	if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)):
		var _t5 = freeCall()
		_t4 = (_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else J.ge(faithDev(), CALL_COST))
	return _t4

static func canWard():
	var id = faithOf()
	var f = forecast()
	var _t1 = ((not not (f is Array or f is Dictionary or (f and f == f))) if J.t(((not (id is String and id == "dis")) if J.t((not not (id is Array or id is Dictionary or (id and id == id)))) else (not not (id is Array or id is Dictionary or (id and id == id))))) else ((not (id is String and id == "dis")) if J.t((not not (id is Array or id is Dictionary or (id and id == id)))) else (not not (id is Array or id is Dictionary or (id and id == id)))))
	var _t2 = (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") if J.t(((not not J.t((f.get("id") if f is Dictionary else J.g(f, "id")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else ((not not J.t((f.get("id") if f is Dictionary else J.g(f, "id")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1))
	var _t3 = ((not J.t(callUsed())) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	return (J.ge(faithDev(), CALL_COST) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)

static func spendDev(n = null):
	var f = (L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith"))
	var r0 = faithRank()
	if f is Dictionary: f["dev"] = J.m_max_v([0.0, (J.n(((f.get("dev") if f is Dictionary else J.g(f, "dev")) if J.t((f.get("dev") if f is Dictionary else J.g(f, "dev"))) else 0.0)) - J.n(n))])
	else: J.sk(f, "dev", J.m_max_v([0.0, (J.n(((f.get("dev") if f is Dictionary else J.g(f, "dev")) if J.t((f.get("dev") if f is Dictionary else J.g(f, "dev"))) else 0.0)) - J.n(n))]))
	L_GamePlayer.tally("devSpent", n)
	if (not J.eq(faithRank(), r0)):
		var _f1 = func():
			pass
		L_GameRuns.vitals(_f1)
		pass

static func callGodOmen(o = null):
	if not J.t(canCall(o)):
		return false
		pass
	var id = faithOf()
	var f = (L_GameData.S.get("omenNext") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omenNext"))
	if (id is String and id == "dis"):
		var _f1 = func(k = null):
			return (not J.eq(k, (f.get("id") if f is Dictionary else J.g(f, "id"))))
		o = L_GameData.pick(J.mc_filter(J.call_static("Object", "keys", [L_GameGateRules.OMENS]), _f1))
		J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "pc", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
		pass
	else:
		if J.t(freeCall()):
			if L_GameData.S is Dictionary: L_GameData.S["omenCall"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			else: J.sk(L_GameData.S, "omenCall", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			pass
		else:
			spendDev(CALL_COST)
			pass
	if f is Dictionary: f["id"] = o
	else: J.sk(f, "id", o)
	if f is Dictionary: f["by"] = id
	else: J.sk(f, "by", id)
	J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "cd", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
	L_GamePlayer.tally("godCalls")
	L_GamePlayer.tally(("call_" + J.s(o)))
	J.fcall(L_Scenes.sfx, ["skill"])
	return o

static func wardOmen():
	if not J.t(canWard()):
		return false
		pass
	var f = (L_GameData.S.get("omenNext") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omenNext"))
	var o = (f.get("id") if f is Dictionary else J.g(f, "id"))
	spendDev(CALL_COST)
	if f is Dictionary: f["id"] = null
	else: J.sk(f, "id", null)
	if f is Dictionary: f["ward"] = o
	else: J.sk(f, "ward", o)
	J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "cd", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
	L_GamePlayer.tally("wards")
	J.fcall(L_Scenes.sfx, ["skill"])
	return o

static func omenNextFix(g = null):
	if not J.has_key(g, "omenNext"):
		return null
		pass
	var o = (g.get("omenNext") if g is Dictionary else J.g(g, "omenNext"))
	if ((((not (o is Array or o is Dictionary or (o and o == o)) or (not J.eq(J.typeof_(o), "object"))) or (not J.eq(J.typeof_((o.get("day") if o is Dictionary else J.g(o, "day"))), "number"))) or not J.is_finite_((o.get("day") if o is Dictionary else J.g(o, "day")))) or not (((o.get("id") if o is Dictionary else J.g(o, "id")) == null) or J.t(J.gi(L_GameGateRules.OMENS, (o.get("id") if o is Dictionary else J.g(o, "id")))))):
		J.del(g, "omenNext")
		pass

static func godOmenRise(e = null):
	var o = L_GameGateRules.omen()
	if (o is String and o == "longnight"):
		if e is Dictionary: e["maxHp"] = J.m_max_v([1.0, J.m_round((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * J.n(LONG_HP)))])
		else: J.sk(e, "maxHp", J.m_max_v([1.0, J.m_round((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * J.n(LONG_HP)))]))
		if e is Dictionary: e["hp"] = J.m_min_v([(e.get("maxHp") if e is Dictionary else J.g(e, "maxHp")), J.m_round((J.n((e.get("hp") if e is Dictionary else J.g(e, "hp"))) * J.n(LONG_HP)))])
		else: J.sk(e, "hp", J.m_min_v([(e.get("maxHp") if e is Dictionary else J.g(e, "maxHp")), J.m_round((J.n((e.get("hp") if e is Dictionary else J.g(e, "hp"))) * J.n(LONG_HP)))]))
		pass
	if ((o is String and o == "rotbloom") and J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0)):
		L_GameGateRules.addDot(e, "blight", J.m_max_v([1.0, J.m_round((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * J.n(BLOOM_ROT)))]), 3.0)
		pass

static func godOmenRoom(list = null):
	if ((not J.eq(L_GameGateRules.omen(), "choirnight")) or not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))):
		return null
		pass
	J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "silence", J.m_max_v([(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "silence") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "silence")) else 0.0), silenceT(2.0)]))
	for e in J.iter(list):
		if ((e.get("abilT") if e is Dictionary else J.g(e, "abilT")) != null):
			var _o1 = e
			var _t2 = J.n((_o1.get("abilT") if _o1 is Dictionary else J.g(_o1, "abilT")))
			if _o1 is Dictionary: _o1["abilT"] = _t2 + 1.0
			else: J.sk(_o1, "abilT", _t2 + 1.0)
			pass
		pass

static func nightK():
	return (CHOIR_NIGHT if (((((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("omen") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omen")))) and J.eq(J.g((L_GameData.S.get("omen") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omen")), "day"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) and J.eq(J.g((L_GameData.S.get("omen") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omen")), "id"), "choirnight")) and not (J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and (J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "siege")) or J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "trial"))))) else 1.0)

static func chapel(id = null):
	var _t1 = J.ge(L_GamePhasesTown.bl("temple"), 3.0)
	return (J.eq(faithOf(), id) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)

static func hospice():
	return (HOSPICE_SHATTER if J.t(chapel("hon")) else 0.0)

static func iceHouse():
	return chapel("vesh")

static func granary(B = null):
	if ((not (B is Array or B is Dictionary or (B and B == B)) or not J.t((B.get("parts") if B is Dictionary else J.g(B, "parts")))) or not J.t(chapel("ulm"))):
		return ((B.get("parts") if B is Dictionary else J.g(B, "parts")) if (B is Array or B is Dictionary or (B and B == B)) else B)
		pass
	var p = J.call_static("Object", "assign", [{}, (B.get("parts") if B is Dictionary else J.g(B, "parts"))])
	var _f1 = func(a = null, b = null):
		return (J.n(J.gi(p, b)) - J.n(J.gi(p, a)))
	var k = J.gi(J.mc_sort(J.call_static("Object", "keys", [p]), _f1), 0.0)
	if ((k is Array or k is Dictionary or (k and k == k)) and J.gt(J.gi(p, k), 1.0)):
		var _o2 = p
		var _k3 = k
		var _t4 = J.n(J.gi(_o2, _k3))
		J.si(_o2, _k3, _t4 + -1.0)
		pass
	return p

static func bellChoir():
	return (BELL_CHOIR if J.t(chapel("choir")) else 1.0)

static func profDecay():
	return (J.n(PROFANE_DECAY) * (0.5 if J.t(chapel("dis")) else 1.0))

static func dreadRest():
	var _t1 = L_GameAsc.ascDreadRest()
	return J.add((_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else L_GameDread.DREAD_REST), (PROFANE_DREAD if J.eq(faithOf(), "dis") else 0.0))

static func godDreadDawn():
	if ((J.eq(faithOf(), "hon") and J.t(L_GameDread.dreadOn())) and J.gt(L_GameDread.dreadOf(), 0.0)):
		L_GameDread.dread((-J.n(MORROW_DREAD)))
		pass

static func godPayK():
	return (CHOIR_PAY if J.eq(faithOf(), "choir") else 1.0)

static func godCommK():
	return (ULM_COMM if J.eq(faithOf(), "ulm") else 1.0)

static func godSiegeWave(list = null, r = null):
	if (J.eq(faithOf(), "vesh") and J.eq((r.get("room") if r is Dictionary else J.g(r, "room")), 2.0)):
		for e in J.iter(list):
			if e is Dictionary: e["stun"] = J.m_max_v([((e.get("stun") if e is Dictionary else J.g(e, "stun")) if J.t((e.get("stun") if e is Dictionary else J.g(e, "stun"))) else 0.0), 1.0])
			else: J.sk(e, "stun", J.m_max_v([((e.get("stun") if e is Dictionary else J.g(e, "stun")) if J.t((e.get("stun") if e is Dictionary else J.g(e, "stun"))) else 0.0), 1.0]))
			pass
		J.fcall(L_GameRuns.log_, ["Vesh breathes on the third wave. It stands frozen for a turn.", "ok"])
		pass

static func captainLine():
	var id = faithOf()
	return (((" The Captain: " + J.s(J.gi(CAPTAIN_SAYS, id))) + ".") if (id is Array or id is Dictionary or (id and id == id)) else "")

static func forecastLine():
	var f = forecast()
	return (((((" " + J.mc_replace(J.g(J.gi(FAITH, faithOf()), "short"), _RE0, "The ")) + " shows you tomorrow: ") + J.s((J.g(J.gi(L_GameGateRules.OMENS, (f.get("id") if f is Dictionary else J.g(f, "id"))), "name") if J.t((f.get("id") if f is Dictionary else J.g(f, "id"))) else "no omen"))) + ".") if (f is Array or f is Dictionary or (f and f == f)) else "")

static func deedAt(sys = null, ev = null, n = null):
	var id = faithOf()
	var _t1 = (J.gi(DEEDS_SPOKE, sys) if J.t((id if (GODS_REACH_ON is Array or GODS_REACH_ON is Dictionary or (GODS_REACH_ON and GODS_REACH_ON == GODS_REACH_ON)) else GODS_REACH_ON)) else (id if (GODS_REACH_ON is Array or GODS_REACH_ON is Dictionary or (GODS_REACH_ON and GODS_REACH_ON == GODS_REACH_ON)) else GODS_REACH_ON))
	var R = (J.gi(J.gi(DEEDS_SPOKE, sys), id) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	if (not (R is Array or R is Dictionary or (R and R == R)) or (not J.eq((R[0] if R is Array and R.size() > 0 else J.gi(R, 0.0)), ev))):
		return 0.0
		pass
	L_GamePlayer.tally("deedSpoke")
	return deed(id, (J.n((R[1] if R is Array and R.size() > 1 else J.gi(R, 1.0))) * J.n((n if (n is Array or n is Dictionary or (n and n == n)) else 1.0))))

static func god2(id = null, r = null):
	return (J.ge(faithRank(id), r) if (GODS_REACH_ON is Array or GODS_REACH_ON is Dictionary or (GODS_REACH_ON and GODS_REACH_ON == GODS_REACH_ON)) else GODS_REACH_ON)

static func godExpSave():
	if not J.t(god2("hon", 3.0)):
		return false
		pass
	var w = L_GameBrew.weekOf((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
	if J.eq(J.g((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "ew"), w):
		return false
		pass
	J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "ew", w)
	L_GamePlayer.tally("godExpSave")
	return true

static func godNemHalf(n = null):
	if (J.t(god2("hon", 5.0)) and (n is Array or n is Dictionary or (n and n == n))):
		if n is Dictionary: n["hm"] = 1.0
		else: J.sk(n, "hm", 1.0)
		pass

static func godVaultFreeze():
	return god2("vesh", 3.0)

static func godLineTr():
	return (2.0 if J.t(god2("vesh", 5.0)) else 1.0)

static func godPartK():
	return ((-1.0) if J.t(god2("ulm", 3.0)) else 0.0)

static func godGarden():
	return (1.0 if J.t(god2("ulm", 5.0)) else 0.0)

static func godPitNamed(m = null):
	return (1.1 if (J.t(god2("choir", 3.0)) and J.t(named(m))) else 1.0)

static func godAncDbl(x = null):
	var _t1 = god2("choir", 5.0)
	var _t2 = ((not not (x is Array or x is Dictionary or (x and x == x))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _f3 = func(l = null):
		return J.eq((l.get("name") if l is Dictionary else J.g(l, "name")), (x.get("n") if x is Dictionary else J.g(x, "n")))
	var _t4 = (J.call_static("Array", "isArray", [(L_GameData.S.get("nameLines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nameLines"))]) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	return (J.mc_some((L_GameData.S.get("nameLines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nameLines")), _f3) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)

static func godNemTro():
	return (1.5 if J.t(god2("dis", 3.0)) else 1.0)

static func godHouse():
	return (0.0 if J.t(god2("dis", 5.0)) else L_GamePit.PIT_HOUSE)

static func vowSpoke(sys = null):
	if (not (GODS_REACH_ON is Array or GODS_REACH_ON is Dictionary or (GODS_REACH_ON and GODS_REACH_ON == GODS_REACH_ON)) or not J.t(faithOf())):
		return false
		pass
	if ((sys is String and sys == "raise") and J.eq(faithOf(), "hon")):
		var f = (L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith"))
		if (not J.eq((f.get("xd") if f is Dictionary else J.g(f, "xd")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))):
			if f is Dictionary: f["xd"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			else: J.sk(f, "xd", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			if f is Dictionary: f["xr"] = 0.0
			else: J.sk(f, "xr", 0.0)
			pass
		var _o1 = f
		var _t2 = J.n((_o1.get("xr") if _o1 is Dictionary else J.g(_o1, "xr")))
		if _o1 is Dictionary: _o1["xr"] = _t2 + 1.0
		else: J.sk(_o1, "xr", _t2 + 1.0)
		if J.gt(J.add(J.bor((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "raised") if J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) else (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))), 0.0), (f.get("xr") if f is Dictionary else J.g(f, "xr"))), MORROW_RAISE):
			return vowBreak("hon", (("more than " + J.s(MORROW_RAISE)) + " raised today, the garden and the Pit with them"))
			pass
		return false
		pass
	return false

static func profTown():
	return (2.0 if (((GODS_REACH_ON is Array or GODS_REACH_ON is Dictionary or (GODS_REACH_ON and GODS_REACH_ON == GODS_REACH_ON)) and J.eq(faithOf(), "dis")) and J.eq(J.g((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "rd"), (L_GameData.S.get("runs") if L_GameData.S is Dictionary else J.g(L_GameData.S, "runs")))) else 1.0)

static func godsReachHTML(id = null):
	var _f1 = func(s = null):
		var R = J.gi(J.gi(DEEDS_SPOKE, s), id)
		return (((((("<div class=\"u-sub\"><b>" + J.s(J.gi(DEEDS_SYS, s))) + ":</b> <span>") + J.s((R[2] if R is Array and R.size() > 2 else J.gi(R, 2.0)))) + "</span> <span class=\"u-tag\">+") + J.s((R[1] if R is Array and R.size() > 1 else J.gi(R, 1.0)))) + "</span></div>")
	return (((((((((("<details class=\"more\"><summary>In the valley</summary>" + J.mc_join(J.mc_map(J.call_static("Object", "keys", [DEEDS_SPOKE]), _f1), "")) + "<div class=\"u-sub\"><b>Rank ") + J.s(J.gi(J.gi(BOONS2, id), 0.0))) + ":</b> <span>") + J.s(J.gi(J.gi(BOONS2, id), 1.0))) + "</span></div><div class=\"u-sub\"><b>Rank ") + J.s(J.gi(J.gi(BOONS2, id), 2.0))) + ":</b> <span>") + J.s(J.gi(J.gi(BOONS2, id), 3.0))) + "</span></div></details>")

static func godsReachCx():
	var _f1 = func(k = null):
		var _f2 = func(s = null):
			return L_UiCodex.cxRow(J.gi(DEEDS_SYS, s), (((J.s(J.gi(J.gi(J.gi(DEEDS_SPOKE, s), k), 2.0)) + " <span class=\"u-tag\">+") + J.s(J.gi(J.gi(J.gi(DEEDS_SPOKE, s), k), 1.0))) + "</span>"), J.g(J.gi(FAITH, k), "name"))
		return J.mc_map(J.call_static("Object", "keys", [DEEDS_SPOKE]), _f2)
	var _f3 = func(k_1 = null):
		return [L_UiCodex.cxRow(("Rank " + J.s(J.gi(J.gi(BOONS2, k_1), 0.0))), J.gi(J.gi(BOONS2, k_1), 1.0), J.g(J.gi(FAITH, k_1), "name")), L_UiCodex.cxRow(("Rank " + J.s(J.gi(J.gi(BOONS2, k_1), 2.0))), J.gi(J.gi(BOONS2, k_1), 3.0), J.g(J.gi(FAITH, k_1), "name"))]
	return (((("<p class=\"group-h\">The gods in every house</p>" + J.s(L_UiCodex.cxP("Every god watches every part of the valley. Each line is the god, then its deed there and its points (times the god's pace)."))) + J.s(L_UiCodex.cxList(J.mc_flatMap(GODS, _f1)))) + "<p class=\"group-h\">Second lines</p>") + J.s(L_UiCodex.cxList(J.mc_flatMap(GODS, _f3))))

static var _RE0 = J.re("^the ", "")

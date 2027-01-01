extends RefCounted
## Voices in the dark (docs/design/systems/18-one-night.md): what your dead, and the one who hunts you, say aloud during a
## night. It only looks on: after every step it compares who is with you, cracked, taken or gone with what it saw last,
## and picks at most two short lines. The walk's rules know nothing of it, no roll of theirs is used, and none of it is
## saved. night_hud.gd shows a line over the head of whoever says it.
##
## A voice is {id: one of yours, or "hunter", n: the name over it, t: the words, v: {n: a name in them}}.
## Yours speak by what they can do (speak, dig, bless, hear); those raised tonight ("") have hardly found their tongue.

const GAP := 2            # steps without a word before anybody talks for no reason
const HEARD := 2          # rooms away, and the hunter's own words reach you

## The one you give to the lantern, looking at you.
const LAST := {
	"speak": ["I said I would follow you. This is far enough, I suppose.", "Hold the light straight. No, straighter.", "Tell the others it did not hurt."],
	"dig": ["I always thought I would dig my own.", "Is it warm? Good.", "Your hands are shaking. Do not let them see."],
	"bless": ["Somebody say the words. Anybody.", "I forgive you. Remember that later, when you need it.", "One good fire, then."],
	"hear": ["I thought it would be louder.", "Who will listen for you now?", "Keep it lit, then. Please."],
	"": ["I nearly had it. My name.", "Already?"]}
## Their friend, afterwards.
const GRIEF := {
	"speak": ["{n} had my back. Who has it now?", "I keep leaving room for {n} in the line."],
	"dig": ["I knew {n} before. When we had faces.", "There is not even anything to bury."],
	"bless": ["I have said the words for hundreds. I cannot say them for {n}.", "Do not ask me to pray tonight."],
	"hear": ["I can still hear {n} walking.", "It is so quiet where {n} was."]}
## Not true under the Choir: whoever you lose tonight still helps.
const NOT_CHOIR := ["Who will listen for you now?", "It is so quiet where {n} was."]
const TAKEN := {
	"speak": ["Go on. That is an order.", "Do not stop for me. Walk."],
	"dig": ["Do not turn round. Just come back.", "I will start digging from my side."],
	"bless": ["I know this road. I have walked others down it.", "Pray if you like. But walk faster."],
	"hear": ["You will come back? Say it.", "Listen for me. I will knock."],
	"": ["Which one am I, if you come looking?", "I do not even have a name to call."]}
const FOUND := {
	"speak": ["You are late. Thank you.", "I told them you would come. I told them twice."],
	"dig": ["I was halfway out.", "You came back. People say it, and then they do not."],
	"bless": ["I said someone would come. I did not believe it.", "I had begun to say the words for myself."],
	"hear": ["I knew your steps. I counted them.", "I knocked and knocked."],
	"": ["You came back for one without a name.", "Was it me you were looking for?"]}
const CRACK := {
	"speak": ["It is only a crack. Give me a place in the line.", "I can still stand. Look."],
	"dig": ["Leave the pieces. I know where they go.", "I have been in worse holes."],
	"bless": ["I had forgotten what it is like. Dying.", "Not yet, then. Not quite yet."],
	"hear": ["Did you hear that? That was me.", "Something in me rattles now."],
	"": ["Is that supposed to come off?", "I have only just got up."]}
## A body's first words.
const RISEN := ["Is it morning?", "Whose hands are these?", "Do I know you?", "I was in the middle of something."]
## One who stays behind in a room.
const STAY := {
	"speak": ["Nobody gets past me. Go.", "I have stood longer watches than this."],
	"dig": ["It is dry. I have had worse.", "Go. I will sweep the floor."],
	"bless": ["I will say your names until you come back.", "It is a good room for thinking."],
	"hear": ["I will hear you on the way back. Walk loudly.", "Leave me one candle. Please."],
	"": ["A room of my own. I think I had one once.", "I will wait. I am good at that."]}
## When a room asks for what only a lost one could do.
const MISS := {
	"speak": ["{n} would have known what to say to them.", "{n} could have talked us through."],
	"dig": ["{n} would have dug us a way.", "{n} would have had this open by now."],
	"bless": ["{n} would have found words for this.", "I wish {n} could see this."],
	"hear": ["{n} would have heard that.", "Nobody tells us what is coming any more. {n} did."]}
const DARK := {
	"speak": ["Close up. A hand on the shoulder in front of you.", "Nobody falls out. Nobody."],
	"dig": ["I know the dark. This is another one.", "It was like this, with the lid on."],
	"bless": ["It was like this before you called me.", "I would like to say something comforting."],
	"hear": ["Please. The light.", "It is louder when I cannot see it."],
	"": ["Are you still there?", "I have been here before."]}
const NEAR := {
	"speak": ["Quiet, all of you. Next room.", "Something is standing behind that wall."],
	"dig": ["The floor is shaking. A little.", "Behind that wall. Do not touch it."],
	"bless": ["Whatever it is, somebody buried it badly.", "Whisper, if you must."],
	"hear": ["Very close now. One room.", "It stopped when we stopped."],
	"": ["I know that sound. From before.", "Is that one of yours too?"]}
## Someone who came through enough of this to be called something, at the start.
const EPI := {
	"the Returned": "I know the way to the cells. Once was enough.",
	"the Cracked": "Mind my left side. It is mostly wire.",
	"the Sentry": "Strange, to walk again. I had got used to one room.",
	"the Witness": "I saw one of them lay it down. It can be done.",
	"the Constant": "Again, then. I have stopped counting."}
const BELOW := ["{n} is still down there. Let us go and ask for {n}.", "{n} has been waiting. Walk faster."]
## Two friends on the way, in a quiet room. Gate -> [what one says, what the other answers].
const TALK := {
	0: [["Did something touch your foot?", "Which foot?"], ["It smells like home down here.", "You had a terrible home."]],
	1: [["What will you do when this is over?", "This is what I do when it is over."], ["Was water always this cold?", "We were warmer. That was the difference."]],
	2: [["Are you warm?", "I had forgotten the word."], ["If that fire asked for one of us, I would go first.", "I know. That is why I watch you."]],
	3: [["Did you sing, when you were alive?", "Once. They asked me to stop."], ["I can feel that note in my teeth.", "Be glad that you have only four."]],
	4: [["That tree looked at you.", "It was looking at you."], ["Would you want a tree over you?", "Something with shade. Not iron."]],
	5: [["If they read out my name, what will you do?", "Read it louder."], ["Do you ever think about just kneeling?", "Every step. Keep walking."]],
	6: [["If it wore my face, would you know?", "It would forget that you limp."], ["Do you still remember my name?", "Ask me again at the next door."]]}
## What the hunter says to nobody, by how much you have learned of the secret: the more you know, the more you hear.
const HUNTER := {
	0: ["Is it winter yet? Count them again.", "I paid them every week. Every single week.", "They like it when I talk. So I talk.", "One word from somebody, and I could sit down."],
	1: ["Forty steps, and turn. Forty steps, and turn.", "Somebody is late. Somebody is very late.", "I had a table once. I had a chair at it.", "Captain. Somebody used to call me that."],
	2: ["Not yet. Not yet. Sleep.", "More wood. There is never enough wood.", "There were twelve of us. We laughed a lot, the first winter.", "I am so tired of being warm."],
	3: ["Softly, children. Somebody has come in.", "One more verse. There must be one more verse.", "I told them they could rest when it was over.", "Little scribe. How does it end?"],
	4: ["Whose feet are those? I do not know those feet.", "So many guests, and nobody has brought water.", "It is only a name. You can live without one.", "If someone took the can, I could sit down."],
	5: ["Bring me the strong one. Bring me the strong one.", "I did not say that. Did I say that?", "The pen was so light. Nobody tells you that.", "One line would be enough. Straight through."],
	6: ["It is only me. Put the light down.", "You wrote me down so quickly. Was I not worth a whole line?", "They all asked me the same thing. I did not know the answer.", "If I gave them back, what would be left of me?"]}
const HUNTER_NAME := ["The Rat King", "The Warden", "The Ember Knight", "The Bishop", "The Mother", "The king", "The Hunger"]
## The last word of a night, from someone who was there.
const END := {
	"won": {"speak": ["You kept your word in there. I will not forget it."], "dig": ["For once, somebody got to put it down."], "bless": ["That is how it should be done. Nobody ever asks them."],
		"hear": ["Listen. Nothing. It is really nothing."], "": ["Would you have asked me, too?"]},
	"broke": {"speak": ["We won. It does not feel like it."], "dig": ["Someone should bury that properly."], "bless": ["We could have asked first."], "hear": ["It said something at the end. I heard it."], "": ["Will I end like that?"]},
	"home": {"speak": ["Everyone? Everyone. Good."], "dig": ["I can smell rain. I had forgotten rain."], "bless": ["We are all here. I counted twice."], "hear": ["Birds. Those are birds."], "": ["So this is up."]},
	"fell": {"speak": ["Get up. That is an order. Please."], "dig": ["Not here. The ground is no good here."], "bless": ["I do not know the words for you."], "hear": ["I cannot hear you breathing."], "": ["You said it would be morning."]},
	"locked": {"speak": ["Move over. There is room for one more."], "dig": ["I have started on the wall. Help me."], "bless": ["Somebody will come. Somebody always goes down."], "hear": ["Do not cry. It listens."], "": ["Now you know what it is like."]}}
const END_LOST := ["{n} would have liked the air up here.", "I still walk as if {n} were behind me."]
const END_LEFT := ["{n} will be counting the days.", "We go back for {n}. Say that we go back."]

var _nth := 0             # which night it is: the next one has other lines
var _met := {}            # id -> how it was when it was last seen
var _held := {}           # and who held a room then
var _said := {}           # what was said tonight -> how often
var _step := 0            # when somebody last spoke
var _new := true


func _init(nights := 0) -> void:
	_nth = nights


## What is said now, the first first. r: the walk (night_rules.gd). Asked twice about the same step, it has nothing to add.
func hear(r: RefCounted) -> Array:
	if r.over != "":
		return []
	var out := _start(r) if _new else _happened(r)
	_look(r)
	if out.is_empty() and r.steps - _step >= 1 and r.fight.is_empty() and r.bodies.is_empty():
		out = _on_the_way(r)
	if not out.is_empty():
		_step = r.steps
	return out


## The night is over: one last word for its page, or {}.
func last(r: RefCounted) -> Dictionary:
	var here: Array = (r.taken if r.over == "locked" else r.dead).filter(func(x): return not x.get("sulk", false))
	if here.is_empty() or not END.has(r.over):
		return {}
	var m: Dictionary = here[_nth % here.size()]
	if r.over in ["home", "broke"]:
		var lost := _lost(r).filter(func(x): return _kind(x) != "")   # of those with a name
		if not lost.is_empty():
			var x: Dictionary = lost.back()
			return _line(m, _one(END_LEFT if r.taken.any(func(t): return t.id == x.id) else END_LOST, "end"), x.n)
	return _line(m, END[r.over][_kind(m)][0])


# ------------------------------------------------------------------ what there is to speak of
func _start(r: RefCounted) -> Array:
	_new = false
	_step = r.steps
	if r.steps > 0 or r.dead.is_empty():   # a night taken up again goes on in silence
		return []
	for m in r.dead:
		if EPI.has(m.get("epi", "")):
			return [_line(m, EPI[m.epi])]
	return [_line(r.dead[0], _one(BELOW, "below"), r.taken[0].n)] if not r.taken.is_empty() else []


func _look(r: RefCounted) -> void:
	_met = {}
	for m in r.dead:
		_met[m.id] = {"m": m, "crack": m.get("crack", false)}
	_held = {}
	for m in r.hold.values():
		_held[m.id] = true


## Who did tonight, and is not with you any more: burnt, broken, laid to rest or locked up.
func _lost(r: RefCounted) -> Array:
	return r.roll.filter(func(m): return not r.dead.any(func(x): return x.id == m.id) and not r.hold.values().any(func(x): return x.id == m.id))


## Someone is gone, taken, found, cracked or new since the last look.
func _happened(r: RefCounted) -> Array:
	var here := {}
	for m in r.dead:
		here[m.id] = true
	var gone: Array = _met.values().filter(func(x): return not here.has(x.m.id))
	for x in gone:
		var m: Dictionary = x.m
		if r.taken.any(func(t): return t.id == m.id):
			return [_by(TAKEN, "taken", m)]
		if r.hold.values().any(func(t): return t.id == m.id):
			return [_by(STAY, "stay", m)]
		var out := [_by(LAST, "last", m)] if r.burnt.has(m.n) else []
		var pal: Dictionary = r.find(str(m.get("pal", "")))
		if not pal.is_empty() and (x.crack or not out.is_empty()):   # not when it lay down in its own grave
			out.append(_by(GRIEF, "grief", pal, m.n))
		out = out.filter(func(l): return not (r.god == "choir" and l.t in NOT_CHOIR) and (pal.get("sulk", false) or l.t != GRIEF.bless[1]))   # a friend who still helps does not refuse
		if not out.is_empty():
			return out
	for m in r.dead:
		if not _met.has(m.id) and not _held.has(m.id):
			if str(m.id).begins_with("x") and not _said.has(m.id):   # raised tonight, and never seen before
				_said[m.id] = 1
				return [_line(m, _one(RISEN, "risen"))]
			return [_by(FOUND, "found", m)]
	for m in r.dead:
		if m.get("crack", false) and _met.has(m.id) and not _met[m.id].crack:
			return [_by(CRACK, "crack", m)]
	return []


## Nothing happened: the hunter near by, the dark, someone who is missed, or two friends talking.
func _on_the_way(r: RefCounted) -> Array:
	var far: int = r.hunter_dist()
	var deep: int = mini(3, r.signs.size())
	if far <= HEARD and not _said.has("hunter%d" % deep):
		var h := _hunter(r, deep)
		if not h.is_empty():
			_said["hunter%d" % deep] = 1
			return [h]
	var can: Array = r.dead.filter(func(m): return not m.get("sulk", false))
	if can.is_empty():
		return []
	if r.band() == 2 and not _said.has("dark"):
		return [_by(DARK, "dark", _who(can, "hear"))]
	if far == 1 and not _said.has("near"):
		return [_by(NEAR, "near", _who(can, "hear"))]
	var k: String = r.scene()
	if k != "" and k != "caught" and r.choices.has(k):
		for o in r.choices[k]:
			for m in _lost(r):
				if o.get("does", "-") == m.get("does", "") and r.able("does", o.does).is_empty() and not _said.has("miss" + m.id):
					_said["miss" + m.id] = 1
					return [_line(can[0], _one(MISS[m.does], "miss"), m.n)]
	if k != "" or r.at == 0 or far < 2 or r.steps - _step < GAP or _count("talk") >= TALK[r.gate].size():
		return []
	for m in can:
		var pal: Dictionary = r.find(str(m.get("pal", "")))
		if not pal.is_empty() and can.has(pal):
			var two: Array = _one(TALK[r.gate], "talk")
			return [_line(m, two[0]), _line(pal, two[1])]
	return []


## The Hunger speaks as whoever it wears, until you know better.
func _hunter(r: RefCounted, deep: int) -> Dictionary:
	var n: String = HUNTER_NAME[r.gate]
	if r.gate == 6:
		var f: Dictionary = r.face()
		if f.is_empty():
			return {}
		n = f.n if deep < 2 else n
	return {"id": "hunter", "n": n, "t": HUNTER[r.gate][deep], "v": {}}


# ------------------------------------------------------------------ who says it, and which of the lines
func _kind(m: Dictionary) -> String:
	return m.get("does", "")


func _who(can: Array, does: String) -> Dictionary:
	for m in can:
		if _kind(m) == does:
			return m
	return can[_nth % can.size()]


func _count(what: String) -> int:
	return _said.get(what, 0)


## The next line for this; the night after begins with another.
func _one(of: Array, what: String) -> Variant:
	var x = of[(_nth + _count(what)) % of.size()]
	_said[what] = _count(what) + 1
	return x


func _by(lines: Dictionary, what: String, m: Dictionary, n := "") -> Dictionary:
	return _line(m, _one(lines[_kind(m)] if lines.has(_kind(m)) else lines["hear"], what), n)


func _line(m: Dictionary, t: String, n := "") -> Dictionary:
	return {"id": m.id, "n": m.n, "t": t, "v": {"n": n} if n != "" else {}}

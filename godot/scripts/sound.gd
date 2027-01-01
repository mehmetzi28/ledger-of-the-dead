extends Node
## The game's sound, played the way the web page plays it (src/scenes.js), with no audio files: every effect and every
## note is synthesized here from the same numbers.
##
## Effects: the page's sfx(kind) cues reach the client in order with the rest of a press (the bridge records them), and
## each kind is rendered once, at start-up, from the same tones and noise bursts as the browser's.
##
## Music: the bridge reports the page's own musicScene() and its theme (themeOf: root, mode, tempo, lead voice, pad,
## noise bed, drum, density, motif), with the mode's steps, the voice and the pad resolved. The client builds the same
## graph (pad through a low-pass that breathes, a sub, a noise bed, the lead with its echo, a pulse) and runs the same
## phrase generator with the same seeded random numbers, so a place sounds as it does in the browser. Themes crossfade
## over 1.5 s.
##
## Recorded sound (CC0 packs, see audio/CREDITS.md): where a place has a recorded track (audio/music) it plays that,
## looping, instead of the made music; where an effect has recordings (audio/sfx/KIND_N.ogg) one of them plays, a
## different one each time and a little higher or lower, instead of the made tone; the air of a place (audio/amb)
## the same. Whatever has no recording still sounds the old way.

const RATE := 32000

var sfx_on := true
var music_on := true
var music_vol := 0.7
var master_vol := 1.0   # R87: the whole game's loudness, and the effects' own (Options)
var sfx_vol := 1.0
var amb_vol := 0.7      # R89: the air of the place (rain, wind, the fire), its own slider

var _sfx := {}                       # kind -> AudioStreamWAV
var _sfx_last := {}                  # kind -> msec, the browser's 70 ms guard
var _sfx_players: Array[AudioStreamPlayer] = []
var _note_players: Array[AudioStreamPlayer] = []
var _pulse_players: Array[AudioStreamPlayer] = []
var _note_cache := {}                # "voice|freq" -> AudioStreamWAV
var _pulse := []                     # [normal, accented]
var _heard: Array = []               # what each effect player last played: [rank, kind, the how manieth]
var _rr := 0
var _rp := 0
var _t := 0.0
var _themes: Array = []              # playing themes, the newest last; older ones fade out
var _scene := ""
var _lp: AudioEffectLowPassFilter
var _echo: AudioEffectDelay
var rendered_notes := 0              # for the smoke test
var _samples := {}                   # kind -> [AudioStream...], the recorded effects
var _sample_last := {}               # kind -> index played last, so the same one never plays twice running
var tracks_played := 0               # for the smoke test

const SFX_DIR := "res://audio/sfx/"
const MUSIC_DIR := "res://audio/music/"
const AMB_DIR := "res://audio/amb/"
## How loud each recorded effect plays against the others (dB).
const SAMPLE_DB := {"click": -6.0, "coin": -3.0, "raise": -8.0, "phase": -3.0, "boss": -2.0, "heal": -1.0, "death": -3.0, "skill": -2.0, "fail": -4.0, "level": -5.0, "warn": -3.0, "thunder": 0.0}
## When every voice is taken: these are always heard (a heavy blow too, play()'s db), and the small ones give way.
const VOICES := 12
const GREAT := ["taunt", "focus", "shield", "execute", "curse", "elder", "kill", "death", "boss", "phase", "warn"]
const SMALL := ["click", "turn", "wait"]
const TRACK_DB := -5.0
## The whole game's built-in loudness, under the Options sliders: every sound, music and ambience pass through it.
## The recorded files are mastered near full scale, so the mix sits well below it (Dec 19: "lower sound volumes overall").
const MASTER_TRIM_DB := -8.0
## Tracks mastered hotter than the rest (measured mean loudness), brought level with the others.
const TRACK_TRIM_DB := {"boss_a": -2.0, "boss_b": -2.0, "boss_c": -2.0, "boss2_a": -3.5, "boss2_b": -3.5, "town_terror": -2.0}
## The fights' recorded music for a boss: phase one, then the harder second phase.
const BOSS_TRACKS := ["boss_a", "boss_b", "boss_c"]
const BOSS2_TRACKS := ["boss2_a", "boss2_b"]
## R111: how long a boss's track waits under its cue (the horn of its entrance, the swell of its second phase).
const CUE_WAIT := {"boss_horn": 2.4, "boss_phase": 2.0}


func _ready() -> void:
	_buses()
	for i in VOICES:
		_sfx_players.append(_player("SFX"))
		_heard.append([0, "", 0])
	for i in 12:
		_note_players.append(_player("MusicLead"))
	for i in 3:
		_pulse_players.append(_player("Music"))
	for k in SFX:
		_sfx[k] = _wav(_render_sfx(SFX[k]))
	_pulse = [_wav(_render_pulse(false)), _wav(_render_pulse(true))]
	_load_samples()


## Every recorded effect: audio/sfx/KIND_1.ogg, KIND_2.ogg ... (the kinds are whatever the files are named).
func _load_samples() -> void:
	var names := {}
	for f in ResourceLoader.list_directory(SFX_DIR):
		var base := f.get_basename()
		if f.get_extension() == "ogg" and base.contains("_"):
			names[base] = true
	var keys := names.keys()
	keys.sort()
	for base in keys:
		var kind: String = base.substr(0, base.rfind("_"))
		var st = load(SFX_DIR + base + ".ogg")
		if st is AudioStream:
			if not _samples.has(kind):
				_samples[kind] = []
			_samples[kind].append(st)


func has_samples(kind: String) -> bool:
	return _samples.has(kind)


func _buses() -> void:
	# Music (the volume slider) <- MusicPad (the breathing low-pass) and MusicLead (the echo); SFX beside it
	AudioServer.lock()   # a bus is added without it, while the audio thread walks the list
	for nm in ["SFX", "Music", "MusicPad", "MusicLead", "Ambience"]:
		if AudioServer.get_bus_index(nm) == -1:
			AudioServer.add_bus()
			AudioServer.set_bus_name(AudioServer.bus_count - 1, nm)
	AudioServer.set_bus_send(AudioServer.get_bus_index("SFX"), "Master")
	AudioServer.set_bus_send(AudioServer.get_bus_index("Music"), "Master")
	AudioServer.set_bus_send(AudioServer.get_bus_index("Ambience"), "Master")
	AudioServer.set_bus_send(AudioServer.get_bus_index("MusicPad"), "Music")
	AudioServer.set_bus_send(AudioServer.get_bus_index("MusicLead"), "Music")
	_lp = AudioEffectLowPassFilter.new()
	_lp.resonance = 0.75
	AudioServer.add_bus_effect(AudioServer.get_bus_index("MusicPad"), _lp)
	_echo = AudioEffectDelay.new()
	_echo.dry = 1.0
	_echo.tap1_active = false
	_echo.tap2_active = false
	_echo.feedback_active = true
	_echo.feedback_lowpass = 1800.0
	AudioServer.add_bus_effect(AudioServer.get_bus_index("MusicLead"), _echo)
	# a soft ceiling on the master so hits that land together never clip
	var lim := AudioEffectHardLimiter.new()
	lim.ceiling_db = -1.0
	AudioServer.add_bus_effect(0, lim)
	AudioServer.unlock()
	_apply_volumes()


func _player(bus: String) -> AudioStreamPlayer:
	var p := AudioStreamPlayer.new()
	p.bus = bus
	add_child(p)
	return p


func set_options(sound: bool, music_: bool, vol: float) -> void:
	sfx_on = sound
	music_on = music_
	music_vol = clampf(vol, 0.0, 1.0)
	_apply_volumes()
	if not music_on:
		hush()


func set_levels(master: float, sfx: float) -> void:
	master_vol = clampf(master, 0.0, 1.0)
	sfx_vol = clampf(sfx, 0.0, 1.0)
	_apply_volumes()


func _apply_volumes() -> void:
	AudioServer.set_bus_volume_db(0, MASTER_TRIM_DB + linear_to_db(maxf(0.0001, master_vol)))
	AudioServer.set_bus_mute(0, master_vol <= 0.0)
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("SFX"), linear_to_db(maxf(0.0001, sfx_vol)))
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Ambience"), linear_to_db(maxf(0.0001, amb_vol)))
	AudioServer.set_bus_mute(AudioServer.get_bus_index("Ambience"), amb_vol <= 0.0)
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Music"), linear_to_db(maxf(0.0001, music_vol)))
	AudioServer.set_bus_mute(AudioServer.get_bus_index("Music"), not music_on or music_vol <= 0.0)
	AudioServer.set_bus_mute(AudioServer.get_bus_index("SFX"), not sfx_on)


# ---------------------------------------------------------------- effects
## The browser's sfx(): [tone f0 f1 dur wave vol delay] and [noise dur vol cutoff delay], as in scenes.js.
const SFX := {
	"strike": [["n", .09, .25, 1800, 0], ["t", 140, 70, .1, "triangle", .18, 0]],
	"skill": [["n", .25, .12, 3000, 0], ["t", 300, 900, .22, "sine", .08, 0]],
	"hurt": [["t", 130, 55, .18, "square", .07, 0], ["n", .12, .15, 600, 0]],
	"heal": [["t", 440, 0, .12, "sine", .1, 0], ["t", 660, 0, .16, "sine", .1, .08]],
	"kill": [["t", 330, 110, .25, "sawtooth", .06, 0]],
	"raise": [["t", 180, 420, .5, "sine", .12, 0], ["t", 183, 425, .5, "sine", .06, 0]],
	"fail": [["t", 220, 90, .3, "triangle", .08, 0]],
	"coin": [["t", 1250, 0, .08, "triangle", .08, 0], ["t", 1650, 0, .12, "triangle", .08, .06]],
	"level": [["t", 523, 0, .18, "triangle", .1, 0], ["t", 659, 0, .18, "triangle", .1, .09], ["t", 784, 0, .18, "triangle", .1, .18], ["t", 1047, 0, .18, "triangle", .1, .27]],
	"warn": [["t", 310, 0, .12, "square", .06, 0], ["t", 310, 0, .12, "square", .06, .18]],
	"boss": [["t", 70, 40, .5, "sawtooth", .12, 0], ["n", .45, .2, 400, 0]],
	"death": [["t", 200, 40, .9, "sawtooth", .1, 0]],
	"guard": [["n", .12, .22, 700, 0], ["t", 95, 60, .18, "triangle", .16, 0], ["t", 880, 0, .3, "triangle", .035, .02]],
	"guardblow": [["n", .18, .3, 900, 0], ["t", 160, 45, .3, "square", .08, 0], ["t", 620, 560, .4, "triangle", .05, .03]],
	"carve": [["n", .05, .22, 4200, 0], ["n", .05, .22, 4200, .11], ["n", .05, .22, 4200, .22], ["t", 210, 0, .4, "triangle", .07, .3]],
	"phase": [["t", 55, 110, .7, "sawtooth", .1, 0], ["t", 82, 41, .8, "sawtooth", .07, .1], ["n", .6, .18, 300, 0]],
	"thunder": [["n", .12, .32, 2600, 0], ["n", 1.4, .3, 260, .05], ["t", 48, 30, 1.2, "sawtooth", .07, .05], ["n", .9, .16, 500, .5]],   # R88: the storm
	"crumble": [["n", .3, .14, 1400, 0], ["t", 900, 0, .05, "triangle", .05, 0], ["t", 750, 0, .05, "triangle", .05, .07], ["t", 600, 0, .05, "triangle", .05, .15], ["t", 450, 0, .05, "triangle", .05, .24], ["t", 120, 50, .3, "triangle", .06, 0]],
}


## What gives way to what when the voices are full: 0 small, 1 the rest, 2 always heard.
static func rank(kind: String, db := 0.0) -> int:
	return 2 if kind in GREAT or db > 0.0 else (0 if kind in SMALL else 1)


## The voice for a new sound: a free one ([]), or that of the smallest sound that may give way (a repeat of its own kind first, then
## the oldest); -1: it is not heard. taken: each voice's [rank, kind, the how manieth].
static func voice_for(taken: Array, kind: String, rnk: int) -> int:
	var free := taken.find([])
	if free >= 0 or rnk == 0:
		return free
	var best := -1
	var least := []
	for i in taken.size():
		var v: Array = taken[i]
		var weight := [v[0], 0 if v[1] == kind else 1, v[2]]
		if v[0] <= rnk and (best < 0 or weight < least):
			best = i
			least = weight
	return best


## db and pitch: on top of the kind's own (a heavy blow is louder and lower).
func play(kind: String, db := 0.0, pitch := 1.0) -> void:
	if not sfx_on or not (_sfx.has(kind) or _samples.has(kind)):
		return
	var now := Time.get_ticks_msec()
	var guard := kind + ("!" if db > 0.0 else "")   # a heavy blow right after a light one is still heard
	if now - int(_sfx_last.get(guard, -1000)) < 70:
		return
	var rnk := rank(kind, db)
	var at := voice_for(range(VOICES).map(func(i): return _heard[i] if _sfx_players[i].playing else []), kind, rnk)
	if at < 0:
		return
	_sfx_last[guard] = now
	_rr += 1
	_heard[at] = [rnk, kind, _rr]
	var p := _sfx_players[at]
	if _samples.has(kind):
		var vs: Array = _samples[kind]
		var i := randi() % vs.size()
		if vs.size() > 1 and i == int(_sample_last.get(kind, -1)):
			i = (i + 1) % vs.size()
		_sample_last[kind] = i
		p.stream = vs[i]
		p.pitch_scale = randf_range(0.94, 1.06) * pitch
		p.volume_db = float(SAMPLE_DB.get(kind, 0.0)) + db
	else:
		p.stream = _sfx[kind]
		p.pitch_scale = 1.0
		p.volume_db = 0.0
	p.play()


## Stops what still sounds of these kinds (a raising skipped), but not what this very press began.
func cut(kinds: Array) -> void:
	for i in _heard.size():
		var kind: String = _heard[i][1]
		if kind in kinds and Time.get_ticks_msec() - int(_sfx_last.get(kind, -1000)) > 100:
			_sfx_players[i].stop()


func has_sfx(kind: String) -> bool:
	return _sfx.has(kind) or _samples.has(kind)


func _render_sfx(ops: Array) -> PackedFloat32Array:
	var length := 0.0
	for op in ops:
		length = maxf(length, (op[3] + op[6] + 0.02) if op[0] == "t" else (op[1] + op[4]))
	var buf := PackedFloat32Array()
	buf.resize(int(length * RATE) + 1)
	var rng := RandomNumberGenerator.new()
	rng.seed = 1
	for op in ops:
		if op[0] == "t":
			_tone(buf, op[1], op[2], op[3], op[4], op[5], op[6])
		else:
			_noise(buf, op[1], op[2], op[3], op[4], rng)
	return buf


## tone(): exponential glide f0 -> f1, 10 ms exponential attack to vol, exponential fall to silence at dur.
func _tone(buf: PackedFloat32Array, f0: float, f1: float, dur: float, wave: String, vol: float, delay: float) -> void:
	var start := int(delay * RATE)
	var n := int((dur + 0.02) * RATE)
	var ph := 0.0
	for i in n:
		var t := float(i) / RATE
		var f := f0 * pow(f1 / f0, minf(t / dur, 1.0)) if f1 > 0 else f0
		var e := _env(t, 0.01, dur, vol)
		var dt := f / RATE
		ph = fmod(ph + dt, 1.0)
		if start + i < buf.size():
			buf[start + i] += _osc(wave, ph, dt) * e


## noise(): white noise falling linearly to nothing, through a low-pass.
func _noise(buf: PackedFloat32Array, dur: float, vol: float, freq: float, delay: float, rng: RandomNumberGenerator) -> void:
	var start := int(delay * RATE)
	var n := int(dur * RATE)
	var src := PackedFloat32Array()
	src.resize(n)
	for i in n:
		src[i] = rng.randf_range(-1.0, 1.0) * (1.0 - float(i) / n)
	src = _biquad(src, "lowpass", freq, 1.0, 1)
	for i in n:
		if start + i < buf.size():
			buf[start + i] += src[i] * vol


## The exponential envelope WebAudio draws: from 0.0001 up to peak over att, then down to 0.0001 at end.
static func _env(t: float, att: float, end: float, peak: float) -> float:
	if t < att:
		return 0.0001 * pow(peak / 0.0001, t / att)
	if t < end:
		return peak * pow(0.0001 / peak, (t - att) / maxf(0.0001, end - att))
	return 0.0


## One sample of a wave at phase ph (0-1); saw and square are band-limited (polyBLEP) the way the browser's are.
static func _osc(wave: String, ph: float, dt: float) -> float:
	match wave:
		"sine":
			return sin(TAU * ph)
		"triangle":
			return 1.0 - 4.0 * absf(ph - 0.5)
		"sawtooth":
			return 2.0 * ph - 1.0 - _blep(ph, dt)
		"square":
			return (1.0 if ph < 0.5 else -1.0) + _blep(ph, dt) - _blep(fmod(ph + 0.5, 1.0), dt)
	return 0.0


static func _blep(t: float, dt: float) -> float:
	if t < dt:
		t /= dt
		return t + t - t * t - 1.0
	if t > 1.0 - dt:
		t = (t - 1.0) / dt
		return t * t + t + t + 1.0
	return 0.0


## The browser's BiquadFilterNode (lowpass, bandpass, highpass), run `passes` times over a loop so its end meets its start.
static func _biquad(x: PackedFloat32Array, type: String, f: float, q: float, passes: int) -> PackedFloat32Array:
	var w := TAU * minf(f, RATE * 0.45) / RATE
	var a := sin(w) / (2.0 * q)
	var c := cos(w)
	var b0 := 0.0
	var b1 := 0.0
	var b2 := 0.0
	match type:
		"lowpass":
			b0 = (1.0 - c) / 2.0; b1 = 1.0 - c; b2 = b0
		"highpass":
			b0 = (1.0 + c) / 2.0; b1 = -(1.0 + c); b2 = b0
		_:
			b0 = a; b1 = 0.0; b2 = -a
	var a0 := 1.0 + a
	var a1 := -2.0 * c
	var a2 := 1.0 - a
	var y := PackedFloat32Array()
	y.resize(x.size())
	var x1 := 0.0
	var x2 := 0.0
	var y1 := 0.0
	var y2 := 0.0
	for p in passes:
		for i in x.size():
			var v := (b0 * x[i] + b1 * x1 + b2 * x2 - a1 * y1 - a2 * y2) / a0
			x2 = x1; x1 = x[i]; y2 = y1; y1 = v
			y[i] = v
	return y


static func _wav(buf: PackedFloat32Array, loop := false) -> AudioStreamWAV:
	var bytes := PackedByteArray()
	bytes.resize(buf.size() * 2)
	for i in buf.size():
		bytes.encode_s16(i * 2, int(clampf(buf[i], -1.0, 1.0) * 32767.0))
	var w := AudioStreamWAV.new()
	w.format = AudioStreamWAV.FORMAT_16_BITS
	w.mix_rate = RATE
	w.stereo = false
	w.data = bytes
	if loop:
		w.loop_mode = AudioStreamWAV.LOOP_FORWARD
		w.loop_begin = 0
		w.loop_end = buf.size()
	return w


## Scales a buffer so its loudest sample is 1 and returns the factor it was scaled by (played back as volume).
static func _normalize(buf: PackedFloat32Array) -> float:
	var m := 0.0001
	for v in buf:
		m = maxf(m, absf(v))
	for i in buf.size():
		buf[i] /= m
	return m


# ---------------------------------------------------------------- music
## The page's MUSIC graph for a theme: call with the bridge's state.music whenever the state changes.
func set_music(info: Dictionary) -> void:
	if not music_on or info.is_empty():
		return
	var scene := str(info.get("scene", ""))
	if scene == _scene:
		return
	# R111: a boss's horn as it enters, a dark swell as it turns; its own track comes in under the end of them
	var cue := ""
	if scene.begins_with("boss:") and not _scene.begins_with("boss:"):
		cue = "boss_horn"
	elif scene.ends_with("|2") and _scene == scene.trim_suffix("|2"):
		cue = "boss_phase"
	_scene = scene
	_fade_all()
	var track := track_for(scene)
	var wait: float = float(CUE_WAIT.get(cue, 0.0)) if cue != "" and ResourceLoader.exists(MUSIC_DIR + cue + ".ogg") else 0.0
	if track != "":
		_themes.append(_start_track(track, wait))
	else:
		_themes.append(_start_theme(info))
	if cue != "":
		sting(cue)


## The music fades out and stays out until the next set_music (a night's walk). An empty set_music changes nothing.
func hush() -> void:
	_fade_all()
	_scene = ""


## The recorded track for a place, or "" when it has none: town:BAND, gN (the gates), tower:N, rift, boss:NAME[|2].
static func track_for(scene: String) -> String:
	var file := ""
	if scene.begins_with("boss:"):
		var two := scene.ends_with("|2")
		var list: Array = BOSS2_TRACKS if two else BOSS_TRACKS
		var boss := scene.substr(5).trim_suffix("|2")
		file = list[absi(boss.hash()) % list.size()]
	elif scene.begins_with("tower"):
		file = "tower"
	elif scene.begins_with("town:"):
		file = "town_" + scene.substr(5)
	else:
		file = scene
	var path := MUSIC_DIR + file + ".ogg"
	return path if file != "" and ResourceLoader.exists(path) else ""


## A recorded track as a theme: it fades in and out with the others (_process) and loops.
## wait: seconds of silence first (R111: while a boss's horn sounds).
func _start_track(path: String, wait := 0.0) -> Dictionary:
	var st = load(path)
	if st is AudioStreamOggVorbis:
		st.loop = true
	var p := _player("Music")
	p.stream = st
	p.volume_db = -80.0
	if wait <= 0.0:
		p.play()
	tracks_played += 1
	return {"track": path, "fade": 0.0, "fading": false, "players": [p], "wait": wait, "db": TRACK_DB + float(TRACK_TRIM_DB.get(path.get_file().get_basename(), 0.0))}


## A short recorded phrase over the music (a room won, the defeat), once; the music under it dips while it plays.
func sting(sting_name: String) -> void:
	var path := MUSIC_DIR + sting_name + ".ogg"
	if not music_on or not ResourceLoader.exists(path):
		return
	var p := _player("Music")
	p.stream = load(path)
	p.volume_db = TRACK_DB
	p.play()
	p.finished.connect(p.queue_free)


func current_scene() -> String:
	return _scene


func _fade_all() -> void:
	for th in _themes:
		th.fading = true


func _start_theme(info: Dictionary) -> Dictionary:
	var P: Dictionary = info.P
	var M: Array = info.mode
	var _root := float(P.root)
	var th := {"P": P, "M": M, "V": info.get("voice"), "fade": 0.0, "fading": false, "players": [], "a": int(info.seed) & 0xffffffff,
		"next": _t + 1.2, "step": 0, "wander": 0, "shift": 0, "cut": float(P.cut), "water": P.get("noise") == "water"}
	# R85: the loops (pad, sub, noise) take ~150 ms to make, so they are made off the main thread, once per piece of
	# music, and join the theme when ready (it is fading in anyway)
	var key := "%s|%s" % [str(info.get("scene", "")), str(info.seed)]
	if _loop_cache.has(key):
		_attach_loops(th, key)
	elif not _loop_making.has(key):
		_loop_making[key] = [th]
		WorkerThreadPool.add_task(func():
			var made := _make_loops(info)
			_loops_made.call_deferred(key, made))
	else:
		_loop_making[key].append(th)
	_prerender(th)
	_echo.feedback_delay_ms = 60.0 / float(P.bpm) * 0.75 * 1000.0
	_echo.feedback_level_db = linear_to_db(float(P.get("echo", 0.36)))
	return th


## The theme's held loops (R85: static, so a worker thread can make them): [[stream, scale, bus, part]...], noise level.
static func _make_loops(info: Dictionary) -> Array:
	var loops := []   # [buffer, scale, bus, name]
	var nz := 0.0
	var P: Dictionary = info.P
	var M: Array = info.mode
	var root := float(P.root)
	var PD = info.get("pad")
	var L := 4.0   # loops whose every partial has a whole number of cycles, so they repeat without a seam
	if PD:
		var buf := PackedFloat32Array()
		buf.resize(int(L * RATE))
		var waves: Array = PD.w
		var notes: Array = PD.n
		for i in notes.size():
			var nn: int = M[2] if int(notes[i]) == 3 else int(notes[i])
			for det in [-6.0, 5.0]:
				var f := snappedf(root * pow(2.0, nn / 12.0) * pow(2.0, det / 1200.0), 1.0 / L)
				var ph := 0.0
				var wv := str(waves[i % waves.size()])
				for s in buf.size():
					ph = fmod(ph + f / RATE, 1.0)
					buf[s] += _osc(wv, ph, f / RATE) * 0.5
		loops.append([buf, _normalize(buf), "MusicPad", "pad"])
	var sub := PackedFloat32Array()
	sub.resize(int(L * RATE))
	var sf := snappedf(root / 2.0, 1.0 / L)
	for s in sub.size():
		sub[s] = sin(TAU * sf * s / RATE) * (0.5 if PD else 0.25)
	loops.append([sub, _normalize(sub), "Music", "sub"])
	if P.get("noise"):
		var NZ: Array = {"water": ["lowpass", 380, .05], "crackle": ["bandpass", 2600, .02], "hiss": ["highpass", 3200, .012], "scratch": ["bandpass", 1300, .018]}.get(str(P.noise), ["bandpass", 180, .03])
		var nb := PackedFloat32Array()
		nb.resize(2 * RATE)
		var r := RandomNumberGenerator.new()
		r.seed = int(info.seed)
		for s in nb.size():
			nb[s] = r.randf_range(-1.0, 1.0)
		nb = _biquad(nb, NZ[0], NZ[1], 1.0, 2)
		for s in nb.size():
			nb[s] *= NZ[2] * 8.0
		nz = NZ[2]
		loops.append([nb, _normalize(nb), "Music", "noise"])
	var out := []
	for lp in loops:
		out.append([_wav(lp[0], true), lp[1], lp[2], lp[3]])
	return [out, nz]


var _loop_cache := {}    # R85: "scene|seed" -> [[stream, scale, bus, part]...], noise level
var _loop_making := {}   # "scene|seed" -> the themes waiting for those loops


func _loops_made(key: String, made: Array) -> void:
	_loop_cache[key] = made
	for th in _loop_making.get(key, []):
		if _themes.has(th):
			_attach_loops(th, key)
	_loop_making.erase(key)


func _attach_loops(th: Dictionary, key: String) -> void:
	var made: Array = _loop_cache[key]
	if float(made[1]) > 0.0:
		th.nz = made[1]
	for lp in made[0]:
		var p := _player(lp[2])
		p.stream = lp[0]
		p.volume_db = -80.0
		p.set_meta("scale", lp[1])
		p.set_meta("part", lp[3])
		p.play()
		th.players.append(p)


## scRand: the page's seeded random numbers (an LCG), so the phrases come out the same.
func _rand(th: Dictionary) -> float:
	th.a = (int(th.a) * 1664525 + 1013904223) & 0xffffffff
	return float((int(th.a) >> 8) & 0xffff) / 65536.0


func _process(dt: float) -> void:
	_t += dt
	var keep := []
	for th in _themes:
		th.fade = clampf(th.fade + (dt / 1.5) * (-1.0 if th.fading else 1.0), 0.0, 1.0)
		if th.fading and th.fade <= 0.0:
			for p in th.players:
				p.queue_free()
			continue
		keep.append(th)
		if th.has("track"):
			if float(th.get("wait", 0.0)) > 0.0:   # R111: held back under a boss's cue
				th.wait = float(th.wait) - dt
				th.fade = 0.0
				if th.wait <= 0.0 and not th.fading:
					th.players[0].play()
				continue
			loud(float(th.get("db", TRACK_DB)) + linear_to_db(maxf(0.00001, float(th.fade))), th.players[0])
			continue
		var g: float = float(th.P.vol) * float(th.fade)
		for p in th.players:
			var part := str(p.get_meta("part"))
			var amp: float = g * float(p.get_meta("scale"))
			if part == "noise" and th.water:
				amp *= (8.0 + 5.0 * sin(TAU * 0.13 * _t)) / 8.0   # water laps
			loud(linear_to_db(maxf(0.00001, amp)), p)
		if not th.fading:
			_lp.cutoff_hz = th.cut + th.cut * 0.4 * sin(TAU * 0.06 * _t)
			_tick(th)
	_themes = keep


## Gives a playing voice its loudness, under the audio lock. Godot 4.8 puts the new loudness in a new record and frees the old one
## a frame later, even if the audio thread is still copying it (AudioServer._mix_step): without the lock, a rare crash.
## Not needed right after .stream is given: that stops the voice and lets go of what it played.
func loud(db: float, p: AudioStreamPlayer) -> void:
	if is_equal_approx(p.volume_db, db):
		return
	AudioServer.lock()
	p.volume_db = db
	AudioServer.unlock()


## musicTick: the motif, a varied answer that leans on it, then a wandering line with rests; a pulse under it.
func _tick(th: Dictionary) -> void:
	var P: Dictionary = th.P
	var beat := 60.0 / float(P.bpm)
	var mo: Array = P.get("motif", [0])
	var L := mo.size()
	var phrase := maxi(16, L * 4)
	if th.next < _t - 0.5:
		th.next = _t   # the clock ran late (a hitch): skip what was missed
	while th.next <= _t:
		var s: int = int(th.step) % phrase
		var half := s % 2 == 0
		if s == 0 and P.get("atonal"):
			th.shift = floori(_rand(th) * 12) - 6
		if half and P.get("lead"):
			@warning_ignore("integer_division")
			var i := s / 2
			var d = null
			if i < L:
				d = int(mo[i])
			elif i < 2 * L:
				if _rand(th) < 0.7:
					d = int(mo[i - L]) + (0 if i - L == L - 1 else [0, 0, 1, -1, 2][floori(_rand(th) * 5)])
			elif _rand(th) < float(P.dens) and not (float(P.get("rest", 0)) > 0 and _rand(th) < float(P.rest)):
				th.wander = clampi(int(th.wander) + [-2, -1, 1, 1, 2][floori(_rand(th) * 5)], -3, 9)
				d = th.wander
			if d != null:
				_note(th, int(d) + int(th.shift) if P.get("atonal") else _deg(th.M, int(d)))
		var drum := float(P.get("drum", 0))
		if drum > 0 and (half if P.get("march") else s % 4 == 0) and _rand(th) < 0.5 + drum / 2.0:
			var p := _pulse_players[_rp % _pulse_players.size()]
			_rp += 1
			p.stream = _pulse[1 if s % 8 == 0 else 0]
			p.volume_db = linear_to_db(maxf(0.00001, drum * float(P.vol) * th.fade))
			p.play()
		th.next += beat / 2.0
		th.step += 1


## Every note the theme can play (its wander stays within -3..9 steps, the motif and its answer a little above), made
## on a worker thread as the theme starts, so the first bars never wait for a render.
func _prerender(th: Dictionary) -> void:
	var V = th.V
	if V == null:
		return
	var semis := {}
	if th.P.get("atonal"):
		for n in range(-9, 22):
			semis[n] = true
	else:
		for d in range(-3, 14):
			semis[_deg(th.M, d)] = true
	var todo := []
	for n in semis:
		var f := float(th.P.root) * pow(2.0, (int(n) + 12 * (2 + int(V.oct))) / 12.0)
		var key := "%s|%s|%.2f" % [th.P.lead, JSON.stringify(V), f]
		if not _note_cache.has(key):
			_note_cache[key] = []   # being made
			todo.append([key, f])
	if todo.is_empty():
		return
	WorkerThreadPool.add_task(func():
		for t in todo:
			var buf := _render_note(V, t[1])
			_store_note.call_deferred(t[0], buf))


func _store_note(key: String, buf: PackedFloat32Array) -> void:
	_note_cache[key] = [_wav(buf), 0.25]


static func _deg(M: Array, d: int) -> int:
	var L := M.size()
	return int(M[posmod(d, L)]) + 12 * floori(float(d) / L)


func _note(th: Dictionary, semis: int) -> void:
	var V = th.V
	if V == null:
		return
	var f := float(th.P.root) * pow(2.0, (semis + 12 * (2 + int(V.oct))) / 12.0)
	var key := "%s|%s|%.2f" % [th.P.lead, JSON.stringify(V), f]
	if not _note_cache.has(key):
		var buf := _render_note(V, f)
		_note_cache[key] = [_wav(buf), 0.25]   # rendered at four times its level, for 16 bits
	elif _note_cache[key].is_empty():
		return   # still being made in the background: this one note is skipped rather than stalling a frame
	var c: Array = _note_cache[key]
	if c.is_empty():
		return
	var p := _note_players[_rr % _note_players.size()]
	_rr += 1
	p.stream = c[0]
	p.volume_db = linear_to_db(maxf(0.00001, float(c[1]) * float(th.P.vol) * th.fade))
	p.play()


## musicNote: one lead note: the voice's wave and envelope, detuned twins (a choir), a ring partial (bells, metal),
## vibrato (the single voice), and a low-pass.
func _render_note(V: Dictionary, f: float) -> PackedFloat32Array:
	rendered_notes += 1
	var wave := str(V.wave)
	var att := float(V.att)
	var dec := float(V.dec)
	var peak := 0.06 if wave == "sawtooth" or wave == "square" else 0.13
	var n := int((att + dec + 0.05) * RATE)
	var buf := PackedFloat32Array()
	buf.resize(n)
	var parts := [[f, 0.0, 1.0, true]]   # freq, detune cents, amplitude, takes vibrato
	if V.has("det"):
		parts.append([f, float(V.det), 1.0, false])
		parts.append([f, -float(V.det), 1.0, false])
	if V.has("ring"):
		parts.append([f * float(V.ring), 0.0, 0.25, false])
	var vib := float(V.get("vib", 0))
	for pt in parts:
		var ph := 0.0
		var base: float = pt[0] * pow(2.0, pt[1] / 1200.0)
		for i in n:
			var fr := base
			if pt[3] and vib > 0:
				fr += f * 0.012 * sin(TAU * vib * i / RATE)
			ph = fmod(ph + fr / RATE, 1.0)
			buf[i] += _osc(wave, ph, fr / RATE) * pt[2]
	if V.has("cut"):
		buf = _biquad(buf, "lowpass", float(V.cut), 1.0, 1)
	for i in n:
		buf[i] *= _env(float(i) / RATE, att, att + dec, peak)
	# its true level peaks at 0.06-0.13 a voice: stored four times louder so 16 bits keep its tail, played back at a quarter
	for i in n:
		buf[i] *= 4.0
	return buf


## musicPulse: a low thump falling to 36 Hz (louder on the bar).
func _render_pulse(acc: bool) -> PackedFloat32Array:
	var n := int(0.32 * RATE)
	var buf := PackedFloat32Array()
	buf.resize(n)
	var f0 := 78.0 if acc else 66.0
	var ph := 0.0
	for i in n:
		var t := float(i) / RATE
		var f := f0 * pow(36.0 / f0, minf(t / 0.25, 1.0))
		ph = fmod(ph + f / RATE, 1.0)
		buf[i] = sin(TAU * ph) * _env(t, 0.01, 0.3, 0.6 if acc else 0.42)
	return buf


# ---------------------------------------------------------------- R89: the air of a place
## Layers of sound that loop under the music while you are somewhere: rain, a storm's rumble, wind, the campfire,
## crickets, water dripping in the rooms under the ground. Each is made once, off the main thread, and fades in and out
## as the place or the weather changes (arena.gd says which layers and how loud).
const AMB_LEN := 8.0
const AMB_KINDS := ["rain", "storm", "wind", "fire", "crickets", "drips"]
var _amb := {}          # layer -> its player
var _amb_cache := {}    # layer -> AudioStreamWAV
var _amb_making := {}
var _amb_want := {}     # layer -> gain 0..1
var amb_made := 0       # for the smoke test


func set_ambience(layers: Dictionary) -> void:
	_amb_want = layers
	for n in layers:
		if not _amb_cache.has(n) and not _amb_making.has(n):
			_amb_making[n] = true
			var nm: String = n
			if ResourceLoader.exists(AMB_DIR + nm + ".ogg"):   # a recorded loop
				var st = load(AMB_DIR + nm + ".ogg")
				if st is AudioStreamOggVorbis:
					st.loop = true
				_amb_ready.call_deferred(nm, st)
				continue
			WorkerThreadPool.add_task(func():
				var w := make_amb(nm)
				_amb_ready.call_deferred(nm, w))
	_amb_sync()


func set_amb_vol(v: float) -> void:
	amb_vol = clampf(v, 0.0, 1.0)
	_apply_volumes()


func _amb_ready(n: String, w: AudioStream) -> void:
	_amb_cache[n] = w
	_amb_making.erase(n)
	amb_made += 1
	_amb_sync()


func _amb_sync() -> void:
	for n in _amb_want:
		if not _amb_cache.has(n):
			continue
		var p: AudioStreamPlayer = _amb.get(n)
		if p == null:
			p = _player("Ambience")
			p.stream = _amb_cache[n]
			p.volume_db = -60.0
			p.play(randf() * maxf(0.0, p.stream.get_length() - 0.5))
			_amb[n] = p
		var tw := p.create_tween()
		tw.tween_method(loud.bind(p), p.volume_db, linear_to_db(maxf(0.001, float(_amb_want[n]))), 1.6)
	for n in _amb.keys():
		if not _amb_want.has(n):
			var p: AudioStreamPlayer = _amb[n]
			_amb.erase(n)
			var tw := p.create_tween()
			tw.tween_method(loud.bind(p), p.volume_db, -60.0, 1.4)
			tw.tween_callback(p.queue_free)


## At quitting: every player stopped, the air's let go with their loops. Quitting while a layer was still fading in
## left its Ogg playbacks alive past the engine's clean-up (leaked instances on the title screen's shot).
func release() -> void:
	for p in get_children():   # an effect or a track still sounding leaks the same way
		if p is AudioStreamPlayer:
			p.stop()
			p.stream = null
	for p in _amb.values():
		if is_instance_valid(p):
			p.stop()
			p.stream = null
			p.free()
	_amb.clear()
	_amb_cache.clear()
	_amb_want = {}


## One layer's loop, AMB_LEN seconds that join without a seam (static: made on a worker thread).
static func make_amb(kind: String) -> AudioStreamWAV:
	var r := RandomNumberGenerator.new()
	r.seed = kind.hash()
	var pad := int(0.5 * RATE)
	var n := int(AMB_LEN * RATE) + pad
	var buf := PackedFloat32Array()
	buf.resize(n)
	match kind:
		"rain", "storm":
			var hiss := _white(r, n)
			hiss = _biquad(_biquad(_biquad(hiss, "highpass", 700.0, 0.7, 1), "lowpass", 4200.0, 0.7, 1), "lowpass", 6000.0, 0.7, 1)
			var body := _biquad(_white(r, n), "lowpass", 900.0, 0.7, 1)
			var heavy := 1.35 if kind == "storm" else 1.0
			for i in n:
				buf[i] = hiss[i] * 0.35 * heavy + body[i] * 0.25 * heavy
			for d in int(260 * heavy):   # single drops on leaves, stone and the dug earth
				_ping(buf, r.randi_range(0, n - 2000), r.randf_range(1800.0, 4800.0), 0.012, r.randf_range(0.05, 0.22))
			if kind == "storm":   # thunder far off, rolling twice through the loop
				var low := _biquad(_white(r, n), "lowpass", 110.0, 0.7, 2)
				for i in n:
					var t := float(i) / (n - pad)
					var am := 0.25 + 0.75 * pow(maxf(0.0, sin(TAU * t)), 3.0) + 0.5 * pow(maxf(0.0, sin(TAU * 2.0 * t + 1.3)), 4.0)
					buf[i] += low[i] * 3.2 * am
		"wind":
			var w := _biquad(_white(r, n), "bandpass", 420.0, 0.9, 1)
			var whistle := _biquad(_white(r, n), "bandpass", 980.0, 6.0, 1)
			for i in n:
				var t := float(i) / (n - pad)
				var am := 0.55 + 0.3 * sin(TAU * t) + 0.15 * sin(TAU * 3.0 * t + 1.0)
				var wh := maxf(0.0, sin(TAU * 2.0 * t + 0.4))
				buf[i] = w[i] * 1.6 * am + whistle[i] * 2.2 * wh * wh
		"fire":
			var roar := _biquad(_white(r, n), "lowpass", 260.0, 0.7, 2)
			for i in n:
				buf[i] = roar[i] * 1.4
			var pops := PackedFloat32Array()
			pops.resize(n)
			var at := 0
			while at < n - 3000:
				at += int(r.randf_range(0.01, 0.18) * RATE * (3.0 if r.randf() < 0.15 else 1.0))
				var span := r.randi_range(40, 260)
				var amp := r.randf_range(0.15, 0.9) * (1.6 if r.randf() < 0.08 else 1.0)
				for k in span:
					if at + k < n:
						pops[at + k] += r.randf_range(-1.0, 1.0) * amp * exp(-6.0 * k / span)
			pops = _biquad(pops, "highpass", 1400.0, 0.7, 1)
			for i in n:
				buf[i] += pops[i] * 0.55
		"crickets":
			for c in 3:
				var f := r.randf_range(4100.0, 4900.0)
				var at := r.randf_range(0.0, 0.6)
				var gap := r.randf_range(0.7, 1.3)
				var amp := r.randf_range(0.12, 0.3)
				while at < AMB_LEN - 0.3:
					for pulse in 3:
						var s0 := int((at + pulse * 0.045) * RATE)
						var ln := int(0.026 * RATE)
						for k in ln:
							if s0 + k < n:
								var env := sin(PI * k / ln)
								buf[s0 + k] += sin(TAU * f * k / RATE) * env * amp
					at += gap * r.randf_range(0.85, 1.15)
		"drips":
			var tone := _biquad(_white(r, n), "lowpass", 160.0, 0.7, 2)
			for i in n:
				buf[i] = tone[i] * 0.5
			for d in 16:
				var s0 := r.randi_range(0, n - int(0.8 * RATE))
				var f := r.randf_range(1100.0, 2100.0)
				var amp := r.randf_range(0.25, 0.6)
				for e in [[0, 1.0], [int(0.19 * RATE), 0.35], [int(0.38 * RATE), 0.14]]:   # the drip and its echoes
					_drip(buf, s0 + e[0], f, amp * e[1])
	# join the end to the start: the half second past the loop fades into its first half second
	var L := n - pad
	var out := PackedFloat32Array()
	out.resize(L)
	for i in L:
		out[i] = buf[i]
	for i in pad:
		var k := float(i) / pad
		out[i] = buf[i] * k + buf[L + i] * (1.0 - k)
	var m := 0.0001
	for v in out:
		m = maxf(m, absf(v))
	var g := 0.6 / m
	for i in L:
		out[i] *= g
	return _wav(out, true)


static func _white(r: RandomNumberGenerator, n: int) -> PackedFloat32Array:
	var b := PackedFloat32Array()
	b.resize(n)
	for i in n:
		b[i] = r.randf_range(-1.0, 1.0)
	return b


static func _ping(buf: PackedFloat32Array, at: int, f: float, dur: float, amp: float) -> void:   # a short bright tick
	var ln := int(dur * RATE)
	for k in ln:
		if at + k < buf.size():
			buf[at + k] += sin(TAU * f * k / RATE) * amp * exp(-7.0 * k / ln)


static func _drip(buf: PackedFloat32Array, at: int, f: float, amp: float) -> void:   # a drop into still water: a falling note
	var ln := int(0.09 * RATE)
	var ph := 0.0
	for k in ln:
		if at + k < buf.size():
			var t := float(k) / ln
			ph += f * (1.0 - 0.45 * t) / RATE
			buf[at + k] += sin(TAU * ph) * amp * exp(-5.0 * t) * minf(1.0, k / 40.0)

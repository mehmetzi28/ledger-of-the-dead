extends SceneTree
## Dev (animation pass): how fast each walk's feet pass over the ground and where each blow's weapon hand is over its clip
## (the numbers behind Model.STEP and Model.LAND). Needs dev/animprobe.gd. godot --headless --path godot -s res://dev/animprobe2.gd
func _init():
	var KK = load("res://scripts/kaykit.gd")
	var P = load("res://dev/animprobe.gd")
	var n: Node3D = KK.character("Skeleton_Warrior")
	root.add_child(n)
	var ap := AnimationPlayer.new()
	n.add_child(ap)
	ap.add_animation_library("", KK.library())
	var sk: Skeleton3D = n.find_child("Skeleton3D", true, false)
	var pr = P.new()
	var hr := sk.find_bone("handslot.r")
	var fl := sk.find_bone("foot.l")
	for a in ["Walking_A","Walking_B","Walking_C","Running_A","Running_B","Skeletons_Walking"]:
		var anim := ap.get_animation(a)
		ap.play(a)
		var ymin := 99.0
		var steps := 240
		var pts := []
		for i in steps + 1:
			ap.seek(anim.length * i / float(steps), true)
			var f: Vector3 = pr.gp(sk, fl).origin
			pts.append(f)
			ymin = minf(ymin, f.y)
		var vs := []
		for i in steps:
			if pts[i].y < ymin + 0.03:
				vs.append(absf(pts[i+1].z - pts[i].z) / (anim.length / steps))
		vs.sort()
		print("%s ground=%.2f u/s (n=%d)" % [a, vs[vs.size()/2] if vs.size() else 0.0, vs.size()])
	for a in ["Melee_1H_Attack_Chop","Melee_1H_Attack_Slice_Diagonal","Melee_1H_Attack_Slice_Horizontal","Melee_1H_Attack_Stab","Melee_2H_Attack_Chop","Melee_2H_Attack_Slice","Melee_2H_Attack_Stab","Melee_Block_Attack","Melee_Dualwield_Attack_Chop","Melee_Dualwield_Attack_Slice","Melee_Dualwield_Attack_Stab","Melee_Unarmed_Attack_Punch_A","Melee_Unarmed_Attack_Kick","Ranged_Magic_Shoot","Ranged_1H_Shoot","Ranged_Bow_Release","Throw","Skeletons_Taunt", "Ranged_Magic_Raise","Melee_1H_Attack_Jump_Chop"]:
		var anim := ap.get_animation(a)
		ap.play(a)
		var zt := 0.0; var zmax := -99.0; var yt := 0.0; var ymax := -99.0
		var row := ""
		for i in 41:
			var t := anim.length * i / 40.0
			ap.seek(t, true)
			var p: Vector3 = pr.gp(sk, hr).origin
			if p.z > zmax: zmax = p.z; zt = t
			if p.y > ymax: ymax = p.y; yt = t
			if i % 4 == 0: row += " %.0f%%:(%.2f,%.2f)" % [100.0*i/40.0, p.y, p.z]
		print("%s len=%.2f fwd@%.0f%% top@%.0f%% |%s" % [a, anim.length, 100*zt/anim.length, 100*yt/anim.length, row])
	quit()

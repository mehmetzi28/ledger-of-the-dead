extends SceneTree
# Dev probe (animation pass): when each KayKit attack lands (peak hand speed) and how fast each walk moves the feet.
func _init():
	var KK = load("res://scripts/kaykit.gd")
	var n: Node3D = KK.character("Skeleton_Warrior")
	root.add_child(n)
	var ap := AnimationPlayer.new()
	n.add_child(ap)
	ap.add_animation_library("", KK.library())
	var sk: Skeleton3D = n.find_child("Skeleton3D", true, false)
	var names := []
	for a in ap.get_animation_list():
		names.append(str(a))
	for a in names:
		var anim := ap.get_animation(a)
		if anim.length <= 0.0:
			continue
		ap.play(a)
		var hr := sk.find_bone("handslot.r")
		if a == "Idle_A": print("bones ", hr, " ", sk.find_bone("foot.l"), " ", sk.get_bone_count())
		var hl := sk.find_bone("handslot.l")
		var fl := sk.find_bone("foot.l")
		var best := 0.0
		var best_t := 0.0
		var prev := Vector3.ZERO
		var prevl := Vector3.ZERO
		var zmin := 99.0
		var zmax := -99.0
		var steps := int(anim.length * 120)
		for i in steps + 1:
			var t := anim.length * i / float(steps)
			ap.seek(t, true)
			var p := gp(sk, hr).origin
			var pl := gp(sk, hl).origin
			if fl >= 0:
				var f := gp(sk, fl).origin
				zmin = minf(zmin, f.z)
				zmax = maxf(zmax, f.z)
			if i > 0:
				var v := maxf((p - prev).length(), (pl - prevl).length())
				if v > best:
					best = v
					best_t = t
			prev = p
			prevl = pl
		print("%s len=%.2f peak=%.2f (%.0f%%) footz=%.2f" % [a, anim.length, best_t, 100.0 * best_t / anim.length, zmax - zmin])
	quit()


func gp(sk: Skeleton3D, b: int) -> Transform3D:
	var t := Transform3D(Basis(sk.get_bone_pose_rotation(b)).scaled(sk.get_bone_pose_scale(b)), sk.get_bone_pose_position(b))
	var p := sk.get_bone_parent(b)
	while p >= 0:
		t = Transform3D(Basis(sk.get_bone_pose_rotation(p)).scaled(sk.get_bone_pose_scale(p)), sk.get_bone_pose_position(p)) * t
		p = sk.get_bone_parent(p)
	return t

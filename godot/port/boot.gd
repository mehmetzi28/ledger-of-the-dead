extends SceneTree
# Loads the GDScript rules (godot/game) and runs their top-level code, as the built page does.
#   godot --headless --path godot -s res://port/boot.gd
func _init() -> void:
	var t0 := Time.get_ticks_msec()
	L_Order.run_all()
	print("BOOT OK in ", Time.get_ticks_msec() - t0, " ms")
	quit()

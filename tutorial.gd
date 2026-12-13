extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	modulate = Color(0.0, 0.0, 0.0, 1.0)
	var tween = create_tween()
	tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	tween.tween_property(self,"modulate",Color(1.0, 1.0, 1.0, 1.0),1.0)
	await tween.finished
	modulate = Color(1.0, 1.0, 1.0, 1.0)
	while Input.is_action_just_pressed("Space") != true:
		await get_tree().create_timer(0.01).timeout
	modulate = Color(1.0, 1.0, 1.0, 1.0)
	var tween2 = create_tween()
	tween2.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	tween2.tween_property(self,"modulate",Color(0.0, 0.0, 0.0, 1.0),1.0)
	await tween2.finished
	modulate = Color(0.0, 0.0, 0.0, 1.0)
	get_tree().change_scene_to_file("res://Scenes/game.scn")
	

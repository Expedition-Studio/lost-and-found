extends Node2D

@export var events: Array[String] = []

func _ready() -> void:
	$President/Sprite2D.texture = Global.fetch_pres()
	if Global.candidate == 2:
		$President/Sprite2D.global_position.y += 3
	while true:
		await get_tree().create_timer(randf_range(3.0, 10.0)).timeout
		$President/Sprite2D.texture = Global.match_blink()
		await get_tree().create_timer(randf_range(0.1, 0.3)).timeout
		$President/Sprite2D.texture = Global.fetch_pres()
		if randi_range(1,2) == 2:
			await get_tree().create_timer(0.3).timeout
			if randi_range(1,2) == 2: $AnimationPlayer.play("sway")
			else: $AnimationPlayer.play_backwards("sway")

var eventing
func random_event():
	if eventing: return
	var event = randi_range(0, len(events))
	match event:
		_:
			pass

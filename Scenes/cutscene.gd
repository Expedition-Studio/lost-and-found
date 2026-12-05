extends Node2D

@export var events: Array[String] = []

const TRUMP = preload("res://assets/trump.png")
const TRUMP_BLINK = preload("res://assets/trump-blink.png")

func _ready() -> void:
	$President/Sprite2D.texture = TRUMP
	while true:
		await get_tree().create_timer(randf_range(3.0, 10.0)).timeout
		$President/Sprite2D.texture = TRUMP_BLINK
		await get_tree().create_timer(randf_range(0.1, 0.3)).timeout
		$President/Sprite2D.texture = TRUMP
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

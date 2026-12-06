extends Node2D

@export var events: Array[String] = []

const TRUMP = preload("res://assets/trump.png")
const TRUMP_BLINK = preload("res://assets/trump-blink.png")

func blink_loop():
	while is_inside_tree():
		await get_tree().create_timer(randf_range(3.0, 10.0)).timeout
		$Player/Sprite2D.texture = Global.match_blink()
		await get_tree().create_timer(randf_range(0.1, 0.3)).timeout
		$Player/Sprite2D.texture = Global.fetch_pres()

func _ready() -> void:
	$President/Sprite2D.texture = TRUMP
	$Player/Sprite2D.texture = Global.fetch_pres()
	blink_loop()
	while is_inside_tree():
		await get_tree().create_timer(randf_range(3.0, 10.0)).timeout
		$President/Sprite2D.texture = TRUMP_BLINK
		await get_tree().create_timer(randf_range(0.1, 0.3)).timeout
		$President/Sprite2D.texture = TRUMP


func _process(_delta: float) -> void:
	if not $AnimationPlayer.is_playing():
		get_tree().change_scene_to_file("res://Scenes/main.tscn")

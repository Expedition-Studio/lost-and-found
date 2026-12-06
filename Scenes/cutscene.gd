extends Node2D

const TRUMP = preload("res://assets/trump.png")
const TRUMP_BLINK = preload("res://assets/trump-blink.png")
const DOOD_SWEEP  = preload("res://assets/dood-sweep.png")
const DOOD_SWEEP2  = preload("res://assets/dood-sweep2.png")

func blink_loop():
	while is_inside_tree():
		await get_tree().create_timer(randf_range(3.0, 10.0)).timeout
		$Player/Sprite2D.texture = Global.match_blink()
		await get_tree().create_timer(randf_range(0.1, 0.3)).timeout
		$Player/Sprite2D.texture = Global.fetch_pres()
		
func sweep_loop() -> void:
	$Security/Sprite2D.texture = DOOD_SWEEP
	while is_inside_tree():
		await get_tree().create_timer(randf_range(0.2, 0.8)).timeout
		$Security/Sprite2D.texture = DOOD_SWEEP
		await get_tree().create_timer(randf_range(0.2, 0.8)).timeout
		$Security/Sprite2D.texture = DOOD_SWEEP2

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

func rave():
	for e in range(14):
		for i in range(2):
			var light = find_child("D%d" % (i + 1))
			light.color.r = randf_range(0.35, 0.7)
			await get_tree().process_frame
			light.color.g = randf_range(0.35, 0.7)
			await get_tree().process_frame
			light.color.b = randf_range(0.35, 0.7)
			await get_tree().process_frame
		await get_tree().process_frame
	for e in range(10):
		for i in range(2):
			var light = find_child("D%d" % (i + 1))
			light.color.r = lerp(light.color.r, 0.0, 0.1)
			light.color.g = lerp(light.color.g, 0.0, 0.1)
			light.color.b = lerp(light.color.b, 0.0, 0.1)
			await get_tree().process_frame

func _on_skip_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/main.tscn")

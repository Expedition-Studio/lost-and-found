extends Node2D

func _ready() -> void:
	$President/Sprite2D.texture = Global.fetch_pres()
	if Global.candidate == 2:
		$President/Sprite2D.global_position.y += 3

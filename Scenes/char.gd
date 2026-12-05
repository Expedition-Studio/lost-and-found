extends Control

func _candidate(num: int) -> void:
	Global.candidate = num
	get_tree().change_scene_to_file("res://Scenes/cutscene.tscn")

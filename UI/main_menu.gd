extends Control

func _ready() -> void:
	for i in range(50):
		$"Flag Design/StarContainer".get_child(i)

func _on_credits_pressed() -> void:
	get_tree().change_scene_to_file("res://UI/Credits.tscn")

func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/char.tscn")

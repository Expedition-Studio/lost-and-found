extends Control

func _on_credits_pressed() -> void:
	get_tree().change_scene_to_file("res://UI/Credits.tscn")

func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/char.tscn")


func _on_audio_stream_player_finished() -> void:
	$AudioStreamPlayer.play()

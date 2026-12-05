extends Control

var scrolling = false
var scrollSpeed = 2.0

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if scrolling:
			scrollSpeed = 2.0
			while Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
				await get_tree().process_frame
				pass
			scrollSpeed = 1.0
		else:
			scrollSpeed = 1.0
			scrolling = true
			scroll()

func scroll():
	for i in range(len($Script.text)):
		$Script.visible_characters = i
		$Flag.modulate.a += 0.005
		await get_tree().create_timer(0.1 / scrollSpeed).timeout
	$Script.visible_ratio = 1.0
	$Leave.show()


func _on_leave_pressed() -> void:
	get_tree().change_scene_to_file("res://UI/main_menu.tscn")

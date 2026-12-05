extends Control

var scrolling = false
var scrollSpeed = 2.0

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if scrolling:
			scrollSpeed = 2.0
		else:
			scrollSpeed = 1.0
			scrolling = true
			scroll()

func scroll():
	for i in range(len($Label.text)):
		$Label.visible_characters = i
		await get_tree().create_timer(0.1).timeout

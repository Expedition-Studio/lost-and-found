extends Node

var candidate = 1

func fetch_pres() -> CompressedTexture2D:
	match candidate:
		1:
			return preload("res://assets/jack.png")
		2:
			return preload("res://assets/henry.png")
		3:
			return preload("res://assets/philip.png")
	return load("res://icon.svg")

func match_blink() -> CompressedTexture2D:
	match candidate:
		1:
			return preload("res://assets/jack-blink.png")
		2:
			return preload("res://assets/henry-blink.png")
		3:
			return preload("res://assets/philip-blink.png")
	return load("res://icon.svg")

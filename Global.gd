extends Node

var candidate = 1
var ending = ""
var stats = {
	"p": 80.0,
	"e": 60.0,
	"l": 90.0,
	"c": 10.0
}
var counter = 0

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

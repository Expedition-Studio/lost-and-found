extends Node2D

var ending_text = "if you are seeing this (in game) punch @freddie"

func _ready() -> void:
	$President/Sprite2D.texture = Global.fetch_pres()
	$Panel.size.y = 0.0
	for i in range(50):
		$Panel.size.y += 10
		await get_tree().process_frame
	var total = (Global.stats['p'] + Global.stats['c'] + Global.stats['l'] + Global.stats['e'])
	
	if Global.ending == "bankrupt":
		ending_text = "Bankrupt. Trump's lawyers are calling."
	elif Global.ending == "empty":
		ending_text = "Where'd everyone go?"
	elif Global.ending == "impeached":
		ending_text = "Impeached!"
	elif Global.ending == "chaos" or Global.stats['c'] / total >= 0.812:
		ending_text = "The Johnny Files got leaked!!"
		var tmpFile
		match Global.candidate:
			1:
				tmpFile = preload("res://assets/jack-files.png")
			2:
				tmpFile = preload("res://assets/henry-files.png")
			3:
				tmpFile = preload("res://assets/philip-files.png")
		$President/Sprite2D.texture = tmpFile
	elif Global.stats['l'] >= 80.0 and Global.stats['p'] >= 40.0:
		ending_text = "The people love you!"
	elif Global.stats['e'] > 92.0 and Global.stats['l'] > 40:
		ending_text = "The economy is booming! Well done for undoing Trump."
	elif Global.stats['p'] < 36.4:
		ending_text = "Ghost town..."
	elif Global.stats['e'] < 40.0:
		ending_text = "Where's Trump? We need him back."
	elif Global.stats['p'] > 98.0:
		ending_text = "We don't have for capacity for all these."
	elif Global.stats['c'] < 9:
		ending_text = "Tranquil..."

	else:
		ending_text = "How dull... you didn't really do anything, did you?"

	$Panel/Label.text = ("[b]" + ending_text + "[/b]" + "\n\n Economy: " + str(Global.stats["e"]) +"\n Population: " + str(Global.stats["p"]) +"\n Popularity: " + str(Global.stats["l"]) +"\n Chaos: " + str(Global.stats["c"]) + "\n\n And don't forget the most important stat of all!!! \n\n Counter: " + str(Global.counter))

func _on_audio_stream_player_finished() -> void:
	$AudioStreamPlayer.play()
func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://UI/main_menu.tscn")

extends Node2D

func _ready() -> void:
	$President/Sprite2D.texture = Global.fetch_pres()
	$Panel.size.y = 0.0
	for i in range(50):
		$Panel.size.y += 10
		await get_tree().process_frame
	var total = (Global.stats['p'] + Global.stats['c'] + Global.stats['l'] + Global.stats['e'])
	
	if Global.ending == "bankrupt":
		$Panel/Label.text = "Bankrupt. Trump's lawyers are calling."
	elif Global.ending == "empty":
		$Panel/Label.text = "Where'd everyone go?"
	elif Global.ending == "impeached":
		$Panel/Label.text = "Impeached!"
	elif Global.ending == "chaos" or Global.stats['c'] / total >= 0.812:
		$Panel/Label.text = "The Johnny Files got leaked!!"
	elif Global.stats['l'] / total >= 0.756 and Global.stats['p'] >= 40.0:
		$Panel/Label.text = "The people love you!"
	elif Global.stats['e'] > 92.0 and Global.stats['l'] > 40:
		$Panel/Label.text = "The economy is booming! Well done for undoing Trump."
	elif Global.stats['p'] < 36.4:
		$Panel/Label.text = "Where'd everyone go?"
	elif Global.stats['e'] < 40.0:
		$Panel/Label.text = "Where's Trump? We need him back."
	elif Global.stats['p'] > 98.0:
		$Panel/Label.text = "We don't have for capacity for all these."
	elif Global.stats['c'] < 9:
		$Panel/Label.text = "Tranquil..."

	else:
		$Panel/Label.text = "How dull... you didn't really do anything, did you?"


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://UI/main_menu.tscn")

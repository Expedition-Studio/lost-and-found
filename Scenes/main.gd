extends Node2D

signal lft_clck
signal choiceButton(arr: Array)

var counter = 0
var state = "playing"

@export var events: Array[Dictionary] = [
	{
		"speaker": "Assistant",
		"text": ["Economy crashed!", "What do you do??"],
		"choices": ["", ["Sell youngest child?", "Run a Hackathon?", "Become a dictatorship?"]],
		"rewards": [[], ["+e -p -l", "+p -e +l +c +c", "-p -e +l +c"]]
	},
	{
		"speaker": "Assistant",
		"text": ["The people are in a state of outrage.", "Soon they will be upon us."],
		"choices": ["", ["Prepare the firing squad.", "Give me a sword and shield.", "Nuke a random state to scare them off."]],
		"rewards": [[], ["-p -p -p -e -l", "-p +l +c", "-p -e -e -e -l -l +c"]]
	},
	{
		"speaker": "Assistant",
		"text": ["Your last born has caught a highly contagious disease."],
		"choices": [["Ignore them.", "Firing squad.", "Get the cure."]],
		"rewards": [["-p -l -l", "-e -p -l -l -l +c", "-e -e -e -l -l -l -c"]]
	},
	{
		"speaker": "Assistant",
		"text": ["I want a raise."],
		"choices": [["Give a $1 raise.", "Give a $500 raise.", "Fire them."]],
		"rewards": [["-e -l -l -c", "-e -e +l -c", "+e -l -l -p -l +c"]]
	},
	{
		"speaker": "Priest",
		"text": ["You have a funeral of your ally's king to attend."],
		"choices": [["Shoot the priest.", "Run away.", "Attend a day late."]],
		"rewards": [["-e -l -l -l +c +c +c +c -p", "+c +c +c +c +c -p -l", "+c -l -l -e"]]
	}
	
]

var stats = {
	"p": 80.0,
	"e": 60.0,
	"l": 90.0,
	"c": 10.0
}

var time_rate = 1.0

func _ready() -> void:
	$President/Sprite2D.texture = Global.fetch_pres()
	if Global.candidate == 2:
		$President/Sprite2D.global_position.y += 3
	random_event()
	while is_visible_in_tree():
		await get_tree().create_timer(randf_range(3.0, 7.1)).timeout
		$President/Sprite2D.texture = Global.match_blink()
		await get_tree().create_timer(randf_range(0.1, 0.3)).timeout
		$President/Sprite2D.texture = Global.fetch_pres()
		if randi_range(1,2) == 2:
			await get_tree().create_timer(0.3).timeout
			if randi_range(1,2) == 2: $AnimationPlayer.play("sway")
			else: $AnimationPlayer.play_backwards("sway")

var eventing = false
func random_event():
	while is_visible_in_tree():
		await get_tree().create_timer(randi_range(5, 10)).timeout
		while eventing: await get_tree().create_timer(0.5).timeout
		var event = events[randi_range(0, len(events) - 1)]
		eventing = true
		state = "event"
		time_rate = 0.15
		$Text.show()
		$Text/Container/Speaker.text = event['speaker']
		for indx in range(len(event['text'])):
			$Text/Container/Text.text = event['text'][indx]
			if event['choices'][indx]:
				for i in len(event['choices'][indx]):
					if i < len(event['rewards'][indx]):
						var btn = Button.new()
						btn.text = event['choices'][indx][i]
						$Text/Container/BtnCont.add_child(btn)
						var reward = event['rewards'][indx][i]
						btn.pressed.connect(func(): choiceButton.emit(reward))
					else: break
				var cReward = await choiceButton
				parse_rewards(cReward)
			else: await lft_clck
			for child in $Text/Container/BtnCont.get_children():
				child.queue_free()
			await get_tree().create_timer(0.5).timeout
		$Text.hide()
		time_rate = 1.0
		eventing = false
		if state == "ended": return
		state = "playing"

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		lft_clck.emit()

func parse_rewards(rewardArray: String) -> void:
	for reward in rewardArray.split(" "): stats[reward[1]] += (2 * randf() + 1) * (-1 if reward[0] == "-" else 1)
	for key in stats: stats[key] = clamp(stats[key], 0.0, 100.0)
	$Stats/HBox/Values/Economy.text = ("%.1f" % stats["e"]) + "%"
	$Stats/HBox/Values/Population.text = ("%.1f" % stats["p"]) + "%"
	$Stats/HBox/Values/Likedness.text = ("%.1f" % stats["l"]) + "%"
	$Stats/HBox/Values/Chaos.text = ("%.1f" % stats["c"]) + "%"
	check_lose()

func check_lose() -> void:
	if stats["e"] <= 0: end_game("bankrupt")
	elif stats["p"] <= 0: end_game("empty")
	elif stats["l"] <= 0: end_game("impeached")
	elif stats["c"] >= 100: end_game("chaos")

func end_game(reason: String) -> void:
	if state == "ended": return
	state = "ended"
	Engine.time_scale = 1.0
	Global.stats = stats
	Global.ending = reason
	get_tree().change_scene_to_file("res://Scenes/winscrene.tscn")

var playtime = 0.0
func _process(delta: float) -> void:
	if state == "ended": return
	playtime += (delta * time_rate)
	$Timer.text = "%.0f/365 days" % (playtime / 3.0)
	if playtime / 3.0 > 365: end_game("year_over")

func _on_pres_pressed() -> void:
	for i in range(5):
		$President/Sprite2D.scale += Vector2(0.1, 0.1)
		await get_tree().process_frame
	for i in range(10):
		$President/Sprite2D.scale -= Vector2(0.05, 0.05)
		await get_tree().process_frame

func _on_button_pressed() -> void:
	counter += 1
	if counter == 1000: parse_rewards("+e +e +e +p +p +p +l +l +l")

func _on_next_pressed() -> void:
	lft_clck.emit()

func _on_x_button_down() -> void:
	Engine.time_scale = 2.0

func _on_x_button_up() -> void:
	Engine.time_scale = 1.0

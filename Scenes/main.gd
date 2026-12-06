extends Node2D

signal lft_clck
signal choiceButton(arr: Array)

var counter = 0
var state = "playing"
var seconds_per_day = 0.25

@export var events: Array[Dictionary] = [
	{
		"speaker": "Assistant",
		"text": ["Economy crashed!", "What do you do??"],
		"choices": ["", ["Sell youngest child?", "Run a Hackathon?", "Become a dictatorship?"]],
		"rewards": [[], ["+e +e -l -l +c", "+e +l +c +c", "+e +e -l -l -l +c +c"]]
	},
	{
		"speaker": "Assistant",
		"text": ["The people are in a state of outrage.", "Soon they will be upon us."],
		"choices": ["", ["Prepare the firing squad.", "Give me a sword and shield.", "Nuke a random state to scare them off."]],
		"rewards": [[], ["-p -p -l -l +c", "-p +l +c", "-p -p -p -e -l +c +c +c"]]
	},
	{
		"speaker": "Assistant",
		"text": ["Your last born has caught a highly contagious disease."],
		"choices": [["Ignore them.", "Firing squad.", "Get the cure."]],
		"rewards": [["-p -l", "-p -l -l +c +c", "-e -e +l"]]
	},
	{
		"speaker": "Assistant",
		"text": ["I want a raise."],
		"choices": [["Give a $1 raise.", "Give a $500 raise.", "Fire them."]],
		"rewards": [["-l +c", "-e +l", "+e -l -l"]]
	},
	{
		"speaker": "Priest",
		"text": ["You have a funeral of your ally's king to attend."],
		"choices": [["Shoot the priest.", "Run away.", "Attend a day late."]],
		"rewards": [["-p -l -l +c +c +c", "-l +c", "-l -e"]]
	},
	{
		"speaker": "Treasury",
		"text": ["There's a dinosaur in the Treasury. It's... coding?"],
		"choices": [["Give it a Slack account.", "Make it Secretary of Defense.", "Museum. Now."]],
		"rewards": [["+e +c", "+l +c +c", "+e -l"]]
	},
	{
		"speaker": "Assistant",
		"text": ["A teenager rebuilt the IRS website over the weekend.", "It works better than ours."],
		"choices": ["", ["Ship it nationwide.", "Pay them in stickers.", "Classify it. Delete it."]],
		"rewards": [[], ["+e +e +c +c", "+l", "-l -l +c"]]
	},
	{
		"speaker": "Congress",
		"text": ["Prove you actually worked this year."],
		"choices": [["Show them my time-tracking stats.", "Print 400 blank pages.", "Use a mouse jiggler."]],
		"rewards": [["+l -e", "-l +c", "+l +c +c"]]
	},
	{
		"speaker": "Navy",
		"text": ["Pirates want to trade their doubloons for real dollars."],
		"choices": [["Make doubloons legal tender.", "Sink the pirates.", "Buy a parrot."]],
		"rewards": [["+l -e -e +c", "-p +c", "-e +l"]]
	},
	{
		"speaker": "Scientist",
		"text": ["We built a tiny game console out of spare parts."],
		"choices": [["One in every school!", "Sell it for $999.", "Play it all day."]],
		"rewards": [["-e +l +l", "+e +e -l -l", "-e +l +c"]]
	},
	{
		"speaker": "Security",
		"text": ["Someone keeps dropping boba at the White House gates."],
		"choices": [["Drink it.", "Investigate.", "Declare National Boba Day."]],
		"rewards": [["+l +c", "-e -c", "+l +l -e"]]
	},
	{
		"speaker": "General",
		"text": ["A dinosaur stole the nuclear codes and posted them in the lounge."],
		"choices": [["Ask nicely for them back.", "Post them everywhere so nobody cares.", "Ban the dinosaur."]],
		"rewards": [["-c -l", "+c +c +c +l", "-l -l -c"]]
	},
	{
		"speaker": "Treasurer",
		"text": ["The budget is now run by a bank full of teenagers.", "Weirdly, every receipt is public."],
		"choices": ["", ["Keep it.", "Hide the receipts.", "Audit them."]],
		"rewards": [[], ["+e +l +c", "+e -l -l +c", "-e -c"]]
	},
	{
		"speaker": "General",
		"text": ["The army built a robot that only draws pictures."],
		"choices": [["Fund the arts.", "Make it draw the new flag.", "Weaponise it."]],
		"rewards": [["-e +l", "+l +c", "+e -l -l +c +c"]]
	},
	{
		"speaker": "Ambassador",
		"text": ["Some teenagers in Galway want a grant for a game jam."],
		"choices": [["Grant it!", "Pitch it in 10 seconds.", "Deport them to Ireland."]],
		"rewards": [["-e +l +l", "+l +c", "-p -l"]]
	},
	{
		"speaker": "Assistant",
		"text": ["Congress is now speedrunning bills. Productivity up 400%."],
		"choices": [["Let them cook.", "Ban speedrunning.", "Join them."]],
		"rewards": [["+e +c +c", "-l -c", "+l +c +c -e"]]
	},
	{
		"speaker": "Chef",
		"text": ["Someone microwaved fish in the Oval Office."],
		"choices": [["Firing squad.", "Ban microwaves.", "Eat the fish."]],
		"rewards": [["-p -l +c +c", "-l +e", "+l -p"]]
	},
	{
		"speaker": "Assistant",
		"text": ["The Statue of Liberty is now a dinosaur holding a laptop.", "Nobody saw it happen."],
		"choices": ["", ["Leave it.", "Put her back.", "Make it bigger."]],
		"rewards": [[], ["+l +c", "-e", "-e -e +l +l +c"]]
	},
	{
		"speaker": "Teenager",
		"text": ["I finished my project. Can I have $5? Here's the GitHub link."],
		"choices": [["You ship, we ship.", "Ask for a demo video.", "Call it AI-generated."]],
		"rewards": [["-e +l +l", "+c", "-l -l +c"]]
	},
	{
		"speaker": "Coast Guard",
		"text": ["A shipwreck off the coast! The survivors only want wifi."],
		"choices": [["Give them wifi.", "Make them hack it.", "Leave them there."]],
		"rewards": [["-e +l +p", "+l +c", "-p -l"]]
	},
	{
		"speaker": "Wizard",
		"text": ["I can fix the economy with one spell."],
		"choices": [["Cast it!", "Counterspell!", "Make him Treasurer."]],
		"rewards": [["+e +e +c +c", "-c -c -e", "+e +c +c +c"]]
	},
	{
		"speaker": "Assistant",
		"text": ["Someone is juicing the economy. Literally. With a blender."],
		"choices": [["Taste it.", "Arrest them.", "Free juice for all."]],
		"rewards": [["+l +c", "-l -c", "-e +p +l"]]
	},
	{
		"speaker": "Engineer",
		"text": ["The national power grid runs on one Raspberry Pi."],
		"choices": [["Don't touch it.", "Buy a second one.", "Overclock it."]],
		"rewards": [["+c", "-e -c", "+e +e +c +c +c"]]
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
var deck = []
var pending_rewards = []
func random_event():
	while is_visible_in_tree():
		while eventing: await get_tree().create_timer(0.5).timeout
		if deck.is_empty():
			deck = events.duplicate()
			deck.shuffle()
		var event = deck.pop_back()
		eventing = true
		state = "event"
		time_rate = 0.5
		$Text/Forgot.hide()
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
				pending_rewards = event['rewards'][indx]
				$TimerTimer.start()
				$Text/Container/ClickTime.show()
				var cReward = await choiceButton
				pending_rewards = []
				$TimerTimer.stop()
				$Text/Container/ClickTime.hide()
				parse_rewards(cReward)
				for child in $Text/Container/BtnCont.get_children():
					child.queue_free()
				if is_inside_tree(): await get_tree().create_timer(0.5).timeout
			else: await lft_clck
		$Text.hide()
		time_rate = 1.0
		eventing = false
		if state == "ended": return
		state = "playing"
		await get_tree().create_timer(randf_range(3.5, 7.5)).timeout

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		lft_clck.emit()

func parse_rewards(rewardArray: String) -> void:
	for reward in rewardArray.split(" "): stats[reward[1]] += (4 * randf() + 3) * (-1 if reward[0] == "-" else 1)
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
	$Timer.text = "%.0f/365 days" % (playtime / seconds_per_day)
	if playtime / seconds_per_day > 365: end_game("year_over")
	$Text/Container/ClickTime.text = "%.2fs to choose" % $TimerTimer.time_left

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

func _on_timer_timer_timeout() -> void:
	$TimerTimer.stop()
	if pending_rewards.is_empty(): return
	$Text/Forgot.show()
	choiceButton.emit(pending_rewards.pick_random())

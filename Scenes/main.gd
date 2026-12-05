extends Node2D

signal lft_clck

@export var events: Array[Dictionary] = [
	{
		"speaker": "Assistant",
		"text": ["Economy crashed!", "What do you do??"],
		"choices": ["", ["Sell youngest child?", "Run a Hackathon?", "Become a dictatorship?"]],
		"rewards": [[], [["+e -p -l"], ["+p -e"], ["-p -e +l"]]]
	}
]
var stats = {
	"p": 100.0,
	"e": 100.0,
	"l": 100.0
}

func _ready() -> void:
	$President/Sprite2D.texture = Global.fetch_pres()
	if Global.candidate == 2:
		$President/Sprite2D.global_position.y += 3
	random_event()
	while true:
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
	while true:
		await get_tree().create_timer(randi_range(10, 15)).timeout
		if eventing: return
		var event = events[randi_range(0, len(events) - 1)]
		eventing = true
		$Text.show()
		$Text/Container/Speaker.text = event['speaker']
		for indx in range(len(event['text'])):
			$Text/Container/Text.text = event['text'][indx]
			if event['choices'][indx]:
				for choice in event['choices'][indx]:
					var btn = Button.new()
					btn.text = choice
					$Text/Container/BtnCont.add_child(btn)
					btn.connect('pressed', Callable(lft_clck.emit))
			await lft_clck
			for child in $Text/Container/BtnCont.get_children():
				child.queue_free()
			await get_tree().create_timer(0.5).timeout
		$Text.hide()
		eventing = false

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		lft_clck.emit()

func parse_rewards(rewardArray: String) -> void:
	for reward in rewardArray.split(" "): stats[reward[1]] += 2 * (-1 if reward[0] == "-" else 1)

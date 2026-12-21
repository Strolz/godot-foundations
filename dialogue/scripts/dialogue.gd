extends Control

var bodies := {
	"sophia": preload("res://assets/sophia.png"),
	"pink": preload("res://assets/pink.png")
}

var expressions := {
	"happy": preload("res://assets/emotion_happy.png"),
	"regular": preload("res://assets/emotion_regular.png"),
	"sad": preload("res://assets/emotion_sad.png"),
}

@export var dialogue_items: Array[Dictionary] = [
	{
		"expression": expressions["regular"],
		"text": "[wave]Hey, wake up![/wave]\nIt's time to make video games.",
		"character": bodies["pink"],
		"choices": {
			"Let me sleep a little longer": 2,
			"Let's do it!": 1
			}
	},
	{
		"expression": expressions["sad"],
		"text": "Great! Your first task will be to write a [b]dialogue tree[/b].",
		"character": bodies["sophia"],
		"choices": {
			"I will do my best": 3,
			"No, let me go back to sleep": 2,
			}
	},
	{
		"expression": expressions["happy"],
		"text": "Oh, come on! It'll be fun.",
		"character": bodies["pink"],
		"choices": {
			"No, really let me go back to sleep": 0,
			"Alright, I'll try": 1,
			}
	},
	{
		"expression": expressions["regular"],
		"text": "That's the spirit! [wave]You can do it![/wave]",
		"character": bodies["sophia"],
		"choices": {
			"Okay! (quit)": -1
		}
	},
]

@onready var rich_text_label: RichTextLabel = %RichTextLabel
@onready var audio_stream_player: AudioStreamPlayer2D = %AudioStreamPlayer2D
@onready var body: TextureRect = %Body
@onready var expression: TextureRect = $Body/Expression
@onready var action_buttons_container: VBoxContainer = %ActionButtonsContainer

func _ready() -> void:
	show_text(0)

func create_buttons(choices_data: Dictionary) -> void:
	for button in action_buttons_container.get_children():
		button.queue_free()
	for choice_text in choices_data:
		var button := Button.new()
		action_buttons_container.add_child(button)
		button.text = choice_text
		var target_line_idx: int = choices_data[choice_text]
		if target_line_idx == -1:
			button.pressed.connect(get_tree().quit)
		else:
			button.pressed.connect(show_text.bind(target_line_idx))

func show_text(current_item_index: int) -> void:
	var current_item := dialogue_items[current_item_index] 
	body.texture = current_item["character"]
	rich_text_label.text = current_item["text"]
	expression.texture = current_item["expression"]
	create_buttons(current_item["choices"])
	
	rich_text_label.visible_ratio = 0.0
	
	var tween := create_tween()
	var duration: float = rich_text_label.get_parsed_text().length() / 20.0
	tween.tween_property(rich_text_label, "visible_ratio", 1.0, duration)
	
	var sound_max_offset := audio_stream_player.stream.get_length() - duration
	var sound_start_position := randf() * sound_max_offset
	audio_stream_player.play(sound_start_position)
	tween.finished.connect(audio_stream_player.stop)
	
	for button: Button in action_buttons_container.get_children():
		button.visible = false
	tween.finished.connect(func() -> void:
		for button: Button in action_buttons_container.get_children():
			button.visible = true
	)
	
	slide_in()

func slide_in() -> void:
	var tween := create_tween()
	
	tween.set_trans(Tween.TRANS_QUART)
	tween.set_ease(Tween.EASE_OUT)
	
	body.position.x = 200.0
	tween.tween_property(body, "position:x", 0.0, 0.3)
	
	body.modulate.a = 0.0
	tween.parallel().tween_property(body, "modulate:a", 1.0, 0.3)

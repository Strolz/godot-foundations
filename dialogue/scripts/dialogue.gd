extends Control

@onready var rich_text_label: RichTextLabel = %RichTextLabel
@onready var next_button: Button = %NextButton
@onready var audio_stream_player: AudioStreamPlayer2D = %AudioStreamPlayer2D
@onready var body: TextureRect = %Body
@onready var expression: TextureRect = $Body/Expression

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
		"text": "[b]Roses are red[/b]",
		"character": bodies["pink"]
	},
	{
		"expression": expressions["sad"],
		"text": "Violets are blue",
		"character": bodies["sophia"]
	},
	{
		"expression": expressions["happy"],
		"text": "I'm learning about Arrays",
		"character": bodies["pink"]
	},
	{
		"expression": expressions["regular"],
		"text": "[tornado freq=3.0][rainbow val=1.0]And so are you![/rainbow][/tornado]",
		"character": bodies["sophia"]
	},
]

var current_item_index := 0

func _ready() -> void:
	show_text()
	next_button.pressed.connect(advance)

func show_text() -> void:
	var current_item := dialogue_items[current_item_index]
	body.texture = current_item["character"]
	rich_text_label.text = current_item["text"]
	expression.texture = current_item["expression"]
	
	rich_text_label.visible_ratio = 0.0
	
	var tween := create_tween()
	var duration: float = rich_text_label.get_parsed_text().length() / 20.0
	tween.tween_property(rich_text_label, "visible_ratio", 1.0, duration)
	
	var sound_max_offset := audio_stream_player.stream.get_length() - duration
	var sound_start_position := randf() * sound_max_offset
	audio_stream_player.play(sound_start_position)
	tween.finished.connect(audio_stream_player.stop)
	
	next_button.disabled = true
	tween.finished.connect(func() -> void:
		next_button.disabled = false
	)
	
	slide_in()
	
func advance() -> void:
	current_item_index += 1
	if dialogue_items.size() > current_item_index:
		show_text()
	else: 
		get_tree().quit()

func slide_in() -> void:
	var tween := create_tween()
	
	tween.set_trans(Tween.TRANS_QUART)
	tween.set_ease(Tween.EASE_OUT)
	
	body.position.x = 200.0
	tween.tween_property(body, "position:x", 0.0, 0.3)
	
	body.modulate.a = 0.0
	tween.parallel().tween_property(body, "modulate:a", 1.0, 0.3)

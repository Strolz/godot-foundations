extends Control

@onready var rich_text_label: RichTextLabel = %RichTextLabel
@onready var next_button: Button = %NextButton

var dialogue_items : Array[String] = [
	"Roses are red",
	"Violets are blue",
	"I'm learning about Arrays",
	"And so are you!"
]

var current_item_index := 0

func _ready() -> void:
	show_text()
	next_button.pressed.connect(advance)

func show_text() -> void:
	var current_item := dialogue_items[current_item_index]
	rich_text_label.text = current_item
	
	rich_text_label.visible_ratio = 0.0
	
	var tween := create_tween()
	var duration := 1.2
	tween.tween_property(rich_text_label, "visible_ratio", 1.0, duration)

func advance() -> void:
	current_item_index += 1
	if dialogue_items.size() > current_item_index:
		show_text()
	else: 
		get_tree().quit()

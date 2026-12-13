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

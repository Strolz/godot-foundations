@tool

extends Control

@export var dialogue_items: Array[DialogueItem] = []:
	set = set_dialogue_items

@onready var rich_text_label: RichTextLabel = $VBoxContainer/RichTextLabel
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var body: TextureRect = $Body
@onready var action_buttons_container: VBoxContainer = $VBoxContainer/ActionButtonsContainer


func set_dialogue_items(new_dialogue_items: Array[DialogueItem]) -> void:
	# intialize empty dialogue resources and refresh editor warnings
	for index in new_dialogue_items.size():
		if new_dialogue_items[index] == null:
			new_dialogue_items[index] = DialogueItem.new()
	dialogue_items = new_dialogue_items
	update_configuration_warnings()

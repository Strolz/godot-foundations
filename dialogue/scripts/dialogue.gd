# enable script execution in the editor 
@tool

# assign custom script icon in the editor 
@icon("res://assets/dialogue_scene_icon.svg")

extends Control

# expose dialogue items in the Inspector and assign custom setter
@export var dialogue_items: Array[DialogueItem] = []:
	set = set_dialogue_items

<<<<<<< HEAD
# cache node refernces
=======
# cache node references
>>>>>>> f7026497209a47c7617590ee52e2442d4ad45b3c
@onready var rich_text_label: RichTextLabel = %RichTextLabel
@onready var audio_stream_player: AudioStreamPlayer2D = %AudioStreamPlayer2D
@onready var body: TextureRect = %Body
@onready var expression: TextureRect = $Body/Expression
@onready var action_buttons_container: VBoxContainer = %ActionButtonsContainer

func _ready() -> void:
	# prevent gameplay intialization in the editor
	if Engine.is_editor_hint():
		return
	show_text(0)

func _get_configuration_warnings() -> PackedStringArray:
	# warn when no dialogue items are configured
	if dialogue_items.is_empty():
		return ["You need at least one dialogue item for the dialogue system to work."]
	return[]

func create_buttons(choices_data: Array[DialogueChoice]) -> void:
	# clear previous choices
	for button in action_buttons_container.get_children():
		button.queue_free()
	
	# generate and connect buttons based on dialogue choices
	for choice in choices_data:
		var button := Button.new()
		action_buttons_container.add_child(button)
		button.text = choice.text
		if choice.is_quit == true:
			button.pressed.connect(get_tree().quit)
		else:
			var target_line_idx := choice.target_line_idx
			button.pressed.connect(show_text.bind(target_line_idx))

func show_text(current_item_index: int) -> void:
	# load dialogue text reveal based on text length
	var current_item := dialogue_items[current_item_index] 
	body.texture = current_item.character
	rich_text_label.text = current_item.text
	expression.texture = current_item.expression
	create_buttons(current_item.choices)
	
	# animate dialogue text reveal based on text length
	rich_text_label.visible_ratio = 0.0
	
	var tween := create_tween()
	var duration: float = rich_text_label.get_parsed_text().length() / 20.0
	tween.tween_property(rich_text_label, "visible_ratio", 1.0, duration)
	
	# play dialogue audio from a randomized starting position
	var sound_max_offset := audio_stream_player.stream.get_length() - duration
	var sound_start_position := randf() * sound_max_offset
	audio_stream_player.play(sound_start_position)
	tween.finished.connect(audio_stream_player.stop)
	
	# hide dialogue choices until text reveal completes 
	for button: Button in action_buttons_container.get_children():
		button.visible = false
	tween.finished.connect(func() -> void:
		for button: Button in action_buttons_container.get_children():
			button.visible = true
	)
	
	slide_in()

func slide_in() -> void:
	# animate character entrance with movement and fade-in
	var tween := create_tween()
	
	tween.set_trans(Tween.TRANS_QUART)
	tween.set_ease(Tween.EASE_OUT)
	
	body.position.x = 200.0
	tween.tween_property(body, "position:x", 0.0, 0.3)
	
	body.modulate.a = 0.0
	tween.parallel().tween_property(body, "modulate:a", 1.0, 0.3)

func set_dialogue_items(new_dialogue_items: Array[DialogueItem]) -> void:
	# intialize empty dialogue resources and refresh editor warnings
	for index in new_dialogue_items.size():
		if new_dialogue_items[index] == null:
			new_dialogue_items[index] = DialogueItem.new()
	dialogue_items = new_dialogue_items
	update_configuration_warnings()

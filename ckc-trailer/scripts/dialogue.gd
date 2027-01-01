@tool

extends Control

@export var dialogue_items: Array[DialogueItem] = []:
	set = set_dialogue_items

@onready var rich_text_label: RichTextLabel = $VBoxContainer/RichTextLabel
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var body: TextureRect = $Body
@onready var action_buttons_container: VBoxContainer = $VBoxContainer/ActionButtonsContainer

func _ready() -> void:
	if Engine.is_editor_hint():
		return
	show_text(0)

func _get_configuration_warnings() -> PackedStringArray:
	if dialogue_items.is_empty():
		return ["You need at least one dialogue item for the dialogue system to work."]
	return []

func show_text(current_item_index: int) -> void:
	var current_item := dialogue_items[current_item_index]
	audio_stream_player_2d.stream = current_item.voice
	body.texture = current_item.pet
	rich_text_label.text = current_item.text
	create_buttons(current_item.choices)
	
	rich_text_label.visible_ratio = 0.0
	
	var tween := create_tween()
	var duration: float = rich_text_label.get_parsed_text().length() / 20.0
	tween.tween_property(rich_text_label, "visible_ratio", 1.0, duration)
	
	var sound_max_offset := audio_stream_player_2d.stream.get_length() - duration
	var sound_start_position := randf() * sound_max_offset
	audio_stream_player_2d.play(sound_start_position)
	tween.finished.connect(audio_stream_player_2d.stop)
	
	for button: Button in action_buttons_container.get_children():
		button.visible = false
	tween.finished.connect(func() -> void:
		for button: Button in action_buttons_container.get_children():
			button.visible = true
	)

func create_buttons(choices_data: Array[DialogueChoice]) -> void:
	for button in action_buttons_container.get_children():
		button.queue_free()
	
	for choice in choices_data:
		var button := Button.new()
		action_buttons_container.add_child(button)
		button.text = choice.text
		if choice.is_quit == true:
			button.pressed.connect(handle_quit)
		elif choice.next_scene != null:
			button.pressed.connect(
				get_tree().change_scene_to_packed.bind(choice.next_scene)
			)
		else:
			var target_line_idx := choice.target_line_idx
			button.pressed.connect(show_text.bind(target_line_idx))

func handle_quit() -> void:
	if OS.has_feature("web"):
		var window = JavaScriptBridge.get_interface("window")
		window.location.href = "https://antonstrolz.netlify.app/"
	else:
		get_tree().quit()

func set_dialogue_items(new_dialogue_items: Array[DialogueItem]) -> void:
	# intialize empty dialogue resources and refresh editor warnings
	for index in new_dialogue_items.size():
		if new_dialogue_items[index] == null:
			new_dialogue_items[index] = DialogueItem.new()
	dialogue_items = new_dialogue_items
	update_configuration_warnings()

extends Control

## cache node references 
@onready var slide_1: TextureRect = %Slide1
@onready var slide_2: TextureRect = %Slide2
@onready var rich_text_label_center: RichTextLabel = %RichTextLabelCenter
@onready var rich_text_label_lower: RichTextLabel = %RichTextLabelLower
@onready var slide_timer: Timer = $SlideTimer
@onready var chloe_bear: AudioStreamPlayer2D = $ChloeBear
@onready var background_music: AudioStreamPlayer2D = $BackgroundMusic
@onready var end_scene: Timer = $EndScene

# preload slideshow textures for keyed access
var slide_deck := {
	"first_slide": preload("res://assets/slides/CKC-Demo1.png"),
	"second_slide": preload("res://assets/slides/CKC-Demo2.png"),
	"third_slide": preload("res://assets/slides/CKC2027.png"),
	"closing": preload("res://assets/slides/source.png")
}

# define slideshow sequence 
var slides: Array[Dictionary] = [
	{
		"text": "ฅ^•ﻌ•^ฅ Coming Spring 2027 ฅ^•ﻌ•^ฅ"
	},
	{
		"slide": slide_deck["first_slide"],
		"text": "Bring charming pixel art to life, one color at a time."
	},
	{
		"slide": slide_deck["second_slide"],
		"text": "Unwind, get creative, and turn little moments into masterpieces."
	},
	{
		"slide": slide_deck["third_slide"],
		"text": "Grab a mug and settle in"
	},
	{
		"slide": slide_deck["closing"],
		"text": "Spring 2027"
	}
] 

# track current slide index
var current_slide_index := 0

func _ready() -> void:
	# start background music, connect the slide timer and begin slide show on scene load
	background_music.play()
	slide_timer.timeout.connect(show_slide)
	show_slide()
	end_scene.timeout.connect(handle_quit)
func show_slide() -> void:
	# reference current slide 
	var current_slide := slides[current_slide_index]
	
	# display the opening slide text and play the cat audio clip
	if current_slide_index == 0:
		rich_text_label_center.text = current_slide["text"]
		chloe_bear.play()
		
	# render slide text and textures in sequence  
	elif current_slide_index >= 1 && current_slide_index < slides.size() - 1:
		rich_text_label_center.visible = false
		rich_text_label_lower.text = current_slide["text"]
		slide_1.texture = current_slide["slide"]
	elif current_slide_index == slides.size() - 1:
		current_slide_index = slides.size() - 1
		rich_text_label_lower.visible = false
		slide_1.visible = false
		slide_2.texture = current_slide["slide"]
		rich_text_label_center.text = current_slide["text"]
		rich_text_label_center.visible = true
		slide_timer.stop()
		
	
	# next slide 
	current_slide_index += 1

func handle_quit() -> void:
	if OS.has_feature("web"):
		var window = JavaScriptBridge.get_interface("window")
		window.location.href = "https://antonstrolz.netlify.app/"
	else:
		get_tree().quit()
	

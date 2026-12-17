extends Control

@onready var slide_1: TextureRect = %Slide1
@onready var slide_2: TextureRect = %Slide2
@onready var rich_text_label_center: RichTextLabel = %RichTextLabelCenter
@onready var rich_text_label_lower: RichTextLabel = %RichTextLabelLower

var slide_deck := {
	"first_slide": preload("res://assets/slides/CKC-Demo1.png"),
	"second_slide": preload("res://assets/slides/CKC-Demo2.png"),
	"third_slide": preload("res://assets/slides/CKC2027.png"),
	"closing": preload("res://assets/slides/source.png")
}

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

var current_slide_index := 0

 

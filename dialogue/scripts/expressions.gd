extends Control

@onready var body: TextureRect = %Body
@onready var expression: TextureRect = %Expressions
@onready var row_bodies: HBoxContainer = %RowBodies
@onready var row_expressions: HBoxContainer = %RowExpressions

var bodies := {
	"sophia": preload("res://assets/sophia.png"),
	"pink": preload("res://assets/pink.png")
}

var expressions := {
	"happy": preload("res://assets/emotion_happy.png"),
	"regular": preload("res://assets/emotion_regular.png"),
	"sad": preload("res://assets/emotion_sad.png"),
	"angry": preload("uid://b2r3y8hgvp3bs")
}	

func _ready() -> void:
	create_buttons()
	create_expressions()
	
func create_buttons() -> void:
	for current_body: String in bodies:
		var button := Button.new()
		row_bodies.add_child(button)
		
		var key := current_body
		button.text = key.capitalize()
		
		button.pressed.connect(func() -> void:
			body.texture = bodies[key]
		)

func create_expressions() -> void:
	for current_expression: String in expressions:
		var button := Button.new()
		row_expressions.add_child(button)
		
		var key := current_expression
		button.text = key.capitalize()
		
		button.pressed.connect(func() -> void:
			expression.texture = expressions[key]
		)

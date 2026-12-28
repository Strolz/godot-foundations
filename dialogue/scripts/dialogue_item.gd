@icon("res://assets/dialogue_item_icon.svg")
class_name DialogueItem extends SlideShowEntry

@export_group("Choices")
## An array of choices. Each choice will become a button in the interface.
@export var choices: Array[DialogueChoice] = []

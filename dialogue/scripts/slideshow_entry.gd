class_name SlideShowEntry extends Resource

# expose character textures and dialogue text in the inspector
@export_group("Images") 
@export var expression : Texture2D
@export var character : Texture2D

@export_group("Text")
@export_multiline var text := ""

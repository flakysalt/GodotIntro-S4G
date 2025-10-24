extends Node

@export var games: Array[PackedScene]
@export var images: Array[Texture2D]
@export var background: TextureRect

var currentSelected = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_background_image()

func left_button_press():
	currentSelected -= 1
	if(currentSelected < 0):
		currentSelected = games.size() - 1
	set_background_image()


func right_button_press():
	currentSelected += 1
	if(currentSelected >= games.size()):
		currentSelected = 0
	set_background_image()

func set_background_image():
	if(currentSelected >= images.size()):
		print("The content of the images and scenes array should match, but they dont")
		return
	background.texture = images[currentSelected]
	
func load_game():
	get_tree().change_scene_to_packed(games[currentSelected])

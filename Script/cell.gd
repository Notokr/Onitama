@tool
class_name Cell
extends Node2D

var sprite: Sprite2D = Sprite2D.new();
var background: Sprite2D = Sprite2D.new();
var size: float:
	set(new_size):
		size = new_size
		background.scale = Vector2.ONE*new_size/512;
		sprite.scale = Vector2.ONE*new_size/512;

var type: int:
	set(new_value):
		type = new_value
		sprite.texture = load("res://" + str(new_value) + ".png")
	get:
		return type

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	background.texture = load("res://bg.png")
	background.scale = Vector2.ONE*size/512;
	add_child(background);
	sprite.scale = Vector2.ONE*size/512;
	add_child(sprite);


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

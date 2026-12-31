@tool
class_name Cell
extends Node2D

var sprite: Sprite2D;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var background: Sprite2D = Sprite2D.new();
	add_child(background);
	sprite = Sprite2D.new();
	sprite.texture = load("res://icon.svg")
	add_child(sprite);


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

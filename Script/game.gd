@tool
class_name Game
extends Node2D

var board_2d: Board2D;

@export var size: float = 100:
	set(new_size):
		size = new_size
		board_2d.size = new_size
	get:
		return size

func _ready() -> void:
	board_2d = Board2D.new()
	board_2d.size = size
	add_child(board_2d)

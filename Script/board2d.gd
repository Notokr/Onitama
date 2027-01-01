@tool
class_name Board2D
extends Node2D

var size: float:
	set(new_size):
		size = new_size
		for y in range(5):
			for x in range(5):
				var cell: Cell = board[y][x]
				cell.size = new_size
	get:
		return size
var board: Array[Array];

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for y in range(-2, 3):
		var row: Array[Cell] = [];
		for x in range(-2, 3):
			var cell: Cell = Cell.new();
			cell.position = Vector2(x, y)*size;
			cell.size = size;
			cell.background.flip_h = x%2==0
			cell.background.flip_v = y%2==0
			cell.type = ((x+2)%3)*10+(y+2)%2
			add_child(cell);
			row.push_back(cell);
		board.push_back(row);
	print("Loaded empty board")


func update_grid(new_grid: Array[Array]):
	for y in range(5):
		for x in range(5):
			var cell: Cell = board[y][x]
			cell.type = new_grid[y][x]

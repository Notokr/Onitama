@tool
extends Node2D

var board: Array[Array];
var board_2d: Node2D;

var cell_size: float = 100;

func _ready() -> void:
	board_2d = Node2D.new();
	for y in range(5):
		var row: Array[Cell] = [];
		for x in range(5):
			var cell: Cell = Cell.new();
			cell.position = Vector2(x, y)*cell_size
			
			board_2d.add_child(cell);
			row.push_back(cell);
		board.push_back(row);
	add_child(board_2d)
	print("YAAAY")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

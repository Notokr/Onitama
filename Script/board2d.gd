@tool
class_name Board2D
extends Node2D

@export
var size: float:
	set(new_size):
		size = new_size
		if not is_node_ready(): return
		for y in range(-2, 3):
			for x in range(-2, 3):
				var cell: Cell = board[y+2][x+2]
				cell.size = new_size
				cell.position = Vector2(x, y)*size;
	get:
		return size
var board: Array[Array];

signal cell_clicked(x, y)

var bounding_boxes: Array[Array] = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for y in range(-2, 3):
		var row: Array[Cell] = [];
		var brow: Array[Rect2] = [];
		for x in range(-2, 3):
			var cell: Cell = Cell.new();
			cell.position = Vector2(x, -y)*size;
			cell.size = size;
			cell.background.flip_h = x%2==0
			cell.background.flip_v = y%2==0
			#cell.type = ((x+2)%3)*10+(y+2)%2
			add_child(cell);
			var cell_rect: Rect2 = Rect2(cell.position - Vector2.ONE*size/2, Vector2.ONE*size)
			brow.push_back(cell_rect)
			row.push_back(cell);
		board.push_back(row);
		bounding_boxes.push_back(brow)
	print("Loaded empty board")


func update_grid(new_grid: Array[Array]):
	for y in range(5):
		for x in range(5):
			var cell: Cell = board[y][x]
			cell.type = new_grid[y][x]

func _input(event: InputEvent) -> void:
	if event.is_action_released("click"):
		for x in range(5):
			for y in range(5):
				var bounding_boxe: Rect2 = bounding_boxes[y][x]
				if bounding_boxe.has_point(get_local_mouse_position()):
					cell_clicked.emit(x, y)
					print("x"+str(x)+"y"+str(y))
					print(get_local_mouse_position())
					print(bounding_boxe)
					break;

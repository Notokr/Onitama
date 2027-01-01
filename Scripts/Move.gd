extends Node
class_name Move


var from_x: int;
var from_y: int;

var to_x: int;
var to_y: int;

var moved_piece: int = -1;
var to_piece: int = -1;

var moveSet: MoveSet;

func _init(from: Vector2i, to: Vector2i, _moveSet: MoveSet) -> void:
	self.from_x = from[0];
	self.from_y = from[1];
	self.to_x = to[0];
	self.to_y = to[1];
	self.moveSet = _moveSet;
	

func is_legal(board: Array[Array]) -> bool:
	moved_piece = board[from_y][from_x];
	to_piece = board[to_y][to_x];
	
	
	@warning_ignore("integer_division")
	var color_self: int = floori(moved_piece/10);
	@warning_ignore("integer_division")
	var color_capture: int = floori(to_piece/10);
	
	if (color_capture == 0): return true;
	if (color_capture == color_self): return false;
	
	return true;

func execute(board: Array[Array]) -> Array[Array]:
	if (moved_piece == -1 or to_piece == -1): 
		moved_piece = board[from_y][from_x];
		to_piece = board[to_y][to_x];
		
	board[from_y][from_x] = 0;
	board[to_y][to_x] = moved_piece;
	
	return board;

func undo(board: Array[Array]) -> Array[Array]:
	if (moved_piece == -1 or to_piece == -1): 
		moved_piece = board[from_y][from_x];
		to_piece = board[to_y][to_x];
		
	board[from_y][from_x] = moved_piece;
	board[to_y][to_x] = to_piece;
	
	return board;

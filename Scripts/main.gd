extends Node2D

var moveSets: Array[MoveSet];

func _ready() -> void:
	moveSets = getMoveSets();
	moveSets.shuffle();
	
	init_game();
	
	

var turn: int = 2;

var board: Array[Array] = [[20,20,21,20,20],
						   [0,0,0,0,0],
						   [0,0,0,0,0],
						   [0,0,0,0,0],
						   [10,10,11,10,10]];

var move_stack : Array[Move] = [];

var cards: Dictionary = {"player1": [], "player2": [], "discard": []};

var last_used_card: MoveSet = null;

func getMoveSets() -> Array[MoveSet]:
	var _moveSets: Array[MoveSet] = [];
	var files : PackedStringArray = DirAccess.open("res://Resource").get_files();
	for file in files:
		_moveSets.append(load("res://Resource/" + file));
	return _moveSets;
	
func init_game() -> void:
	cards["player1"] = [moveSets.pop_front(),moveSets.pop_front()];
	cards["player2"] = [moveSets.pop_front(),moveSets.pop_front()];
	cards["discard"] = [moveSets.pop_front()];
	
	turn = randi_range(1,2);
	
func select_card_and_piece(card: MoveSet, from_piece: Vector2i) -> Array[Array]:
	var sign_direction: int = ((turn - 1) * 2) -1;
	var moveset: Array[Vector2i] = [];
	for _moveset in card.moveset:
		moveset.append(_moveset * sign_direction);
	
	var _board: Array[Array] = board;
	last_used_card = card;
	for move in moveset:
		var x = clamp(move.x + from_piece.x, -1, 5);
		var y = clamp(move.y + from_piece.y, -1, 5);
		if (x == -1 || x == 5 || y == -1 || y == 5): continue;
		
		if (floori(_board[y][x]/10.0) == floori(_board[from_piece.y][from_piece.x]/10.0)):
			continue
		
		_board[y][x] = 9;
	
	return _board;
	
func can_move_piece(from_piece: Vector2i, to_piece: Vector2i) -> bool:
	var move: Move = Move.new(from_piece, to_piece, last_used_card);
	
	return move.is_legal(board);
	
func move_piece(from_piece: Vector2i, to_piece: Vector2i, ) -> Array[Array]:
	var move: Move = Move.new(from_piece, to_piece, last_used_card);
	
	move.execute(board);
	move_stack.append(move);
	
	cards["player" + str(turn)].remove(last_used_card);
	cards["player" + str(turn)].append(cards["discard"].pop_front());
	cards["discard"].append(last_used_card);
	turn = 1 if turn == 2 else 2;
	return board;
	
func undo_move() -> Array[Array]:
	var move: Move = move_stack.pop_back();
	move.undo(board);
	
	return board;
	

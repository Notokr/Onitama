@tool
extends Node2D

@export
var size: float = 100:
	set(new_size):
		size = new_size
		%Board2D.size = new_size
		$Polygon2D.scale = Vector2.ONE*new_size/100

@export
var card_data: MoveSet:
	set(new_value):
		card_data = new_value
		display_moves(new_value)

func display_moves(move_set: MoveSet):
	for y in range(5):
		for x in range(5):
			var cell: Cell = %Board2D.board[y][x]
			cell.type = 0
	%Board2D.board[2][2].type = 30
	for move in move_set.moveset:
		%Board2D.board[2-move.y][2+move.x].type = 31

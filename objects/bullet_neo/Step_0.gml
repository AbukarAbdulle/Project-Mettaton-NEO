event_inherited();
var m = 40;
if (x < battle_board.x - battle_board.left - m || x > battle_board.x + battle_board.right + m
 || y < battle_board.y - battle_board.up - m || y > battle_board.y + battle_board.down + m) {
	instance_destroy();
}
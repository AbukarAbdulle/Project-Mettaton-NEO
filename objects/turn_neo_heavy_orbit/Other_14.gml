var l = battle_board.x - battle_board.left;
var r = battle_board.x + battle_board.right;
var t = battle_board.y - battle_board.up;
var b = battle_board.y + battle_board.down;
switch (irandom(2)) {
	case 0: cannon_x = random_range(l + 20, r - 20); cannon_y = t - 30; break;
	case 1: cannon_x = l - 30; cannon_y = random_range(t + 15, b - 15); break;
	default: cannon_x = r + 30; cannon_y = random_range(t + 15, b - 15); break;
}
var l = battle_board.x - battle_board.left + 16;
var r = battle_board.x + battle_board.right - 16;
var t = battle_board.y - battle_board.up + 16;
var bt = battle_board.y + battle_board.down - 16;
var px, py;
switch (irandom(3)) {
	case 0: px = random_range(l, r); py = t; break;
	case 1: px = random_range(l, r); py = bt; break;
	case 2: px = l; py = random_range(t, bt); break;
	case 3: px = r; py = random_range(t, bt); break;
}
instance_create_depth(px, py, 0, ping_neo);
alarm[0] = 60;
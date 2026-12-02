if (instance_number(bomb_red_neo) < max_bombs) {
	var l = battle_board.x - battle_board.left;
	var r = battle_board.x + battle_board.right;
	var t = battle_board.y - battle_board.up;
	var b = battle_board.y + battle_board.down;
	var sx, sy;
	switch (irandom(3)) {
		case 0: sx = random_range(l + 10, r - 10); sy = t + 10; break;
		case 1: sx = random_range(l + 10, r - 10); sy = b - 10; break;
		case 2: sx = l + 10; sy = random_range(t + 10, b - 10); break;
		default: sx = r - 10; sy = random_range(t + 10, b - 10); break;
	}
	instance_create_depth(sx, sy, 0, bomb_red_neo);
}
alarm[0] = bomb_gap;
if (count < 4) {
	var l = battle_board.x - battle_board.left;
	var r = battle_board.x + battle_board.right;
	var t = battle_board.y - battle_board.up;
	var s = instance_create_depth(choose(l + 20, r - 20), t + 20, 0, sphere_neo);
	s.direction = random_range(220, 320);
	s.speed = 2;
	count += 1;
	alarm[0] = 70;
}
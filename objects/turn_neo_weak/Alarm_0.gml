var t = battle_board.y - battle_board.up;
var b = battle_board.y + battle_board.down;
var dir = choose(1, -1);
var sx = (dir == 1) ? battle_board.x - battle_board.left - 10 : battle_board.x + battle_board.right + 10;
var gap = random_range(t + 10, b - 60);

for (var yy = t + 6; yy < b; yy += 16) {
	if (yy > gap && yy < gap + 55) continue;
	var s = instance_create_depth(sx, yy, 0, bullet_neo);
	s.sprite_index = spr_neo_bullet_stream;
	s.hspeed = 1.5 * dir;
	s.damage = 6;
}
alarm[0] = 70;
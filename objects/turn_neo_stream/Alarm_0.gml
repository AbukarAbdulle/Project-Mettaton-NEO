var dir = (row mod 2 == 0) ? 1 : -1;
var top = battle_board.y - battle_board.up;
var bottom = battle_board.y + battle_board.down;
gap = clamp(gap + choose(-24, 0, 24), top + 10, bottom - 50);
var sx = (dir == 1) ? battle_board.x - battle_board.left - 10 : battle_board.x + battle_board.right + 10;

for (var yy = top + 6; yy < bottom; yy += 12) {
	if (yy > gap && yy < gap + 40) {
		continue;
	}
	var b = instance_create_depth(sx, yy, 0, bullet_neo);
	b.sprite_index = spr_neo_bullet_stream;
	b.hspeed = 3 * dir;
	b.damage = 6;
}
row += 1;
alarm[0] = 35;
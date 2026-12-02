var l = battle_board.x - battle_board.left;
var r = battle_board.x + battle_board.right;
var t = battle_board.y - battle_board.up;
var b = battle_board.y + battle_board.down;
var w = r - l;
var h = b - t;

var side = irandom(3);
for (var i = 1; i <= 3; i++) {
	var sx, sy, tx, ty;
	if (side == 0 || side == 1) {
		tx = l + w * i / 4 + random_range(-15, 15);
		ty = (side == 0) ? t + h * 0.35 : b - h * 0.35;
		sx = tx;
		sy = (side == 0) ? t + 8 : b - 8;
	} else {
		ty = t + h * i / 4 + random_range(-8, 8);
		tx = (side == 2) ? l + w * 0.3 : r - w * 0.3;
		sy = ty;
		sx = (side == 2) ? l + 8 : r - 8;
	}
	var bomb = instance_create_depth(sx, sy, 0, bomb_neo);
	bomb.target_x = tx + random_range(-10, 10);
	bomb.target_y = ty + random_range(-10, 10);
}
alarm[0] = 100;
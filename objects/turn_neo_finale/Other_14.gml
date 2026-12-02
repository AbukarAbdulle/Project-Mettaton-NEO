var l = battle_board.x - battle_board.left;
var r = battle_board.x + battle_board.right;
var t = battle_board.y - battle_board.up;
var b = battle_board.y + battle_board.down;
var bx = random_range(l + 15, r - 15);
var by = random_range(t + 15, b - 15);

if (irandom(5) == 0) {
	var rb = instance_create_depth(bx, by, 0, bomb_red_neo);
	rb.fuse = 75;
	rb.warn = 18;
	rb.thick = 20;
	rb.spd = 0.8;
	rb.beam_dmg = 35;
} else {
	var bb = instance_create_depth(bx, by, 0, bomb_neo);
	bb.target_x = bx;
	bb.target_y = by;
	bb.fuse = irandom_range(48, 72);
	bb.cross = false;
	bb.shrapnel = 6;
	bb.beam_dmg = 35;
}
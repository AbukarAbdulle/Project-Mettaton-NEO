if (fuse <= warn) {
	var l = battle_board.x - battle_board.left;
	var r = battle_board.x + battle_board.right;
	var t = battle_board.y - battle_board.up;
	var b = battle_board.y + battle_board.down;
	var a = ((fuse div 3) mod 2 == 0) ? 0.6 : 0.25;
	draw_set_alpha(a);
	draw_set_color(c_red);
	draw_rectangle(l, y - thick / 2, r, y + thick / 2, true);
	draw_rectangle(x - thick / 2, t, x + thick / 2, b, true);
	draw_set_alpha(1);
	draw_set_color(c_white);
}
draw_self();
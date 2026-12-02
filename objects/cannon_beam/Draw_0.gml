surface_set_target(Battle_GetBoardSurface());
draw_self();
surface_reset_target();

var l = battle_board.x - battle_board.left;
var r = battle_board.x + battle_board.right;
var t = battle_board.y - battle_board.up;
var b = battle_board.y + battle_board.down;
if (horizontal) {
	if (from_far) {
		draw_sprite_ext(spr_neo_cannon, 0, r + 34, pos, 0.25, 0.25, 0, c_white, 1);
	} else {
		draw_sprite_ext(spr_neo_cannon, 0, l - 34, pos, -0.25, 0.25, 0, c_white, 1);
	}
} else {
	if (from_far) {
		draw_sprite_ext(spr_neo_cannon, 0, pos, b + 34, 0.25, 0.25, -90, c_white, 1);
	} else {
		draw_sprite_ext(spr_neo_cannon, 0, pos, t - 34, 0.25, 0.25, 90, c_white, 1);
	}
}
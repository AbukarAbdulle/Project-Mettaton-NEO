surface_set_target(Battle_GetBoardSurface());
var cx = battle_board.x;
var cy = battle_board.y;
var len = 400;
var x1 = cx + lengthdir_x(len, angle);
var y1 = cy + lengthdir_y(len, angle);
var x2 = cx - lengthdir_x(len, angle);
var y2 = cy - lengthdir_y(len, angle);
var col = (beam_col == 0) ? c_orange : c_aqua;

if (!active) {
	draw_set_alpha(((warn_t div 3) mod 2 == 0) ? 0.9 : 0.35);
	draw_line_width_colour(x1, y1, x2, y2, 2, col, col);
} else {
	draw_set_alpha(1);
	draw_line_width_colour(x1, y1, x2, y2, thick, col, col);
	draw_line_width_colour(x1, y1, x2, y2, max(2, thick / 4), c_white, c_white);
}
draw_set_alpha(1);
surface_reset_target();
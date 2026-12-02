surface_set_target(Battle_GetBoardSurface());
var ww = image_xscale * 8;
var hh = image_yscale * 8;
for (var yy = 0; yy < hh; yy += 8) {
	if (side == -1) {
		for (var xx = x + ww - 8; xx > x - 8; xx -= 8) {
			draw_sprite(spr_neo_wall, 0, xx, y + yy);
		}
	} else {
		for (var xx = x; xx < x + ww; xx += 8) {
			draw_sprite(spr_neo_wall, 0, xx, y + yy);
		}
	}
}
surface_reset_target();
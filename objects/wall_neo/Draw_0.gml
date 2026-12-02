surface_set_target(Battle_GetBoardSurface());
var w = sprite_get_width(sprite_index);
var h = sprite_get_height(sprite_index);
for (var xx = 0; xx < image_xscale * w; xx += w) {
	for (var yy = 0; yy < image_yscale * h; yy += h) {
		draw_sprite(sprite_index, 0, x + xx, y + yy);
	}
}
surface_reset_target();
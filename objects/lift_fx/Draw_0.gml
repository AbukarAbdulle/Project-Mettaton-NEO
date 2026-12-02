if (shown) {
	for (var xx = 54; xx < 266; xx += 5) {
		var c = ((xx div 5) mod 2 == 0) ? make_color_rgb(170, 14, 30) : make_color_rgb(120, 8, 20);
		draw_sprite_ext(spr_pixel, 0, xx, 200, 5, 240, 0, c, 1);
	}
}

for (var i = 0; i < array_length(streaks); i++) {
	var s = streaks[i];
	draw_sprite_ext(spr_pixel, 0, s.sx, s.sy, 2, s.len, 0, s.col, 0.8);
}
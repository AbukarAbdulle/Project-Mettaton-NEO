draw_sprite_ext(spr_pixel, 0, 0, 0, 640, 480, 0, c_black, 1);

if (cone_alpha > 0) {
	draw_set_alpha(cone_alpha);
	draw_set_color(c_white);
	draw_triangle(92, lamp_y + 86, 0, 250, 330, 250, false);
	draw_triangle(548, lamp_y + 86, 310, 250, 640, 250, false);
	draw_set_alpha(1);
}

draw_sprite_ext(spr_neo_spotlight, 0, 40, lamp_y, 1.3, 1.3, 0, c_white, 1);
draw_sprite_ext(spr_neo_spotlight, 0, 600, lamp_y, -1.3, 1.3, 0, c_white, 1);

for (var i = 0; i < array_length(puffs); i++) {
	var p = puffs[i];
	var c = make_color_rgb(p.shade, p.shade, p.shade);
	draw_sprite_ext(spr_neo_smoke, p.frame, p.px, p.py, p.s, p.s, 0, c, p.a);
}

if (sil_alpha > 0) {
	draw_sprite_ext(spr_ex_silhouette, 0, 320, 250, 1.4, 1.4, 0, c_white, sil_alpha);
}
if (ex_alpha > 0) {
	draw_sprite_ext(spr_mettaton_ex, 0, 320, 250, 1.4, 1.4, 0, c_white, ex_alpha);
}
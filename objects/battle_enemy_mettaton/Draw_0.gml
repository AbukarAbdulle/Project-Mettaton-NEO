var oy = tired ? 6 + sin(tired_t / 25) * 3 : 0;
if (form == 1) {
	var c = make_color_rgb(light_value, light_value, light_value);
	draw_sprite_ext(spr_neo_battle_lights, 0, x, y + oy, image_xscale, image_yscale, 0, c, image_alpha);
}

if (sprite_index == spr_neo_battle_body) {
	var br = sin(anim_t / 20);
	var sy = image_yscale * (1 + br * 0.025);
	draw_sprite_ext(spr_neo_battle_nohead, 0, x, y + oy, image_xscale, sy, 0, image_blend, image_alpha);

	var hb = sin(anim_t / 20 - 0.8) * 2;
	var rot = sin(anim_t / 35) * 3;
	if (tired) rot = -8 + sin(tired_t / 25) * 2;
	var hx = x - 1 * image_xscale;
	var hy = y + oy - 78 * sy + hb;
	var hs = tired ? spr_neo_battle_head_tired : spr_neo_battle_head;
	draw_sprite_ext(hs, 0, hx, hy, image_xscale, image_yscale, rot, image_blend, image_alpha);
} else {
	draw_sprite_ext(sprite_index, image_index, x, y + oy, image_xscale, image_yscale, 0, image_blend, image_alpha);
}
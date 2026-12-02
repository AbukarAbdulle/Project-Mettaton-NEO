surface_set_target(Battle_GetBoardSurface());
draw_self();
if (active && swap_t <= warn) {
	var nxt = (sprite_index == spr_neo_lights) ? spr_neo_lights_b : spr_neo_lights;
	var a = ((swap_t div 4) mod 2 == 0) ? 0.35 : 0.15;
	draw_sprite_ext(nxt, 0, x, y, image_xscale, image_yscale, image_angle, c_yellow, a);
}
surface_reset_target();
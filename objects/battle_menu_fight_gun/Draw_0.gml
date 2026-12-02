surface_set_target(Battle_GetBoardSurface());
draw_self();
if (image_alpha == 1) {
	for (var i = 0; i < bar_count; i++) {
		var img = 0;
		var col = c_white;
		if (bar_hit[i] > 0) {
			img = (blink div 4) mod 2;
			if (bar_perfect[i]) col = c_yellow;
		}
		if (bar_hit[i] != 0) {
			draw_sprite_ext(spr_battle_menu_fight_aim, img, bar_x[i], y, 1, 1, 0, col, 1);
		}
	}
}
surface_reset_target();
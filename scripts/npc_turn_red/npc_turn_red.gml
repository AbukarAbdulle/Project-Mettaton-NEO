function npc_turn_red() {
	with (npc_mettaton) {
		var h = sprite_height;
		sprite_index = spr_mettaton_box_silent;
		var s = h / sprite_get_height(sprite_index);
		image_xscale = s;
		image_yscale = s;
	}
	audio_play_sound(snd_hero, 0, false);
}
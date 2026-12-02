x = battle_board.x;
y = battle_board.y;
image_angle += spin;

if (!active) {
	start_t -= 1;
	image_alpha = ((start_t div 4) mod 2 == 0) ? 0.4 : 0.15;
	if (start_t <= 0) {
		active = true;
		image_alpha = 1;
	}
} else {
	swap_t -= 1;
	if (swap_t <= 0) {
		sprite_index = (sprite_index == spr_neo_lights) ? spr_neo_lights_b : spr_neo_lights;
		spin = -spin;
		swap_t = swap_time;
		audio_play_sound(snd_b, 0, false);
	}
}

event_inherited();
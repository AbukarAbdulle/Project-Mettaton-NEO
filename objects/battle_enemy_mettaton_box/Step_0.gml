if (dying) {
	die_t += 1;
	if (die_t < 90) {
		if (die_t mod 3 == 0) {
			image_blend = choose(c_white, c_red, c_yellow);
			x = 320 + irandom_range(-4, 4);
			audio_play_sound(choose(snd_mtt1, snd_mtt3, snd_mtt5, snd_mtt7), 0, false);
		}
	} else {
		x = 320;
		image_blend = c_white;
		image_alpha = max(0, image_alpha - 0.015);
		if (image_alpha <= 0 && !show_started) {
			show_started = true;
			instance_create_depth(0, 0, 0, neo_transform);
		}
	}
}
function lift_start() {
	if (!instance_exists(lift_fx)) {
		instance_create_depth(0, 0, 50, lift_fx);
	}
	with (lift_fx) {
		active = true;
		shown = true;
		rumble = audio_play_sound(snd_lift_rumble, 0, true);
		audio_sound_gain(rumble, 0.6, 0);
	}
	audio_play_sound(snd_lift_stop, 0, false);
	Camera_Shake(3, 3, 2, 2);
}
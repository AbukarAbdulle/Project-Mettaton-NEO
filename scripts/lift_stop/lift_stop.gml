function lift_stop() {
	with (lift_fx) {
		active = false;
		if (rumble != -1) {
			audio_stop_sound(rumble);
		}
	}
	audio_play_sound(snd_lift_stop, 0, false);
	Camera_Shake(4, 4, 2, 2);
}
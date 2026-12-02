angle += spin;

if (swap_every > 0) {
	turned += abs(spin);
	if (turned >= swap_every) {
		turned -= swap_every;
		beam_col = 1 - beam_col;
	}
}

if (!active) {
	warn_t -= 1;
	if (warn_t <= 0) {
		active = true;
		audio_play_sound(mus_sfx_gunshot, 0, false);
	}
} else {
	life -= 1;
	if (life <= 0) {
		instance_destroy();
	}
}
var s = Input_IsHeld(INPUT.CONFIRM) ? spd * 4 : spd;

if (!finished) {
	scroll -= s;
	if (scroll + total_h < -20) {
		finished = true;
	}
} else {
	end_alpha = min(1, end_alpha + 0.01);
	if (end_alpha >= 1 && Input_IsPressed(INPUT.CONFIRM)) {
		audio_stop_all();
		game_restart();
	}
}
alpha = min(1, alpha + 0.01);
if (alpha >= 1) {
	ready = true;
}

if (ready) {
	if (Input_IsPressed(INPUT.UP) || Input_IsPressed(INPUT.DOWN)) {
		choice = 1 - choice;
		audio_play_sound(snd_menu_switch, 0, false);
	}
	if (Input_IsPressed(INPUT.CONFIRM)) {
		audio_play_sound(snd_menu_confirm, 0, false);
		if (choice == 0) {
			global.mtt_retry = true;
			Player_SetHp(Player_GetHpMax());
			room_set_persistent(room_mettaton, false);
			room_goto(room_core_hall);
		} else {
			game_restart();
		}
	}
}
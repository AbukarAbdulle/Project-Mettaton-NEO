function room_go_red() {
	with (npc_mettaton) {
		red_t = 60;
	}
	audio_play_sound(snd_b, 0, false);
}
if (variable_global_exists("mtt_retry") && global.mtt_retry) {
	global.mtt_retry = false;
	room_persistent = false;
	room_restart();
	exit;
}

if (phase == 1) {
	phase = 3;
	visible = false;
}
if (hp <= 0) {
	if (!dying) {
		dying = true;
		die_t = 0;
		BGM_Stop(5);
		Battle_SetDialogAutoEnd(false);
	}
	exit;
}
event_inherited();
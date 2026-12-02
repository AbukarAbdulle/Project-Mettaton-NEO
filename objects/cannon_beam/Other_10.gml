if (active) {
	var bad = true;
	if (beam_col == 0) bad = !moved;
	if (beam_col == 1) bad = moved;
	if (bad) {
		Player_Hurt(damage);
		Battle_CallSoulEventHurt();
	}
}
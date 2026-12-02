event_inherited();
opener = "This is the finale.";
Battle_SetTurnInfo(BATTLE_TURN.TIME, 4040);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_LEFT, 100);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_RIGHT, 100);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_UP, 80);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_DOWN, 80);
tm = 0;
bomb_t = 30;
running = false;
xa = noone;
xb = noone;

make_x = function(_ang, _col, _warn, _life, _thick, _spin) {
	var o = instance_create_depth(0, 0, 0, x_beam_neo);
	o.angle = _ang;
	o.beam_col = _col;
	o.warn_t = _warn;
	o.life = _life;
	o.thick = _thick;
	o.spin = _spin;
	return o;
};
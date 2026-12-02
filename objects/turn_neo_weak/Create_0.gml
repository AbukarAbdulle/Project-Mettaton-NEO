event_inherited();
with (battle_enemy_mettaton) {
	other.opener = weak_lines[irandom(array_length(weak_lines) - 1)];
}
Battle_SetTurnInfo(BATTLE_TURN.TIME, 300);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_LEFT, 100);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_RIGHT, 100);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_UP, 65);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_DOWN, 65);
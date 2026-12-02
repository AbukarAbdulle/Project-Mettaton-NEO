event_inherited();
x = 320;
Battle_SetEnemyCenterPos(_enemy_slot, 320, 160);

Battle_SetEnemyName(_enemy_slot, (form == 0) ? "* Mettaton EX" : "* Mettaton NEO");
Battle_SetEnemyActionNumber(_enemy_slot, 2);
Battle_SetEnemyActionName(_enemy_slot, 0, "* Check");
Battle_SetEnemyActionName(_enemy_slot, 1, "* Pose");
Battle_SetEnemyDEF(_enemy_slot, -700);

if (object_index == battle_enemy_mettaton) {
	Battle_SetMenuDialog((form == 0) ? "* Mettaton EX makes his&  premiere!" : "* Mettaton NEO blocks&  the way.");
}
event_inherited();
opener = "Orbit me.{pause}{clear}Everybody does&eventually.";
Battle_SetTurnInfo(BATTLE_TURN.TIME, 480);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_LEFT, 100);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_RIGHT, 100);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_UP, 70);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_DOWN, 70);
depth = DEPTH_BATTLE.BULLET_OUTSIDE_LOW;

orb_count = 4;
orb_scale = 3;
inset = 14;
orbit_pos = 0;
orbit_speed = 1.5;
orbit_max = 3.5;
orbs = [];

fire_gap = 45;
warn = 20;
shot_speed = 3.5;
aim_t = 60;
shots = 0;
cannon_x = 0;
cannon_y = 0;
running = false;
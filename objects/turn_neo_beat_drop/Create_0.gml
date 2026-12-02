event_inherited();
opener = "Feel the rhythm?&Orange, blue, orange.&Try to keep up.";
Battle_SetTurnInfo(BATTLE_TURN.TIME, 540);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_LEFT, 90);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_RIGHT, 90);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_UP, 60);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_DOWN, 60);

beat = 40;        // Abstand zwischen zwei Schlägen am Anfang
beat_min = 28;    // so schnell wird es am Ende
warn_time = 24;   // so lange ist die farbige Warnung sichtbar
pause = 45;       // Pause nach vier Schlägen
count = 0;
event_inherited();
opener = "I'm rolling out&the red carpet.{pause}{clear}It just happens&to explode.";
Battle_SetTurnInfo(BATTLE_TURN.TIME, 480);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_LEFT, 100);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_RIGHT, 100);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_UP, 70);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_DOWN, 70);
n = 4;            // Bomben pro Reihe und pro Spalte
chain = 10;       // Abstand zwischen zwei Explosionen in der Kette
wave_gap = 110;   // Abstand zwischen zwei Wellen
wave = 0;
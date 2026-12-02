event_inherited();
opener = "The walls are closing&in. How dramatic.&How thrilling.";
Battle_SetTurnInfo(BATTLE_TURN.TIME, 480);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_LEFT, 100);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_RIGHT, 100);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_UP, 70);
Battle_SetTurnInfo(BATTLE_TURN.BOARD_DOWN, 70);

gap_min = 56;      // so breit ist der Gang am Ende
close_time = 120;  // so lange brauchen die Wände zum Zufahren
sway = 45;         // so weit wandert der Gang nach links und rechts
sway_speed = 50;   // kleiner = Gang wandert schneller
drop_gap = 18;     // Abstand zwischen fallenden Kugeln

t_count = 0;
running = false;
wl = noone;
wr = noone;
gap_x = battle_board.x;
gap_w = 100;
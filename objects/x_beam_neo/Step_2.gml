if (!instance_exists(battle_soul)) exit;
moved = (battle_soul.x != px || battle_soul.y != py);
if (!active) exit;

var dx = battle_soul.x - battle_board.x;
var dy = battle_soul.y - battle_board.y;
var d = abs(dx * lengthdir_y(1, angle) - dy * lengthdir_x(1, angle));

if (d < thick / 2 + 4) {
	var bad = (beam_col == 0) ? !moved : moved;
	if (bad && battle_soul._inv <= 0) {
		Player_Hurt(damage);
		Battle_CallSoulEventHurt();
	}
}
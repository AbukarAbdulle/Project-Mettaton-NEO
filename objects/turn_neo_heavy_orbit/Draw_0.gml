if (!running) exit;
var a = 0;
if (instance_exists(battle_soul)) {
	a = point_direction(cannon_x, cannon_y, battle_soul.x, battle_soul.y) - 180;
}
var col = (aim_t <= warn && (aim_t div 3) mod 2 == 0) ? c_red : c_white;
draw_sprite_ext(spr_neo_cannon, 0, cannon_x, cannon_y, 0.25, 0.25, a, col, 1);
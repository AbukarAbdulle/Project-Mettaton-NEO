event_inherited();
if (!running) exit;

var L = battle_board.x - battle_board.left + inset;
var R = battle_board.x + battle_board.right - inset;
var T = battle_board.y - battle_board.up + inset;
var B = battle_board.y + battle_board.down - inset;
var W = R - L;
var H = B - T;
var P = 2 * (W + H);

orbit_pos += orbit_speed;
orbit_speed = min(orbit_max, orbit_speed + 0.005);

for (var i = 0; i < array_length(orbs); i++) {
	var o = orbs[i];
	if (!instance_exists(o)) continue;
	var p = (orbit_pos + i * P / array_length(orbs)) mod P;
	if (p < W) {
		o.x = L + p; o.y = T;
	} else if (p < W + H) {
		o.x = R; o.y = T + (p - W);
	} else if (p < 2 * W + H) {
		o.x = R - (p - W - H); o.y = B;
	} else {
		o.x = L; o.y = B - (p - 2 * W - H);
	}
}

aim_t -= 1;
if (aim_t <= 0 && instance_exists(battle_soul)) {
	var s = instance_create_depth(cannon_x, cannon_y, 0, bullet_neo);
	s.sprite_index = spr_neo_bullet_aimed;
	s.image_xscale = 2;
	s.image_yscale = 2;
	s.direction = point_direction(cannon_x, cannon_y, battle_soul.x, battle_soul.y);
	s.speed = shot_speed;
	s.damage = 20;
	audio_play_sound(mus_sfx_gunshot, 0, false);
	shots += 1;
	if (shots mod 2 == 0) event_user(4);
	aim_t = fire_gap;
}
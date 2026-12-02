event_inherited();
if (!running) exit;
tm += 1;

var gap = 0;
if (tm < 900) gap = lerp(30, 12, tm / 900);
else if (tm < 1800) gap = 24;
else if (tm < 2700) gap = 45;
else if (tm < 3600) gap = 14;

if (gap > 0) {
	bomb_t -= 1;
	if (bomb_t <= 0) {
		event_user(4);
		bomb_t = gap;
	}
}

if (tm >= 900 && tm < 1800 && (tm - 900) mod 150 == 0) {
	var c = irandom(1);
	var first = irandom(1);
	make_x(45, c, 18 + first * 30, 90, 18, 0);
	make_x(-45, 1 - c, 18 + (1 - first) * 30, 90, 18, 0);
}

if (tm == 1800) {
	with (x_beam_neo) instance_destroy();
	xa = make_x(45, 0, 18, 900, 18, 0.4);
	xb = make_x(-45, 1, 18, 900, 18, 0.4);
	xa.swap_every = 180;
	xb.swap_every = 180;
}
if (tm > 1800 && tm < 2700) {
	var sp = lerp(0.4, 1.2, (tm - 1800) / 900);
	if (instance_exists(xa)) xa.spin = sp;
	if (instance_exists(xb)) xb.spin = sp;
	if ((tm - 1800) mod 120 == 60 && instance_exists(battle_soul)) {
		var s = instance_create_depth(battle_soul.x, battle_soul.y, 0, slash_neo);
		s.warn_time = 18;
		s.warn_t = 18;
		s.image_xscale = 2;
		s.image_yscale = 2;
		s.image_angle = choose(0, 90, 45, -45);
		s.damage = 35;
	}
}

if (tm == 2700) {
	with (x_beam_neo) instance_destroy();
	make_x(45, 0, 18, 900, 12, 0);
	make_x(-45, 1, 18, 900, 12, 0);
	make_x(67.5, 1, 18, 900, 12, 0);
	make_x(-22.5, 0, 18, 900, 12, 0);
}

if (tm == 3600) {
	with (x_beam_neo) instance_destroy();
}
if (tm == 3630) {
	make_x(45, 1, 30, 60, 60, 0);
	make_x(-45, 1, 30, 60, 60, 0);
}
if (tm == 3760) {
	make_x(45, 0, 30, 60, 60, 0);
	make_x(-45, 0, 30, 60, 60, 0);
}
if (tm == 3890) {
	make_x(45, 1, 30, 70, 36, 0);
	make_x(-45, 1, 30, 70, 36, 0);
	make_x(0, 0, 30, 70, 36, 0);
	make_x(90, 0, 30, 70, 36, 0);
}
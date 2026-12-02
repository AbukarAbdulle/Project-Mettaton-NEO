if (instance_exists(battle_soul)) {
	var s = instance_create_depth(battle_soul.x, battle_soul.y, 0, slash_neo);
	s.warn_time = warn;
	s.warn_t = warn;
	s.image_xscale = 2.2;
	s.image_yscale = 2.2;
	s.image_angle = choose(0, 90, 45, -45);
	s.damage = 30;
}

slash_count += 1;
if (slash_count < 2) {
	alarm[1] = slash_gap;
} else {
	slash_count = 0;
	side = (side + 1) mod 4;
	alarm[0] = 30;
}
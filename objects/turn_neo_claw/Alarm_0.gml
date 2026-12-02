if (instance_exists(battle_soul)) {
	var ang = choose(0, 90, 45, -45);
	var s = instance_create_depth(battle_soul.x, battle_soul.y, 0, slash_neo);
	s.image_angle = ang;
	s.image_xscale *= choose(1, -1);

	if (irandom(3) == 0) {
		var s2 = instance_create_depth(battle_soul.x, battle_soul.y, 0, slash_neo);
		s2.image_angle = ang + 90;
		s2.image_xscale *= choose(1, -1);
	}
}
alarm[0] = gap;
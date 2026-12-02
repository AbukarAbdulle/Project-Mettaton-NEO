if (instance_exists(battle_soul)) {
	var dir = point_direction(x, y, battle_soul.x, battle_soul.y);
	for (var i = -1; i <= 1; i++) {
		var b = instance_create_depth(x, y, 0, bullet_neo);
		b.sprite_index = spr_neo_bullet_aimed;
		b.direction = dir + i * 25;
		b.speed = 2.5;
		b.damage = 8;
	}
}
instance_destroy();
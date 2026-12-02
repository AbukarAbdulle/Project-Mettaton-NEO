for (var i = 0; i < arms; i++) {
	var b = instance_create_depth(battle_board.x, battle_board.y, 0, bullet_neo);
	b.sprite_index = spr_neo_bullet_stream;
	b.speed = shot_speed;
	b.direction = angle + i * (360 / arms);
	b.damage = 18;
}
angle += turn_step;
alarm[0] = shot_gap;
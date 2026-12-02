if (instance_exists(battle_soul)) {
	var beam = instance_create_depth(0, 0, 0, cannon_beam);
	beam.beam_col = 1;
	beam.horizontal = choose(true, false);
	beam.pos = beam.horizontal ? battle_soul.y : battle_soul.x;
	beam.thick = 40;
}
alarm[0] = gap;
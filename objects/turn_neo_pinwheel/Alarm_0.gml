var cx = battle_board.x;
var cy = battle_board.y;

for (var i = 0; i < 4; i++) {
	var a = angle + i * 90;
	for (var j = 0; j < array_length(radii); j++) {
		var s = instance_create_depth(cx + lengthdir_x(radii[j], a), cy + lengthdir_y(radii[j], a), 0, slash_neo);
		s.image_angle = a;
		s.image_xscale = slash_scale;
		s.image_yscale = slash_scale;
		s.damage = 22;
	}
}

if (wave mod 3 == 2) {
	var c = instance_create_depth(cx, cy, 0, slash_neo);
	c.image_angle = angle + 45;
	c.image_xscale = slash_scale;
	c.image_yscale = slash_scale;
	c.damage = 22;
}

angle += step;
step = min(step_max, step + 2);
gap = max(gap_min, gap - 2);
wave += 1;
alarm[0] = gap;
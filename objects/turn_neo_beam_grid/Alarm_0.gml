var l = battle_board.x - battle_board.left;
var r = battle_board.x + battle_board.right;
var t = battle_board.y - battle_board.up;
var b = battle_board.y + battle_board.down;
var w = r - l;
var h = b - t;

var xs = [l + w / 3 + random_range(-15, 15), l + w * 2 / 3 + random_range(-15, 15)];
for (var i = 0; i < array_length(xs); i++) {
	var g = instance_create_depth(0, 0, 0, cannon_beam);
	g.horizontal = false;
	g.pos = xs[i];
	g.beam_col = 2;
	g.thick = grid_thick;
	g.warn_t = grid_warn;
	g.life = grid_life;
	g.damage = 24;
}

var gy = instance_create_depth(0, 0, 0, cannon_beam);
gy.horizontal = true;
gy.pos = t + h / 2 + random_range(-12, 12);
gy.beam_col = 2;
gy.thick = grid_thick;
gy.warn_t = grid_warn;
gy.life = grid_life;
gy.damage = 24;

var s = instance_create_depth(0, 0, 0, cannon_beam);
s.beam_col = 1;
s.color_warn = true;
s.thick = sweep_thick;
s.damage = 24;
s.warn_t = grid_warn + 25;
s.move_speed = sweep_speed;
if (irandom(1) == 0) {
	s.horizontal = false;
	s.pos = l + 10;
	s.life = ceil((w - 20) / sweep_speed);
} else {
	s.horizontal = true;
	s.pos = t + 10;
	s.life = ceil((h - 20) / sweep_speed);
}

alarm[0] = grid_warn + grid_life + 30;
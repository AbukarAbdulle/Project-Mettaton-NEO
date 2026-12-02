var l = battle_board.x - battle_board.left;
var r = battle_board.x + battle_board.right;
var t = battle_board.y - battle_board.up;
var b = battle_board.y + battle_board.down;

var beam = instance_create_depth(0, 0, 0, cannon_beam);
beam.horizontal = (side == 0 || side == 2);
beam.from_far = (side == 2 || side == 3);
beam.beam_col = irandom(1);
beam.color_warn = true;
beam.warn_t = warn;
beam.life = 24;
beam.thick = beam_thick;
beam.damage = 30;

if (shot == 0 && instance_exists(battle_soul)) {
	beam.pos = beam.horizontal ? battle_soul.y : battle_soul.x;
} else {
	beam.pos = beam.horizontal ? random_range(t + 12, b - 12) : random_range(l + 12, r - 12);
}

shot += 1;
if (shot < shots_per_side) {
	alarm[0] = beam_gap;
} else {
	shot = 0;
	alarm[1] = beam_gap;
}
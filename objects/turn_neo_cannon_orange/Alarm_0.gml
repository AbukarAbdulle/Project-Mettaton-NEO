var l = battle_board.x - battle_board.left;
var r = battle_board.x + battle_board.right;
var t = battle_board.y - battle_board.up;
var b = battle_board.y + battle_board.down;

var beam = instance_create_depth(0, 0, 0, cannon_beam);
beam.beam_col = 0;
beam.horizontal = choose(true, false);
if (instance_exists(battle_soul) && irandom(1) == 0) {
	beam.pos = beam.horizontal ? battle_soul.y : battle_soul.x;
} else {
	beam.pos = beam.horizontal ? random_range(t + 10, b - 10) : random_range(l + 10, r - 10);
}
beam.thick = choose(16, 24, 32);
alarm[0] = gap;
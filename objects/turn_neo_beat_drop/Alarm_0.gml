var t = battle_board.y - battle_board.up;
var b = battle_board.y + battle_board.down;

var beam = instance_create_depth(0, 0, 0, cannon_beam);
beam.horizontal = true;
beam.pos = (t + b) / 2;
beam.thick = b - t;
beam.beam_col = irandom(1);
beam.color_warn = true;
beam.warn_t = warn_time;
beam.life = 20;
beam.damage = 20;

count += 1;
if (count mod 4 == 0) {
	alarm[0] = beat + pause;
	beat = max(beat_min, beat - 4);
} else {
	alarm[0] = beat;
}
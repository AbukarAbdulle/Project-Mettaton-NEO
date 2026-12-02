event_inherited();
if (!running) exit;
if (!instance_exists(wl) || !instance_exists(wr)) exit;

t_count += 1;
var l = battle_board.x - battle_board.left;
var r = battle_board.x + battle_board.right;
var full_w = r - l;

var close = min(1, t_count / close_time);
gap_w = lerp(full_w, gap_min, close);
gap_x = battle_board.x + sin(t_count / sway_speed) * sway * close;

var left_edge = gap_x - gap_w / 2;
var right_edge = gap_x + gap_w / 2;

wl.x = l;
wl.image_xscale = max(0, left_edge - l) / 8;

wr.x = right_edge;
wr.image_xscale = max(0, r - right_edge) / 8;
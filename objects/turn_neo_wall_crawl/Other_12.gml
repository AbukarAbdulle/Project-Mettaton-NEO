var t = battle_board.y - battle_board.up;
var h = battle_board.up + battle_board.down;

wl = instance_create_depth(0, t, 0, side_wall_neo);
wl.side = -1;
wl.image_yscale = h / 8;

wr = instance_create_depth(0, t, 0, side_wall_neo);
wr.side = 1;
wr.image_yscale = h / 8;

running = true;
alarm[0] = 60;
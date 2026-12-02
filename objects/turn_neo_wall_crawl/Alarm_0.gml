var t = battle_board.y - battle_board.up;
var b = instance_create_depth(random_range(gap_x - gap_w / 2 + 6, gap_x + gap_w / 2 - 6), t - 6, 0, bullet_neo);
b.sprite_index = spr_neo_bullet_stream;
b.vspeed = 3;
b.damage = 12;
alarm[0] = drop_gap;
var l = battle_board.x - battle_board.left;
var r = battle_board.x + battle_board.right;
var t = battle_board.y - battle_board.up;
var b = instance_create_depth(random_range(l + 6, r - 6), t - 10, 0, bullet_neo);
b.sprite_index = spr_neo_bullet_rain;
b.vspeed = rain_speed;
b.damage = 25;
alarm[0] = rain_gap;
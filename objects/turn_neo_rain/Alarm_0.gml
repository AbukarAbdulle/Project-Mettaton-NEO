var b = instance_create_depth(random_range(battle_board.x - battle_board.left + 6, battle_board.x + battle_board.right - 6), battle_board.y - battle_board.up - 10, 0, bullet_neo);
b.sprite_index = spr_neo_bullet_rain;
b.vspeed = 3;
b.damage = 6;
alarm[0] = 8;
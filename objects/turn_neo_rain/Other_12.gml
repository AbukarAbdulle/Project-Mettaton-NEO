var w = instance_create_depth(battle_board.x - battle_board.left, battle_board.y + battle_board.down, 0, wall_neo);
w.bottom = battle_board.y + battle_board.down;
w.image_xscale = (battle_board.left + battle_board.right) / sprite_get_width(spr_neo_wall);
w.image_yscale = 0;
alarm[0] = 10;
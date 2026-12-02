var s = instance_create_depth(battle_board.x, battle_board.y, 0, starburst_neo);
s.image_xscale = star_scale;
s.image_yscale = star_scale;
s.spin = star_spin;
s.swap_time = star_swap;
s.swap_t = star_swap;
s.warn = star_warn;
s.start_t = 30;
s.damage = 25;

alarm[0] = 35;
alarm[1] = 45;
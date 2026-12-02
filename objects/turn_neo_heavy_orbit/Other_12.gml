for (var i = 0; i < orb_count; i++) {
	var o = instance_create_depth(battle_board.x - battle_board.left + inset, battle_board.y - battle_board.up + inset, 0, bullet_neo);
	o.sprite_index = spr_neo_bullet_heavy;
	o.image_xscale = orb_scale;
	o.image_yscale = orb_scale;
	o.damage = 20;
	orbs[i] = o;
}
event_user(4);
running = true;
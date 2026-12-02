fuse -= 1;

if (fuse > warn && instance_exists(battle_soul)) {
	var a = point_direction(x, y, battle_soul.x, battle_soul.y);
	x += lengthdir_x(spd, a);
	y += lengthdir_y(spd, a);
}

var speed_blink = (fuse > warn) ? 8 : 3;
image_blend = ((fuse div speed_blink) mod 2 == 0) ? c_white : c_red;

if (fuse <= 0) {
	var l = battle_board.x - battle_board.left;
	var t = battle_board.y - battle_board.up;
	var w = battle_board.left + battle_board.right;
	var h = battle_board.up + battle_board.down;

	var bh = instance_create_depth(l, y - thick / 2, 0, beam_neo);
	bh.sprite_index = spr_neo_beam_v;
	bh.image_xscale = w / sprite_get_width(spr_neo_beam_v);
	bh.image_yscale = thick / sprite_get_height(spr_neo_beam_v);
	bh.image_blend = c_red;
	bh.damage = beam_dmg;

	var bv = instance_create_depth(x - thick / 2, t, 0, beam_neo);
	bv.sprite_index = spr_neo_beam_h;
	bv.image_xscale = thick / sprite_get_width(spr_neo_beam_h);
	bv.image_yscale = h / sprite_get_height(spr_neo_beam_h);
	bv.image_blend = c_red;
	bv.damage = beam_dmg;

	instance_create_depth(x, y, 0, explosion_neo);
	audio_play_sound(mus_explosion, 0, false);
	instance_destroy();
}
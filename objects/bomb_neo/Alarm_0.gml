var l = battle_board.x - battle_board.left;
var t = battle_board.y - battle_board.up;
var w = battle_board.left + battle_board.right;
var h = battle_board.up + battle_board.down;
var thick = 12;

if (cross) {
	var bh = instance_create_depth(l, y - thick / 2, 0, beam_neo);
	bh.sprite_index = spr_neo_beam_v;
	bh.image_xscale = w / sprite_get_width(spr_neo_beam_v);
	bh.image_yscale = thick / sprite_get_height(spr_neo_beam_v);
	bh.damage = beam_dmg;

	var bv = instance_create_depth(x - thick / 2, t, 0, beam_neo);
	bv.sprite_index = spr_neo_beam_h;
	bv.image_xscale = thick / sprite_get_width(spr_neo_beam_h);
	bv.image_yscale = h / sprite_get_height(spr_neo_beam_h);
	bv.damage = beam_dmg;
} else {
	var bl = instance_create_depth(x, y, 0, beam_neo);
	bl.sprite_index = spr_neo_explosion;
	bl.image_xscale = 3;
	bl.image_yscale = 3;
	bl.damage = beam_dmg;
}

for (var i = 0; i < shrapnel; i++) {
	var p = instance_create_depth(x, y, 0, bullet_neo);
	p.sprite_index = spr_neo_explosion;
	p.image_index = 1 + irandom(1);
	p.image_speed = 0;
	p.direction = random(360);
	p.speed = 2.5;
	p.damage = 10;
}

instance_create_depth(x, y, 0, explosion_neo);
audio_play_sound(mus_explosion, 0, false);
instance_destroy();
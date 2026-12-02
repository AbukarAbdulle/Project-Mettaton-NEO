var l = battle_board.x - battle_board.left;
var t = battle_board.y - battle_board.up;
var w = battle_board.left + battle_board.right;
var h = battle_board.up + battle_board.down;

if (!active) {
	warn_t -= 1;
	image_alpha = ((warn_t div 3) mod 2 == 0) ? 1 : 0.4;
	image_blend = color_warn ? ((beam_col == 0) ? c_orange : c_aqua) : c_white;
	image_angle = 0;
	if (horizontal) {
		sprite_index = spr_neo_beam_v;
		x = l;
		y = pos - 1;
		image_xscale = w / 12;
		image_yscale = 2 / 4;
	} else {
		sprite_index = spr_neo_beam_h;
		x = pos - 1;
		y = t;
		image_xscale = 2 / 4;
		image_yscale = h / 12;
	}
	if (warn_t <= 0) {
		active = true;
		image_alpha = 1;
		audio_play_sound(mus_sfx_gunshot, 0, false);
	}
} else {
	life -= 1;
	if (life <= 0) {
		instance_destroy();
		exit;
	}
	pos += move_speed;
	image_blend = c_white;
	if (beam_col == 2) {
		image_angle = 0;
		if (horizontal) {
			sprite_index = spr_neo_beam_v;
			x = l;
			y = pos - thick / 2;
			image_xscale = w / 12;
			image_yscale = thick / 4;
		} else {
			sprite_index = spr_neo_beam_h;
			x = pos - thick / 2;
			y = t;
			image_xscale = thick / 4;
			image_yscale = h / 12;
		}
	} else {
		sprite_index = (beam_col == 0) ? spr_neo_beam_orange : spr_neo_beam_blue;
		if (horizontal) {
			image_angle = 0;
			x = l;
			y = pos - thick / 2;
			image_xscale = w / 306;
			image_yscale = thick / 46;
		} else {
			image_angle = -90;
			x = pos + thick / 2;
			y = t;
			image_xscale = h / 306;
			image_yscale = thick / 46;
		}
	}
}

event_inherited();
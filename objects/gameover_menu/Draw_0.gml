var tw = sprite_get_width(spr_gameover_title);
draw_sprite_ext(spr_gameover_title, 0, 320 - tw / 2, 40, 1, 1, 0, c_white, alpha);

var c0 = (choice == 0) ? c_yellow : c_white;
var c1 = (choice == 1) ? c_yellow : c_white;
var w0 = sprite_get_width(spr_go_retry);
var w1 = sprite_get_width(spr_go_giveup);

draw_sprite_ext(spr_go_retry, 0, 320 - w0 / 2, 290, 1, 1, 0, c0, alpha);
draw_sprite_ext(spr_go_giveup, 0, 320 - w1 / 2, 335, 1, 1, 0, c1, alpha);

if (ready) {
	var hx = (choice == 0) ? 320 - w0 / 2 - 22 : 320 - w1 / 2 - 22;
	var hy = (choice == 0) ? 306 : 351;
	draw_sprite(spr_battle_soul_red, 0, hx, hy);
}
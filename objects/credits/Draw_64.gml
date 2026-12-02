draw_set_font(font_crypt_of_tomorrow);
draw_set_halign(fa_center);

var yy = scroll;
draw_sprite(spr_logo, 0, 320, yy + 60);
yy += 160;

for (var i = 0; i < array_length(lines); i++) {
	var k = lines[i][0];
	if (k == 0) {
		yy += 30;
		continue;
	}
	var col = (k == 1) ? c_yellow : ((k == 3) ? c_gray : c_white);
	draw_set_color(col);
	draw_text_transformed(320, yy, lines[i][1], 2, 2, 0);
	yy += (k == 1) ? 26 : 34;
}
total_h = yy - scroll;

if (finished) {
	draw_set_alpha(end_alpha);
	draw_set_color(c_white);
	draw_text_transformed(320, 210, "THANK YOU FOR PLAYING", 3, 3, 0);
	draw_set_color(c_gray);
	draw_text_transformed(320, 300, "[PRESS Z]", 2, 2, 0);
	draw_set_alpha(1);
}

draw_set_halign(fa_left);
draw_set_color(c_white);
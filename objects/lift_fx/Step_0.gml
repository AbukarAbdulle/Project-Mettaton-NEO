if (active) {
	camera.y = lerp(camera.y, 40, 0.02);

	repeat (2) {
		array_push(streaks, {
			sx: choose(random_range(8, 50), random_range(270, 312)),
			sy: camera.y - 60,
			len: random_range(20, 60),
			spd: random_range(8, 14),
			col: choose(make_color_rgb(110, 210, 255), make_color_rgb(60, 120, 255), c_white)
		});
	}
}

for (var i = array_length(streaks) - 1; i >= 0; i--) {
	var s = streaks[i];
	s.sy += s.spd;
	if (s.sy > camera.y + 260) {
		array_delete(streaks, i, 1);
	}
}
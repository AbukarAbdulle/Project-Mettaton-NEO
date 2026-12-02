if (!active) {
	warn_t -= 1;
	image_index = 3;
	image_alpha = ((warn_t div 4) mod 2 == 0) ? 0.8 : 0.35;
	if (warn_t <= 0) {
		active = true;
		image_index = 2;
		image_alpha = 1;
		frame_t = 0;
	}
} else {
	frame_t += 1;
	if (frame_t >= frame_speed) {
		frame_t = 0;
		image_index -= 1;
		if (image_index < 0) {
			instance_destroy();
			exit;
		}
	}
}

event_inherited();
if (!arrived) {
	travel += 1;
	var d = point_distance(x, y, target_x, target_y);
	if (d <= spd || travel > 90) {
		x = target_x;
		y = target_y;
		arrived = true;
		alarm[0] = fuse;
	} else {
		var a = point_direction(x, y, target_x, target_y);
		x += lengthdir_x(spd, a);
		y += lengthdir_y(spd, a);
	}
}
if (alarm[0] > 0) {
	image_blend = ((alarm[0] div 5) mod 2 == 0) ? c_white : c_red;
}
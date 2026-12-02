life -= 1;
image_alpha = life / 20;
if (life <= 0) {
	instance_destroy();
	exit;
}
event_inherited();
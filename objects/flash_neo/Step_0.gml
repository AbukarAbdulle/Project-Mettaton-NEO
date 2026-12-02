if (hold > 0) {
	hold -= 1;
} else {
	alpha -= 0.011;
}
if (alpha <= 0) {
	instance_destroy();
}
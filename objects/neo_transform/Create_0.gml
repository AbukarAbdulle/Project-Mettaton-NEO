depth = -650;
t = 0;
lamp_y = -130;
cone_alpha = 0;
sil_alpha = 0;
ex_alpha = 0;
reveal_t = 0;
line_i = 0;
bubble = noone;
done = false;
puffs = [];
puff_timer = 0;
lines = [
	"Ohhh my.",
	"Hitting a robot&on live TV?{pause}{clear}How rude...",
	"Lucky for you,&I've been aching to&show this off.",
	"So... as thanks,&I'll make your last&living moments...",
	"...absolutely&BEAUTIFUL."
];

spawn_puff = function() {
	array_push(puffs, {
		px: 320 + random_range(-100, 100),
		py: 150 + random_range(-35, 25),
		vx: random_range(-0.6, 0.6),
		vy: random_range(-0.35, 0.1),
		s: random_range(1.1, 1.6),
		a: 0,
		life: 0,
		max_life: irandom_range(100, 160),
		frame: irandom(2),
		shade: choose(255, 255, 235, 210)
	});
};

with (battle_enemy_mettaton_box) {
	visible = false;
}
instance_create_depth(0, 0, 0, flash_neo);
audio_play_sound(snd_hero, 0, false);
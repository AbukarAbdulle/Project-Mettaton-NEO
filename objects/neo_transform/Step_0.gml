t += 1;

if (t >= 60 && t < 120) {
	lamp_y = lerp(-130, 0, (t - 60) / 60);
}
if (t == 130) {
	audio_play_sound(snd_b, 0, false);
}
if (t >= 130 && t < 150) {
	cone_alpha = ((t div 3) mod 2 == 0) ? 1 : 0.2;
}
if (t >= 150) {
	cone_alpha = 1;
}

if (t == 160) {
	repeat (6) {
		spawn_puff();
	}
}
if (t > 160 && !done) {
	puff_timer -= 1;
	if (puff_timer <= 0) {
		spawn_puff();
		puff_timer = 14;
	}
}

for (var i = array_length(puffs) - 1; i >= 0; i--) {
	var p = puffs[i];
	p.life += 1;
	p.px += p.vx;
	p.py += p.vy;
	p.s += 0.003;
	p.frame += 0.05;
	var k = p.life / p.max_life;
	p.a = (k < 0.25) ? k / 0.25 : (1 - k) / 0.75;
	if (p.life >= p.max_life) {
		array_delete(puffs, i, 1);
	}
}

if (t >= 230) {
	sil_alpha = min(1, sil_alpha + 0.02);
}

if (t >= 300 && !done && !instance_exists(bubble)) {
	if (line_i < array_length(lines)) {
		bubble = instance_create_depth(320, 300, 0, battle_dialog_enemy);
		bubble.text = "{voice 2}" + lines[line_i];
		bubble.template = 99;
		bubble.dir = DIR.UP;
		bubble.show_spike = true;
		bubble.wide_spike = false;
		bubble.up = 10;
		bubble.down = 45;
		bubble.left = 95;
		bubble.right = 95;
		line_i += 1;
	} else {
		done = true;
		for (var i = 0; i < array_length(puffs); i++) {
			puffs[i].max_life = min(puffs[i].max_life, puffs[i].life + 90);
		}
	}
}

if (done) {
	ex_alpha = min(1, ex_alpha + 0.012);
	if (array_length(puffs) == 0 && ex_alpha >= 1) {
		reveal_t += 1;
		if (reveal_t == 50) {
			instance_create_depth(0, 0, 0, flash_neo);
			audio_play_sound(snd_hero, 0, false);
			with (battle_enemy_mettaton_box) {
				var s = _enemy_slot;
				Battle_SetEnemy(battle_enemy_mettaton, s);
				instance_destroy();
			}
			Battle_SetDialogAutoEnd(true);
			instance_destroy();
		}
	}
}
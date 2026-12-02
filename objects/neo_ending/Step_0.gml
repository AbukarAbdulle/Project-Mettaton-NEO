if (!instance_exists(enemy)) exit;
t += 1;

if (stage == 0) {
	if (t > 40 && !instance_exists(bubble)) {
		if (line_i < array_length(lines)) {
			bubble = instance_create_depth(enemy.x + 120, enemy.y - enemy.sprite_height + 30, 0, battle_dialog_enemy);
			bubble.text = "{voice 2}" + lines[line_i];
			bubble.template = 0;
			line_i += 1;
		} else {
			stage = 1;
			t = 0;
			enemy.tired = false;
		}
	}
} else if (stage == 1) {
	if (t mod 3 == 0) {
		enemy.x = 320 + irandom_range(-3, 3);
		enemy.image_blend = choose(c_white, c_red, c_gray);
	}
	if (t mod 8 == 0) {
		audio_play_sound(choose(snd_mtt1, snd_mtt3, snd_mtt5, snd_mtt7), 0, false);
	}
	if (t >= 100) {
		enemy.x = 320;
		instance_create_depth(0, 0, 0, flash_neo);
		var p = instance_create_depth(enemy.x, enemy.y, 0, battle_death_particle);
		p.sprite = spr_neo_battle_body;
		p.scale_x = enemy.image_xscale;
		p.scale_y = enemy.image_yscale;
		audio_play_sound(snd_vaporize, 0, false);
		enemy.visible = false;
		stage = 2;
		t = 0;
	}
} else if (stage == 2) {
	if (t == 200) {
		fader.color = c_black;
		Fader_Fade(-1, 1, 60);
	}
	if (t == 270) {
		room_goto(room_credits);
	}
}
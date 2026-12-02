if (transforming) {
	seq_timer -= 1;
	var f = seq[seq_i][0];

	if (f >= 5 && f <= 11) {
		x = 320 + irandom_range(-3, 3);
	} else {
		x = 320;
	}

	if (seq_timer <= 0) {
		seq_i += 1;
		if (seq_i < array_length(seq)) {
			image_index = seq[seq_i][0];
			seq_timer = seq[seq_i][1];
			var nf = seq[seq_i][0];
			if (nf == 2) audio_play_sound(snd_mtt2, 0, false);
			if (nf == 5) Camera_Shake(4, 4, 2, 2);
			if (nf == 9) audio_play_sound(mus_sfx_gunshot, 0, false);
			if (nf == 12) audio_play_sound(snd_b, 0, false);
			if (nf == 23) {
				instance_create_depth(0, 0, 0, flash_neo);
				audio_play_sound(snd_hero, 0, false);
				BGM_Play(1, mus_power_of_neo);
				music_started = true;
			}
		} else {
			transforming = false;
			form = 1;
			x = 320;
			sprite_index = spr_neo_battle_body;
			image_index = 0;
			Battle_SetEnemyName(_enemy_slot, "* Mettaton NEO");
			Battle_SetMenuDialog("* Mettaton NEO blocks&  the way.");

			var b = instance_create_depth(x + 120, y - sprite_height + 30, 0, battle_dialog_enemy);
			b.text = "{voice 2}Now...{pause}{clear}Let's begin&the REAL show.";
			b.template = 0;
			
			Battle_SetTurnTime(0);
			Battle_SetTurnPreparationAutoEnd(true);
		
		}
	}
}

light_timer -= 1;
if (light_timer <= 0) {
	light_value = (light_value > 170) ? irandom_range(100, 140) : irandom_range(200, 235);
	light_timer = irandom_range(6, 10);
}

if (tired) {
	tired_t += 1;
	image_blend = make_color_rgb(160, 160, 160);
	light_value = (irandom(25) == 0) ? 150 : 45;
}
anim_t += tired ? 0.4 : 1;
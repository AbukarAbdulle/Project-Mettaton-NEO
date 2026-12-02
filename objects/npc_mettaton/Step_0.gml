event_inherited();

if (red_t > 0) {
	red_t -= 1;
	var lay = layer_get_id("Background");
	var bg = layer_background_get_id(lay);
	var on = (red_t > 20) ? ((red_t div 5) mod 2 == 0) : true;
	layer_background_sprite(bg, on ? spr_bg_mettaton_room_red : spr_bg_mettaton_room);
}

if (phase == 0 && cut == 0 && instance_exists(char_player)) {
	var k = clamp((420 - char_player.y) / (420 - 180), 0, 1);
	var target = lerp(0.2, 0.04, k);
	music_vol = lerp(music_vol, target, 0.05);
	BGM_SetVolume(0, music_vol);
	BGM_SetPitch(0, lerp(1, 0.85, k));

	var moving = (char_player.x != last_px || char_player.y != last_py);
	if (moving) {
		step_timer -= 1;
		if (step_timer <= 0) {
			var snd = audio_play_sound(choose(snd_step_1, snd_step_2), 0, false);
			audio_sound_gain(snd, 0.5, 0);
			step_timer = 16;
		}
	} else {
		step_timer = 0;
	}
	last_px = char_player.x;
	last_py = char_player.y;
}

if (flicker > 0) {
	flicker -= 1;
	image_alpha = (flicker mod 4 < 2) ? 0.3 : 1;
	x = base_x + irandom_range(-1, 1);
	if (flicker == 0) {
		image_alpha = 1;
		x = base_x;
	}
}

if (phase == 0 && cut == 0 && instance_exists(char_player) && char_player.y < 180) {
	cut = 1;
	char_player.moveable = false;
	char_player.dir = DIR.UP;
	camera.target = noone;
}
if (cut == 1) {
	camera.y = max(0, camera.y - 0.6);
	if (camera.y <= 0) {
		cut = 2;
		alarm[1] = 40;
	}
}

if (talked && !instance_exists(ui_dialog)) {
	talked = false;
	if (phase == 0) {
		Player_SetLv(15);
		Player_SetHpMax(76);
		Player_SetHp(76);
		Player_SetAtk(28);
		Player_SetAtkItem(17);
		Player_SetDef(3);
		Player_SetDefItem(12);

		Item_SetWeapon(item_empty_gun);
		Item_SetArmor(item_cowboy_hat);
		Flag_Set(FLAG_TYPE.STATIC, FLAG_STATIC.BATTLE_MENU_FIGHT_OBJ, battle_menu_fight_gun);

		Item_Set(0, item_butterscotch_pie);
		Item_Set(1, item_face_steak);
		Item_Set(2, item_face_steak);
		Item_Set(3, item_face_steak);
		Item_Set(4, item_instant_noodles);
		Item_Set(5, item_instant_noodles);
		Item_Set(6, item_legendary_hero);
		Item_Set(7, item_legendary_hero);

		char_player.moveable = true;
		phase = 1;
		Encounter_Start(1);
	}
}
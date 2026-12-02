event_inherited();

if (start_transform) {
	start_transform = false;
	BGM_Stop(1);
	sprite_index = spr_ex_transform;
	image_speed = 0;
	seq_i = 0;
	image_index = seq[0][0];
	seq_timer = seq[0][1];
	transforming = true;
	Battle_SetTurnPreparationAutoEnd(false);
	exit;
}

if (form == 0 && !music_started) {
	music_started = true;
	BGM_Play(1, mus_power_of_neo_short);
}

var new_phase = 1;
if (form == 1) new_phase = 2;
if (hp < phase3_hp) new_phase = 3;
if (hp < phase4_hp) new_phase = 4;
if (hp < finale_hp) new_phase = 5;

var line = "";
if (new_phase != phase) {
	phase = new_phase;
	attack_index = 0;
	line = phase_lines[phase];
}

var list = phase_attacks[phase];
var atk;
if (attack_index < array_length(list)) {
	atk = list[attack_index];
	attack_index += 1;
} else {
	atk = list[irandom(array_length(list) - 1)];
}

if (tired) {
	atk = turn_neo_weak;
}

if (TEST_ATTACK != noone) {
	atk = TEST_ATTACK;
}

var t = instance_create_depth(0, 0, 0, atk);
if (line == "") {
	line = t.opener;
}

var b = instance_create_depth(x + 120, y - sprite_height + 30, 0, battle_dialog_enemy);
b.text = "{voice 2}" + line;
b.template = 0;
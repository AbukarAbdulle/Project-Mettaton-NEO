event_inherited();
hp_max = 20000;
hp = hp_max;
transform_hp = 16000;
phase3_hp = 11000;
phase4_hp = 5500;
finale_hp = 1500;
music_started = false;
light_value = 220;
light_timer = 0;
image_xscale = 2;
image_yscale = 2;

form = (TEST_ATTACK == noone) ? 0 : 1;
sprite_index = (form == 0) ? spr_mettaton_ex : spr_neo_battle_body;
transforming = false;
start_transform = false;
seq = [
	[0, 20], [1, 50], [2, 10], [3, 10], [4, 16],
	[5, 6], [6, 6], [7, 6], [8, 14],
	[9, 12], [10, 10], [11, 16],
	[12, 8], [13, 8], [14, 8], [15, 8], [16, 8], [17, 12],
	[18, 8], [19, 8], [20, 10], [21, 10], [22, 16], [23, 40]
];
seq_i = 0;
seq_timer = 0;

phase = 1;
attack_index = 0;
phase_attacks[1] = [turn_neo_stream, turn_neo_rain, turn_neo_aimed, turn_neo_heavy, turn_neo_fuse];
phase_attacks[2] = [turn_neo_claw, turn_neo_cannon_orange, turn_neo_cannon_blue, turn_neo_starburst, turn_neo_wall_crawl, turn_neo_red_fuse];
phase_attacks[3] = [turn_neo_beat_drop, turn_neo_bomb_carpet, turn_neo_spiral, turn_neo_pinwheel, turn_neo_heavy_orbit, turn_neo_beam_grid];
phase_attacks[4] = [turn_neo_rush, turn_neo_gauntlet];
phase_attacks[5] = [turn_neo_finale];
phase_lines[2] = "Warm-up's over,&kid. Lights up!{pause}{clear}Do you like&getting slashed?";
phase_lines[3] = "Still standing?&How inconvenient.";
phase_lines[4] = "That's the whole&audience holding&its breath.";
phase_lines[5] = "No more rounds.&This is the finale.";
tired = false;
tired_t = 0;
weak_lines = ["Not... yet...", "The show...{pause}{clear}must... go on...", "I can still...&perform...", "Don't... look away...&darling..."];
anim_t = 0;
with (x_beam_neo) instance_destroy();
with (bomb_neo) instance_destroy();
with (bomb_red_neo) instance_destroy();
with (explosion_neo) instance_destroy();
with (battle_enemy_mettaton) {
	hp = min(hp, 1);
	tired = true;
	Battle_SetMenuDialog("* Mettaton NEO can barely&  stand.");
}
BGM_SetPitch(1, 0.8);
BGM_SetVolume(1, 0.5, 120);
event_inherited();
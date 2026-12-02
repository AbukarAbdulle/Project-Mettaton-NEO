event_inherited();
if (Battle_GetMenu() == BATTLE_MENU.FIGHT_DAMAGE) {
	var dmg = Battle_GetMenuFightDamage();
	if (dmg > 0) {
		var inst = instance_create_depth(x, y - sprite_height, 0, battle_damage);
		inst.damage = dmg;
		inst.bar_hp_max = hp_max;
		inst.bar_hp_original = hp;
		hp = max(hp - dmg, 0);
		inst.bar_hp_target = hp;
		audio_play_sound(snd_damage, 0, false);
	}
}
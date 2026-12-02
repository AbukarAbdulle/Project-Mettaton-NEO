function Encounter_Custom() {
	Encounter_Set(0,-1,battle_enemy,-1,"* You encountered nothing!",-1);
	Encounter_Set(1,battle_enemy_mettaton_box,-1,-1,"* Mettaton blocks the way!",mus_box_fight,false);
	Encounter_Set(2,battle_enemy_mettaton,-1,-1,"* Mettaton EX makes his premiere!",-1,false);
}
event_inherited();

if (hp <= 0) {
	if (!instance_exists(neo_ending)) {
		Battle_SetDialogAutoEnd(false);
		BGM_Stop(1);
		var e = instance_create_depth(0, 0, 0, neo_ending);
		e.enemy = id;
	}
	exit;
}

if (form == 0 && hp < transform_hp && !start_transform && !transforming) {
	Dialog_Add("{voice 2}* ...");
	Dialog_Add("{voice 2}* This body wasn't ideal,&  I know.");
	Dialog_Add("{voice 2}* Time to show you what&  I'm REALLY made of.");
	Dialog_Add("{voice 2}* THIS body will be&  better.");
	start_transform = true;
	exit;
}

if (Battle_GetMenuChoiceButton() == BATTLE_MENU_CHOICE_BUTTON.ACT) {
	var act = Battle_GetMenuChoiceAction();
	if (act == 0) {
		if (tired) {
			Dialog_Add("* METTATON NEO - ATK 10 DEF 0&* He's running on fumes.&* One more hit.");
		} else {
			Dialog_Add("* METTATON - ATK 10 DEF 10&* His metal body renders him&  invulnerable to attack.");
		}
	}
	if (act == 1) {
		Dialog_Add("* You struck a pose.&* The audience loves it!");
	}
}
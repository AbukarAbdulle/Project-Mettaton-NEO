blink += 1;
if (done) exit;

for (var i = 0; i < bar_count; i++) {
	if (bar_hit[i] == -1) {
		bar_x[i] -= bar_speed;
	}
}

if (bar_x[current] < x - half - aim_w) {
	bar_hit[current] = 0;
	current += 1;
}

if (current < bar_count && Input_IsPressed(INPUT.CONFIRM)) {
	var dist = abs(bar_x[current] - x);
	if (dist <= half) {
		if (dist <= 8) {
			bar_hit[current] = 1;
			bar_perfect[current] = true;
		} else {
			bar_hit[current] = max(0.1, 1 - dist / half) * 0.8;
		}
		audio_play_sound(mus_sfx_gunshot, 0, false);
		current += 1;
	}
}

if (current >= bar_count) {
	done = true;

	var sum = 0;
	var all_perfect = true;
	for (var i = 0; i < bar_count; i++) {
		sum += bar_hit[i];
		if (!bar_perfect[i]) all_perfect = false;
	}

	var ATK = Player_GetAtkTotal();
	var DEF = Battle_GetEnemyDEF(Battle_ConvertMenuChoiceEnemyToEnemySlot(Battle_GetMenuChoiceEnemy()));
	var base = ATK - DEF + random(2);

	if (sum <= 0) {
		Battle_SetMenuFightDamage(-1);
	} else {
		var damage;
		if (all_perfect) {
			damage = base * 2;
		} else {
			damage = base * (sum / bar_count) * 1.4;
		}
		damage = max(1, round(damage));
		Battle_SetMenuFightDamage(damage);
		Battle_SetMenuFightAnimTime(50);
		Battle_SetMenuFightDamageTime(45);
	}
	Battle_EndMenuFightAim();
}
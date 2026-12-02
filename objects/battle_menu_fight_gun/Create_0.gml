event_inherited();

bar_count = 4;
bar_speed = 5;
half = sprite_get_width(spr_battle_menu_fight_bg) / 2;
aim_w = sprite_get_width(spr_battle_menu_fight_aim);

bar_x = array_create(bar_count, 0);
bar_hit = array_create(bar_count, -1);
bar_perfect = array_create(bar_count, false);

var start = x + half + aim_w;
for (var i = 0; i < bar_count; i++) {
	bar_x[i] = start;
	start += irandom_range(50, 110);
}

current = 0;
done = false;
blink = 0;
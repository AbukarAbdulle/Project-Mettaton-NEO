///@desc Use
Player_Heal(Player_GetHpMax());
Dialog_Add("* You ate the Butterscotch Pie." + Item_GetTextHeal(Player_GetHpMax()));
Dialog_Start();
Item_Remove(_item_slot);
audio_play_sound(snd_item_heal, 0, false);
event_inherited();
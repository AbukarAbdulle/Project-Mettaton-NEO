///@desc Use
Player_Heal(40);
Dialog_Add("* You ate the Legendary Hero." + Item_GetTextHeal(40));
Dialog_Start();
Item_Remove(_item_slot);
audio_play_sound(snd_item_heal, 0, false);
event_inherited();
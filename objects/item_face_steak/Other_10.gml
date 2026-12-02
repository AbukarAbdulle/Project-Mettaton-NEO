///@desc Use
Player_Heal(60);
Dialog_Add("* You ate the Face Steak." + Item_GetTextHeal(60));
Dialog_Start();
Item_Remove(_item_slot);
audio_play_sound(snd_item_heal, 0, false);
event_inherited();
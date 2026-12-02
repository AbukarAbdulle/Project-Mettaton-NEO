///@desc Use
Player_Heal(90);
Dialog_Add("* You ate the Instant Noodles.&* They're better dry." + Item_GetTextHeal(90));
Dialog_Start();
Item_Remove(_item_slot);
audio_play_sound(snd_item_heal, 0, false);
event_inherited();
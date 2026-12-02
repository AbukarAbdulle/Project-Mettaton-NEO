audio_stop_all();
BGM_Play(0, mus_core_genocide);
fader.color = c_black;
Fader_Fade(-1, 0, 40);

scroll = 500;
spd = 0.6;
total_h = 9999;
finished = false;
end_alpha = 0;

lines = [
	[2, "A FANGAME BY NEOREBORN"],
	[0, ""],
	[1, "PROGRAMMING"],
	[2, "ABUKAR"],
	[0, ""],
	[1, "SPRITES AND SOUND"],
	[2, "SIMON"],
	[0, ""],
	[1, "FIGHT DESIGN"],
	[2, "SIMON"],
	[0, ""],
	[1, "ASSIST AND SUPPORT"],
	[2, "GJERGJ"],
	[0, ""],
	[0, ""],
	[1, "ORIGINAL GAME"],
	[2, "UNDERTALE BY TOBY FOX"],
	[0, ""],
	[1, "MUSIC"],
	[2, "TOBY FOX"],
	[3, "CORE - POWER OF NEO - METAL CRUSHER"],
	[0, ""],
	[1, "ENGINE"],
	[2, "UNDERTALE ENGINE BY TML"],
	[0, ""],
	[1, "ADDITIONAL SPRITES"],
	[2, "THE SPRITERS RESOURCE"],
	[0, ""],
	[0, ""],
	[3, "THIS IS A FREE FAN PROJECT."],
	[3, "NOT AFFILIATED WITH TOBY FOX."]
];
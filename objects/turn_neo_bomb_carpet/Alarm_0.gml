var l = battle_board.x - battle_board.left;
var r = battle_board.x + battle_board.right;
var t = battle_board.y - battle_board.up;
var b = battle_board.y + battle_board.down;
var w = r - l;
var h = b - t;
var spr = (wave mod 2 == 0) ? spr_neo_bomb : spr_neo_bomb_red;

// Reihe: kommt von oben, Bomben nebeneinander
var row_y = random_range(t + 25, b - 25);
for (var i = 0; i < n; i++) {
	var tx = l + w * (i + 0.5) / n;
	var bomb = instance_create_depth(tx, t + 8, 0, bomb_neo);
	bomb.target_x = tx;
	bomb.target_y = row_y;
	bomb.fuse = 40 + i * chain;
	bomb.beam_dmg = 22;
	bomb.sprite_index = spr;
}

// Spalte: kommt von links, Bomben untereinander
var col_x = random_range(l + 30, r - 30);
for (var i = 0; i < n; i++) {
	var ty = t + h * (i + 0.5) / n;
	var bomb = instance_create_depth(l + 8, ty, 0, bomb_neo);
	bomb.target_x = col_x;
	bomb.target_y = ty;
	bomb.fuse = 40 + n * chain + 15 + i * chain;
	bomb.beam_dmg = 22;
	bomb.sprite_index = spr;
}

wave += 1;
alarm[0] = wave_gap;
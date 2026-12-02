var l = battle_board.x - battle_board.left;
var r = battle_board.x + battle_board.right;
var t = battle_board.y - battle_board.up;
var b = battle_board.y + battle_board.down;
var rad = sprite_width / 2;
var bounced = false;

if (x - rad < l) { x = l + rad; hspeed = abs(hspeed); bounced = true; }
if (x + rad > r) { x = r - rad; hspeed = -abs(hspeed); bounced = true; }
if (y - rad < t) { y = t + rad; vspeed = abs(vspeed); bounced = true; }
if (y + rad > b) { y = b - rad; vspeed = -abs(vspeed); bounced = true; }

if (bounced) {
		speed = min(speed * 1.08, max_speed);
}
event_inherited();
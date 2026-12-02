var bands = [
	[0, 68, 148],
	[68, 83, 134],
	[83, 93, 120],
	[93, 108, 108],
	[108, 146, 94],
	[146, 159, 108],
	[159, 171, 120],
	[171, 186, 134],
	[186, 440, 148]
];
var bw = sprite_get_width(spr_block);
var bh = sprite_get_height(spr_block);

for (var i = 0; i < array_length(bands); i++) {
	var y0 = bands[i][0];
	var y1 = bands[i][1];
	var l = bands[i][2];

	var b1 = instance_create_layer(0, y0, layer, block);
	b1.image_xscale = l / bw;
	b1.image_yscale = (y1 - y0) / bh;

	var b2 = instance_create_layer(room_width - l, y0, layer, block);
	b2.image_xscale = l / bw;
	b2.image_yscale = (y1 - y0) / bh;
}

var bt = instance_create_layer(148, -20, layer, block);
bt.image_xscale = 24 / bw;
var bb = instance_create_layer(148, 440, layer, block);
bb.image_xscale = 24 / bw;
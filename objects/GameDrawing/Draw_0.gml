/// @description Insert description here
// You can write your code in this editor

var _skySprite = spr_sky;

draw_sprite_stretched(spr_sky,0,0,0,room_width,horizonHeight);

for (var _i = 0; _i < 2; _i++) {
	var _pos1 = translate_point(_i*room_width,0);
	var _pos2 = translate_point(_i*room_width,room_height);
	draw_line(_pos1[0],_pos1[1],_pos2[0],_pos2[1])
}

var _translate_point = translate_point;

var _instances = [];

for (var _i = 0; _i < array_length(gameInstances); _i++) {
	with gameInstances[_i] {
		array_push(_instances,id);
	}
}

array_sort(_instances, function(a,b) {return a.depth < b.depth});

for (var _i = 0; _i < array_length(_instances); _i++) {
	with _instances[_i] {
		var _newpos = _translate_point(x,y);
		draw_sprite_ext(sprite_index,image_index,_newpos[0],_newpos[1] - (z * _newpos[2]),_newpos[2],_newpos[2],0,c_white,1)
	}
}
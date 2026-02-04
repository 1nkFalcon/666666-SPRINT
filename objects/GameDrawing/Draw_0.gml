/// @description Insert description here
// You can write your code in this editor

var _skySprite = spr_sky;

draw_sprite_stretched(spr_sky,0,0,0,room_width,horizonHeight);

shader_set(shd_warped);

shader_set_uniform_f(u_base,room_width,room_height);
shader_set_uniform_f(u_horizon,horizonWidth,horizonHeight);
shader_set_uniform_f(u_refx,x);
shader_set_uniform_f(u_close,closeWidth);
shader_set_uniform_f(u_yoffset,0);

for (var _i = MiscellaneousScriptz.playerDistance % 64; _i < room_height + 64; _i += 64) {
	draw_sprite_stretched(spr_road,0,0,_i,room_width,64);
	for (var _j = 1; _j < room_width / horizonWidth; _j++) {
		draw_sprite_stretched(spr_ground,0,room_width*_j,_i,room_width,64);
		draw_sprite_stretched(spr_ground,0,-room_width*_j,_i,room_width,64);
	}
}

var _u_yoffset = u_yoffset;
with obj_windeffect {
	shader_set_uniform_f(_u_yoffset,-z);
	draw_sprite(spr_wind,0,x,y+32);
}

shader_reset();

for (var _i = 0; _i < 2; _i++) {
	var _pos1 = translate_point(_i*room_width,0);
	var _pos2 = translate_point(_i*room_width,room_height);
	draw_line(_pos1[0],_pos1[1],_pos2[0],_pos2[1])
}

var _translate_point = translate_point;

var _instances = [];

with obj_gameobject {
	if sprite_index != -1 && y > 0 {
		array_push(_instances,id);
	}
}

array_sort(_instances, function(a,b) {return a.depth < b.depth});

for (var _i = 0; _i < array_length(_instances); _i++) {
	with _instances[_i] {
		var _newpos = _translate_point(x,y);
		draw_sprite_ext(sprite_index,image_index,_newpos[0],_newpos[1] - (z * _newpos[2]),_newpos[2]*drawScale,_newpos[2]*drawScale,0,c_white,1)
	}
}
/// @description Insert description here
// You can write your code in this editor
if MiscellaneousScriptz.hitstop <= 0 {
	x += Xv;
	y += Yv;
	
	var _x = x;
	var _y = y;
	var _z = z;
	var _id = id;
	with obj_obstacle {
		if z == _z && point_distance(x,y,_x,_y) < 64 {
			audio_play_sound(snd_break,0,0);
			instance_create_depth(x,y,0,obj_hiteffect);
			instance_destroy();
		}
	}
	
	if y < 0 {
		instance_destroy();
	};
}
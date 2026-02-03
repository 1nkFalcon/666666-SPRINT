/// @description Insert description here
// You can write your code in this editor
if MiscellaneousScriptz.hitstop <= 0 {
	x += Xv;
	y += Yv;
	
	if place_meeting(x,y,obj_player) {
		MiscellaneousScriptz.hitstop = 10;
		instance_create_depth(x,y,depth,obj_hiteffect);
		instance_destroy();
	}
	
	if y > room_height + 32 { instance_destroy(); };
}
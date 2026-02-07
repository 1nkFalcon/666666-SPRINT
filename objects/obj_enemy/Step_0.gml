/// @description Insert description here
// You can write your code in this editor
if GameManager.hitstop <= 0 {
	x += Xv;
	y += Yv;
	
	var _id = id;
	with obj_projectile {
		if collision_general(x,y,_id) {
			with _id self_hit();
			instance_destroy();
		}
	}
	
	if HP <= 0 {
		award_style(x,y,global.StyleTypes.KILL,1)
		instance_create_depth(x,y,0,obj_corpse);
		instance_destroy();
	}
	
	if y > room_height + 32 {
		if collision_special(x) {
			instance_destroy();
		}
	}
	image_alpha -= 0.005;
}
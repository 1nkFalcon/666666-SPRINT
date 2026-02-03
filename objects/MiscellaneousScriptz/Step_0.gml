/// @description Insert description here
// You can write your code in this editor
var _diff = playerDistance - prevDistance;
with obj_gameobject {
	if object_index != obj_player {
		y += _diff;
	}
}
prevDistance = playerDistance;

if spawnCooldown <= 0 {
	instance_create_depth(random(room_width),0,0,obj_obstacle);
	spawnCooldown = 30;
}

if decoCooldown <= 0 {
	instance_create_depth((random(4)+1)*room_width,0,0,obj_decoration);
	instance_create_depth((-random(4))*room_width,0,0,obj_decoration);
	instance_create_depth(random(room_width),random(room_height),0,obj_windeffect);
	decoCooldown = 5;
}

decoCooldown --;
spawnCooldown --;
hitstop --;
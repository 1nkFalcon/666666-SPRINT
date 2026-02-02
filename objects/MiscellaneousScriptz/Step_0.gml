/// @description Insert description here
// You can write your code in this editor
if spawnCooldown <= 0 {
	instance_create_depth(random(room_width),0,0,obj_obstacle);
	spawnCooldown = 30;
}

spawnCooldown --;
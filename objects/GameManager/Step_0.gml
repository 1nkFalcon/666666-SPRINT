/// @description Insert description here
// You can write your code in this editor
var _diff = playerDistance - prevDistance;
with obj_gameobject {
	if !ignorePlayerMovement {
		y += _diff;
	}
}

if dist_meet_frequency(obstacleRarity) {
	instance_create_depth(random(room_width),0,0,obj_obstacle);
}
if dist_meet_frequency(patternRarity) {
	switch irandom(2) {
		case 0:
			for (var _i = 0; _i < 20; _i++) {
				instance_create_depth(room_width/20*_i,_i*20,0,obj_obstacle);
				instance_create_depth(room_width/20*(20-_i),_i*20,0,obj_obstacle);
			}
			break;
		case 1:
			for (var _i = 0; _i < 10; _i++) {
				instance_create_depth(room_width/20*(10+_i),_i*20,0,obj_obstacle);
				instance_create_depth(room_width/20*(10-_i),_i*20,0,obj_obstacle);
				instance_create_depth(room_width/20*(10+_i),(20-_i)*20,0,obj_obstacle);
				instance_create_depth(room_width/20*(10-_i),(20-_i)*20,0,obj_obstacle);
			}
			break;
		case 2:
			for (var _i = 0; _i < 20; _i++) {
				for (var _j = 0; _j < 4; _j++) {
					instance_create_depth(room_width/20*_i,_j*100,0,obj_obstacle);
				}
			}
			break;
	}
	
}
if dist_meet_frequency(windRarity) {
	instance_create_depth(random(room_width),room_height/2,0,obj_windeffect);
}
if dist_meet_frequency(decoRarity) {
	instance_create_depth((random(4)+1)*room_width,0,0,obj_decoration);
	instance_create_depth((-random(4))*room_width,0,0,obj_decoration);
	instance_create_depth(random(room_width),random(room_height),0,obj_windeffect);
}
if dist_meet_frequency(fuelRarity) {
	instance_create_depth(random(room_width),0,0,obj_refuel);
}
if dist_meet_frequency(enemyRarity) {
	instance_create_depth(-room_width*8,room_height/4+random_range(-64,64),0,obj_enemy);
}

if hitstop < 0 {
	audio_resume_all();
}

while array_length(styleHelpers) > 20 || playerStyleDisplayDecay <= 0 {
	array_shift(styleHelpers);
	with obj_style_display_helper {
		order --;
	}
	playerStyleDisplayDecay = 10;
}

if hitstop < 0 {
	playerStyleDisplayDecay--;
	playerStyleActivity -= 5 + playerStyleActivity/2000;
	playerStyleActivity = clamp(playerStyleActivity,0,maxPlayerStyleActivity);
	obj_player.baseSpeed = max(obj_player.minSpeed,lerp(0,obj_player.maxSpeed,playerStyleActivity/maxPlayerStyleActivity))
	playerTempStyle -= playerTempStyle / 20;
	playerFuel = min(maxPlayerFuel,playerFuel-1);
}

prevDistance = playerDistance;

hitstop --;
/// @description Insert description here
// You can write your code in this editor
var _diff = playerDistance - prevDistance;
with obj_gameobject {
	if !ignorePlayerMovement {
		y += _diff;
	}
}

if !gameEnd && !instance_exists(TutorialManager) {
	playerStyle += (floor(playerDistance/20) > floor(prevDistance/20))
	playerStyle += (runTime % 5) == 0;
}

var _obstacleRate = obstacleSpawnRate == 0 ? infinity : 1/obstacleSpawnRate;
if dist_meet_frequency(obstacleRarity*_obstacleRate) {
	create_obstacle(random(room_width),0);
}
if dist_meet_frequency(patternRarity*_obstacleRate) {
	switch irandom(2) {
		case 0:
			for (var _i = 0; _i < 20; _i++) {
				create_obstacle(room_width/20*_i,_i*20)
				create_obstacle(room_width/20*(20-_i),_i*20);
			}
			break;
		case 1:
			for (var _i = 0; _i < 10; _i++) {
				create_obstacle(room_width/20*(10+_i),_i*20);
				create_obstacle(room_width/20*(10-_i),_i*20);
				create_obstacle(room_width/20*(10+_i),(20-_i)*20);
				create_obstacle(room_width/20*(10-_i),(20-_i)*20);
			}
			break;
		case 2:
			for (var _i = 0; _i < 20; _i++) {
				for (var _j = 0; _j < 4; _j++) {
					create_obstacle(room_width/20*_i,_j*100);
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
if dist_meet_frequency(fuelRarity/fuelSpawnRate) {
	instance_create_depth(random(room_width),0,0,obj_refuel);
}
if enemyCooldown1 < 0 {
	instance_create_depth(room_width*8,room_height/4+random_range(-64,64),0,obj_enemy_1);
	enemyCooldown1 = instance_number(obj_enemy_1) * 1200;
}
if enemyCooldown2 < 0 {
	instance_create_depth(-room_width*8,room_height/4+random_range(-64,64),0,obj_enemy_2);
	enemyCooldown2 = instance_number(obj_enemy_2) * 300;
}
if enemyCooldown4 < 0 {
	instance_create_depth(room_width*8,room_height/4+random_range(-64,64),0,obj_enemy_4);
	enemyCooldown4 = instance_number(obj_enemy_4) * 1800;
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
	playerFuelCooldown--;
	if playerFuelCooldown < 0 {
		if playerFuel > 300 {
			playerFuel = min(maxPlayerFuel,playerFuel-1);
		} else {
			playerFuel = min(maxPlayerFuel,playerFuel-0.5);
		}
	}
	enemyCooldown1-=enemySpawnRate;
	enemyCooldown2-=enemySpawnRate;
	enemyCooldown4-=enemySpawnRate;
}

gameEnd = playerFuel < 0;

if gameEnd || gameWin {
	obj_player.baseSpeed = 0;
	obj_player.takeInput = 0;
	obj_player.Yv *= 0.99;
	
	if obj_player.Yv < 0.01 {
		endAnimation += (1 - endAnimation) / 20
	}
} else {
	obj_player.takeInput = 1;
	runTime ++;
}

if playerStyle > thresholds[currentThreshold] {
	instance_create_depth(0,0,0,obj_warning_helper).text = thresholdTexts[currentThreshold];
	currentThreshold++;
	switch currentThreshold {
		case 1:
			obstacleSpawnRate = 0.5;
			enemyCooldown2 = 0;
			fuelSpawnRate = 1.8;
			break;
		case 2:
			enemyCooldown1 = 0;
			fuelSpawnRate = 1.7;
			break;
		case 3:
			obstacleSpawnRate = 1;
			fuelSpawnRate = 1.6;
			break;
		case 4:
			enemySpawnRate = 2;
			fuelSpawnRate = 1.5;
			break;
		case 5:
			obstacleSpawnRate = 0.2;
			enemySpawnRate = 4;
			fuelSpawnRate = 1.4;
			break;
		case 6:
			obstacleSpawnRate = 0;
			enemySpawnRate = 0;
			fuelSpawnRate = 1.3;
			instance_create_depth(-room_width*8,room_height/3,0,obj_enemy_3);
			break;
		case 7:
			instance_destroy(obj_enemy_3);
			obstacleSpawnRate = 3;
			enemySpawnRate = 0.5;
			enemyCooldown1 = infinity;
			enemyCooldown2 = infinity;
			enemyCooldown4 = 0;
			fuelSpawnRate = 1.2;
			break;
		case 8:
			obstacleSpawnRate = 1;
			fuelSpawnRate = 1.1;
			enemySpawnRate = 1;
			enemyCooldown1 = 0;
			enemyCooldown2 = 0;
			break;
		case 9:
			obstacleSpawnRate = 0;
			enemySpawnRate = 0;
			fuelSpawnRate = 3;
			enemyCooldown1 = infinity;
			enemyCooldown2 = infinity;
			enemyCooldown4 = infinity;
			instance_create_depth(room_width*8,room_height/3,0,obj_enemy_5);
			break;
		case 10:
			with obj_enemy {
				self_hit();
				HP = 0;
			}
			with obj_obstacle {
				instance_create_depth(x,y,0,obj_hiteffect);
				instance_destroy();
			}
			with obj_refuel {
				instance_destroy();
			}
			enemyCooldown1 = infinity;
			enemyCooldown2 = infinity;
			enemyCooldown4 = infinity;
			gameEnd = true;
			gameWin = true;
			playerFuel = 0;
			break;
	}
}

prevDistance = playerDistance;

hitstop --;
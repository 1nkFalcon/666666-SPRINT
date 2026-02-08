/// @description Insert description here
// You can write your code in this editor
event_inherited();

if GameManager.hitstop <= 0 {
	Xv = (targetx - x) / 100
	if movementCooldown <= 0 {
		targetx = random(room_width);
		movementCooldown = irandom_range(240,300);
	}
	
	if attackCooldown <= 0 {
		for (var _i = -1; _i < 2; _i++) {
			with create_obstacle(x,y,0,,lengthdir_x(5,-90+_i*15),lengthdir_y(5,-90+_i*15),true,attackCycle == 4,obj_obstacle_bouncing) {
				
			}
		}
		if attackCycle == 4 {
			repeat (5) {
				with create_obstacle(x,y,64,,random_range(-10,10),random_range(3,7),true,attackCycle == 2,obj_obstacle_falling) {
					Zv = 10;
				}
			}
		}
		attackCooldown = 60;
		attackCycle++;
		if attackCycle == 5 {
			attackCycle = 0;
		}
		audio_play_sound(snd_pop,1,0);
	}
	if spawnCooldown <= 0 {
		instance_create_depth(x,y,0,obj_enemy_1);
		instance_create_depth(x,y,0,obj_enemy_2);
		spawnCooldown = 600;
	}
	
	movementCooldown--;
	attackCooldown--;
	spawnCooldown --;
}
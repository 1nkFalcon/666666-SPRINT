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
		switch irandom(3) {
			case 0:
				for (var _i = 0; _i < 40; _i++) {
					with create_obstacle(x,y-_i*40,0,,30,-5,false,attackCycle == 4,obj_obstacle_bouncing_consistent) {
						
					}
				}
				break;
			case 1:
				var _cx = random(room_width);
				for (var _i = -5; _i <= 5; _i++) {
					with create_obstacle(x+_i*40+random_range(-20,20),y,0,,0,2,true,false,obj_obstacle_beam) {
						
					}
				}
				attackCycle--;
				break;
			case 2:
				repeat (4) {
					with create_obstacle(x+random_range(-room_width/2,room_width/2),y,0,,random_range(-40,40),random_range(2,5),true,false,obj_obstacle_beam) {
						
					}
				}
				attackCycle--;
				break;
			case 3:
				 for (var _i = -5; _i <= 5; _i++) {
					with create_obstacle(x+_i*32,y,64,attackCycle == 4 ? spr_obstacle_spikes_parriable : spr_obstacle_spikes,0,3,true,attackCycle == 4,obj_obstacle) {
						
					}
				}
				break;
		}
		attackCooldown = 60;
		attackCycle++;
		if attackCycle == 5 {
			attackCycle = 0;
		}
		audio_play_sound(snd_pop,1,0);
	}
	if spawnCooldown <= 0 {
		//instance_create_depth(x,y,0,obj_enemy_4);
		spawnCooldown = 1200;
	}
	
	movementCooldown--;
	attackCooldown--;
	spawnCooldown --;
}
/// @description Insert description here
// You can write your code in this editor
event_inherited();

if GameManager.hitstop <= 0 {
	Xv = (targetx - x) / 10
	if movementCooldown <= 0 {
		targetx = random(room_width);
		movementCooldown = irandom_range(30,20);
	}
	
	if attackCooldown <= 0 {
		repeat (3) {
			with create_obstacle(x,y,64,,random_range(-20,20),5,true,attackCycle == 2,obj_obstacle_falling) {
				Zv = 10;
			}
		}
		attackCooldown = 60;
		attackCycle++;
		if attackCycle == 3 {
			attackCycle = 0;
		}
		audio_play_sound(snd_pop,1,0);
	}
	
	movementCooldown--;
	attackCooldown--;
}
/// @description Insert description here
// You can write your code in this editor
event_inherited();

if GameManager.hitstop <= 0 {
	Xv = (targetx - x) / 10
	if movementCooldown <= 0 {
		targetx = random(room_width);
		movementCooldown = irandom_range(60,200);
	}
	
	if attackCooldown <= 0 {
		var _shootDirection = point_direction(x,y,obj_player.x,obj_player.y) + random_range(-10,10);
		var _special = attackCycle == 2
		create_obstacle(x,y,64,_special ? spr_obstacle_spikes_parriable : spr_obstacle_spikes,lengthdir_x(16,_shootDirection),lengthdir_y(16,_shootDirection),true,_special)
		attackCooldown = 120;
		attackCycle++;
		if attackCycle == 3 {
			attackCycle = 0;
		}
		audio_play_sound(snd_pop,1,0);
	}
	
	movementCooldown--;
	attackCooldown--;
}
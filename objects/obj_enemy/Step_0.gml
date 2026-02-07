/// @description Insert description here
// You can write your code in this editor
if GameManager.hitstop <= 0 {
	if movementCooldown <= 0 {
		targetx = random(room_width);
		movementCooldown = irandom_range(60,200);
	}
	
	if attackCooldown <= 0 {
		var _shootDirection = point_direction(x,y,obj_player.x,obj_player.y);
		var _special = 1; //attackCycle == 2
		create_obstacle(x,y,64,_special ? spr_obstacle_spikes_parriable : spr_obstacle_spikes,lengthdir_x(16,_shootDirection),lengthdir_y(16,_shootDirection),true,_special)
		attackCooldown = 60;
		attackCycle++;
		if attackCycle == 3 {
			attackCycle = 0;
		}
	}
	
	Xv = (targetx - x) / 10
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
	
	movementCooldown--;
	attackCooldown--;
	image_alpha -= 0.005;
}
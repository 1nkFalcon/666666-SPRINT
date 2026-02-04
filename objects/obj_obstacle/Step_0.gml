/// @description Insert description here
// You can write your code in this editor
if MiscellaneousScriptz.hitstop <= 0 {
	sprite_index = parriable ? spr_obstacle_parriable : spr_obstacle;
	
	x += Xv;
	y += Yv;
	
	if y > room_height + 32 {
		if collision_special(x) {
			if parriable && obj_player.dashTime > 0 {
				freeze(15,snd_deflect);
				destroyEffect = 2;
				instance_create_depth(x,y,0,obj_projectile)
				var _x = x;
				var _y = y;
				var _id = id;
				with obj_obstacle {
					if point_distance(_x,_y,x,y) < 256 && _id != id {
						destroyEffect = 2;
						instance_destroy();
					}
				}
			} else {
				freeze(10,snd_collision);
				obj_player.Yv *= 0.7;
			}
		} else {
			destroyEffect = 0;
		}
		instance_destroy();
	};
}
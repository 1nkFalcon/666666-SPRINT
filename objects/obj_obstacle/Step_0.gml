/// @description Insert description here
// You can write your code in this editor
if GameManager.hitstop <= 0 {
	
	x += Xv;
	y += Yv;
	z += Zv;
	
	if y > room_height + 32 {
		if collision_special(x) {
			if parriable && obj_player.dashTime > 0 {
				freeze(15,c_green,snd_deflect);
				destroyEffect = 2;
				GameManager.player_parry();
				var _behavior = sprite_index == spr_obstacle_spikes_parriable
				instance_create_depth(x,y,0,obj_projectile).behavior = _behavior;
				var _x = x;
				var _y = y;
				var _id = id;
				var _secondaryHits = 0;
				with obj_obstacle {
					if point_distance(_x,_y,x,y) < 256 && _id != id {
						destroyEffect = 2;
						_secondaryHits++;
						award_style(x,y,global.StyleTypes.SHOCKWAVE,_secondaryHits);
						instance_destroy();
					}
				}
			} else {
				if obj_player.iframes < 0 {
					freeze(10,c_red,snd_collision);
					GameManager.player_damage();
					obj_player.Yv *= 0.5;
				}
			}
		} else {
			destroyEffect = 0;
		}
		instance_destroy();
	};
}
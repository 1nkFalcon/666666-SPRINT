/// @description Insert description here
// You can write your code in this editor
if GameManager.hitstop <= 0 {
	x += Xv;
	y += Yv;
	z += Zv;
	
	var _x = x;
	var _y = y;
	var _z = z;
	var _id = id;
	var _hits = hits;
	with obj_obstacle {
		if z == _z && point_distance(x,y,_x,_y) < 64 {
			audio_play_sound(snd_break,0,0,,,power(1.2,_hits));
			_hits++;
			instance_create_depth(x,y,0,obj_hiteffect);
			if parriable {
				instance_create_depth(x,y,0,obj_projectile);
				award_style(x,y,global.StyleTypes.CHAIN,1)
			} else {
				award_style(x,y,global.StyleTypes.DESTROY,_hits)
			}
			instance_destroy();
		}
	}
	hits = _hits;
	
	if (x < 0 && Xv < 0) || (x > room_width && Xv > 0) {
		Xv *= -random_range(1,2);
	}
	
	if y < 0 {
		instance_destroy();
	};
	
	if behavior == 1 {
		if lifetime < 120 {
			y += (room_height/4 - y) / 10;
			z = (128 - z) / 10
		} else if lifetime == 120 {
			var _target = instance_random(obj_enemy);
			if instance_exists(_target) {
				Xv = (_target.x - x) / 30;
				Yv = (_target.y - y) / 30;
				Zv = -z/30;
			}
		} else if lifetime >= 150 {
			var _hits = hits;
			with obj_obstacle {
				if point_distance(x,y,_x,_y) < 256 {
					audio_play_sound(snd_break,0,0,,,power(1.2,_hits));
					_hits++;
					instance_create_depth(x,y,0,obj_hiteffect);
					if parriable {
						instance_create_depth(x,y,0,obj_projectile);
						award_style(x,y,global.StyleTypes.CHAIN,1)
					} else {
						award_style(x,y,global.StyleTypes.DESTROY,_hits)
					}
					instance_destroy();
				}
			}
			
			hits = _hits;
			with obj_enemy {
				if point_distance(x,y,_x,_y) < 256 {
					self_hit();
				}
			}
			with instance_create_depth(x,y,0,obj_hiteffect) {
				drawSize = 16;
			}
			instance_destroy();
		}
	}
	
	lifetime ++;
}
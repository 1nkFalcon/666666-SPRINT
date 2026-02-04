/// @description Insert description here
// You can write your code in this editor
switch destroyEffect {
	case 1: // direct hit / break
		instance_create_depth(x,y,depth,obj_hiteffect)
		break;
	case 2: // parry
		with instance_create_depth(x,y+1,depth,obj_hiteffect) {
			sprite_index = spr_parry;
		}
		break;
}
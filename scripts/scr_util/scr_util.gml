// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function instance_random(_inst) {
	var _pool = [];
	with _inst {
		array_push(_pool,id)
	}
	if array_length(_pool) == 0 {
		return noone;
	}
	return _pool[irandom(array_length(_pool)-1)];
}

function freeze(_duration,_color,_soundid=-1) {
	with GameManager {
		hitstop = max(hitstop,_duration);
		hitcolor = _color;
		hitlines = [];
		for (var _i = random(15); _i < 360; _i+=random(30)) {
			var _r = random_range(256,512);
			array_push(hitlines,[_i,_r])
		}
	}
	audio_pause_all();
	if _soundid != -1 {
		audio_play_sound(_soundid,10,0);
	}
	
}

function collision_general(_x,_y,_obj) {
	var _prevx = x;
	var _prevy = y;
	x = _x; 
	y = _y;
	var _id = id;
	with _obj {
		if place_meeting(x,y,_id) {
			if abs(_id.z - z) < (_id.z < z ? _id.height : height) {
				_id.x = _prevx;
				_id.y = _prevy;
				return true;
			}
		}
	}
	_id.x = _prevx;
	_id.y = _prevy;
	return false;
}

function create_obstacle(_x,_y,_z=0,_sprite=-1,_Xv=0,_Yv=0,_ignorePlayerMovement=false,_parriable=-1,_type=obj_obstacle) {
	var _id;
	with instance_create_depth(_x,_y,0,_type) {
		z = _z;
		Xv = _Xv;
		Yv = _Yv;
		ignorePlayerMovement = _ignorePlayerMovement;
		if _parriable != -1 {
			parriable = _parriable;
		}
		if _sprite == -1 {
			sprite_index = parriable ? spr_obstacle_parriable : spr_obstacle;
		} else {
			sprite_index = _sprite;
		}
		_id = id;
	}
	return _id;
}

function collision_special(_x) {
	if place_meeting(_x,obj_player.y,obj_player) {
		if abs(obj_player.z - z) < (obj_player.z < z ? obj_player.height : height) {
			return true;
		}
	}
	return false;
}

function draw_self_default(_x,_y,_scale) {
	draw_sprite_ext(sprite_index,image_index,_x,_y - (z * _scale),_scale*drawScale,_scale*drawScale,0,c_white,image_alpha)
}

function draw_text_background(_x,_y,_string,_scale,_angle,_color) {
	draw_set_color(c_white)
	var _displacement = 1*_scale;
	draw_text_transformed(_x-_displacement,_y-_displacement,_string,_scale/4,_scale/4,_angle)
	draw_text_transformed(_x+_displacement,_y+_displacement,_string,_scale/4,_scale/4,_angle)
	draw_set_color(_color)
	draw_text_transformed(_x,_y,_string,_scale/4,_scale/4,_angle)
}

function bonus_type(_name,_basePoints,_color) constructor {
	name = _name;
	points = _basePoints;
	color = _color;
}

global.StyleTypes = {
	PARRY: new bonus_type("PARRY",100,111),
	SHOCKWAVE: new bonus_type("SHOCKWAVE",20,111),
	DESTROY: new bonus_type("BOWLING",10,30),
	CHAIN: new bonus_type("CHAIN",50,78),
	DAMAGE: new bonus_type("HIT",-500,0),
	REFUEL: new bonus_type("REFUEL",200,70),
	HIT: new bonus_type("HIT",200,180),
	KILL: new bonus_type("KILL",1000,232),
	HARVEST: new bonus_type("HARVEST",2000,232)
}

function style_position(_order) {
	return (display_get_gui_height() - 128 - _order * 32);
}

function award_style(_x,_y,_type,_amount) {
	with instance_create_depth(x,y-32,0,obj_textdecoration) {
		displayText = [
			_type.name,
			(_type.points > 0 ? "+" : "") + string(_type.points * _amount)
		]
		color = _type.color;
	}
	var _order = array_length(GameManager.styleHelpers);
	var _styleAmount = round(_type.points * _amount * (1 + (_order/10) * (2 * obj_player.Yv / obj_player.maxSpeed)));
	GameManager.playerStyle += _styleAmount;
	GameManager.playerTempStyle += _styleAmount;
	GameManager.playerStyleActivity += _styleAmount;
	if _type == global.StyleTypes.DAMAGE {
		GameManager.playerStyleActivity /= 2;
	}
	GameManager.playerStyleDisplayDecay = 60;
	var _id;
	with instance_create_depth(-512,style_position(_order),0,obj_style_display_helper) {
		_id = id;
		color = make_color_hsv(_type.color,255,0.75*255);
		text = string("{0} x{1} (+{2})",_type.name,_amount,_styleAmount);
		order = _order;
	}
	array_insert(GameManager.styleHelpers,0,_id);
}
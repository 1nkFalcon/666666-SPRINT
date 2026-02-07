/// @description Insert description here
// You can write your code in this editor

// Inherit the parent event
event_inherited();

takeInput = true;

ignorePlayerMovement = true;

baseSpeed = 10;
minSpeed = 8;
maxSpeed = 25;
Yv = 0;

groundAcceleration = 2
airAcceleration = 0.5
groundFriction = 0.9
airFriction = 0.98

iframes = 0;

jumpBuffer = 0;
jumping = 0;
dashBuffer = 0;
hasDash = 0;
dashTime = 0;
dashMaxTime = 20;

function loop_sound(_cond,_index) {
	if _cond {
		if !audio_is_playing(_index) {
			audio_play_sound(_index,0,1)
		}
	} else {
		audio_stop_sound(_index);
	}
}

selfDraw = function(_x,_y,_scale) {
	if dashTime > 0 {
		draw_sprite_ext(spr_player_dash,0,_x,_y-(z+32)*_scale,_scale,_scale,dashTime*17,c_white,0);
	}
	draw_self_default(_x,_y,_scale);
}
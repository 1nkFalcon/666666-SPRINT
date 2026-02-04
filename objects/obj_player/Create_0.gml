/// @description Insert description here
// You can write your code in this editor

// Inherit the parent event
event_inherited();

ignorePlayerMovement = true;

baseSpeed = 10;
Yv = 0;

groundAcceleration = 2
airAcceleration = 0.5
groundFriction = 0.9
airFriction = 0.98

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
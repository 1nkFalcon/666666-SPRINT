/// @description Insert description here
// You can write your code in this editor
event_inherited();

Yv = 0;

HP = 3;

ignorePlayerMovement = true;

attackCooldown = 60;
attackCycle = 0;
movementCooldown = 0;
targetx = random(room_width)

drawScale = 4;

function self_hit() {
	HP --;
	image_alpha = 1;
	award_style(x,y,global.StyleTypes.HIT,1)
	audio_play_sound(snd_hit,0,0);
	with instance_create_depth(x,y,0,obj_hiteffect) {
		sprite_index = spr_hit;
		drawScale *= 4;
	}
}
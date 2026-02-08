/// @description Insert description here
// You can write your code in this editor

// Inherit the parent event
event_inherited();

ignorePlayerMovement = true;

selfDraw = function(_x,_y,_scale) {
	draw_sprite_stretched(spr_beam,0,_x,0,_scale*32+random(5),_y)
}

height = 10000;